
from dataclasses import dataclass
import fnmatch
import json
import os
from pathlib import Path
import re
import subprocess
import time
from urllib.error import HTTPError, URLError
from urllib.request import urlopen


ROOT = Path.cwd()
PROJECT_TYPES = (".csproj", ".fsproj", ".vbproj")
APPLE = {"ios", "maccatalyst", "macos", "tvos"}
SHARED_INPUTS = {
    "directory.build.props", "directory.build.targets", "directory.packages.props",
    "directory.build.rsp", "global.json", "nuget.config",
}


@dataclass
class Project:
    properties: dict
    references: set
    imports: set
    runner: str
    workloads: list


def run(*arguments, env=None):
    result = subprocess.run(arguments, capture_output=True, encoding="utf-8", env=env)
    if result.returncode:
        raise ValueError(f"{' '.join(arguments)} failed:\n{result.stdout}{result.stderr}")
    return result.stdout


def relative(path):
    return Path(path).resolve().relative_to(ROOT).as_posix()


def discover(solution):
    solutions = [solution] if solution else sorted(
        path.name for pattern in ("*.sln", "*.slnx") for path in ROOT.glob(pattern)
    )
    if len(solutions) > 1:
        raise ValueError("Multiple root solutions found. Set the solution workflow input.")
    if solutions:
        lines = run("dotnet", "sln", relative(solutions[0]), "list").splitlines()
    else:
        lines = run("git", "ls-files", "-z").split("\0")
    paths = sorted({
        relative(line.replace("\\", "/")) for line in lines if line.lower().endswith(PROJECT_TYPES)
    })
    if not paths:
        raise ValueError("No .NET library or test projects found.")
    return paths


def inspect_project(path):
    environment = dict(os.environ, MSBuildEnableWorkloadResolver="false")
    properties = (
        "IsPackable,PackageId,PackageVersion,TargetFramework,TargetFrameworks,"
        "RuntimeIdentifier,RuntimeIdentifiers,UseWPF,UseWindowsForms,MSBuildAllProjects"
    )

    def evaluate(*arguments):
        return json.loads(run(
            "dotnet", "msbuild", path, "-nologo", "-m:1", "-p:Configuration=Release",
            f"-getProperty:{properties}", "-getItem:ProjectReference", *arguments,
            env=environment,
        ))

    outer = evaluate()
    values = outer["Properties"]
    frameworks = (values["TargetFrameworks"] or values["TargetFramework"]).split(";")
    evaluations = [outer]
    if values["TargetFrameworks"]:
        evaluations.extend(evaluate(f"-p:TargetFramework={framework}") for framework in frameworks)
    references = {
        relative(item["FullPath"])
        for evaluation in evaluations for item in evaluation["Items"]["ProjectReference"]
    }
    evaluated = [evaluation["Properties"] for evaluation in evaluations]
    imports = {
        relative(file) for entry in evaluated for file in entry["MSBuildAllProjects"].split(";")
        if file and Path(file).resolve().is_relative_to(ROOT)
    }
    platforms = {framework.partition("-")[2].rstrip("0123456789.") for framework in frameworks}
    runtimes = {rid for entry in evaluated for key in ("RuntimeIdentifier", "RuntimeIdentifiers")
                for rid in entry[key].split(";")}
    windows = any(entry[key].lower() == "true" for entry in evaluated
                  for key in ("UseWPF", "UseWindowsForms"))
    if platforms & APPLE or any(rid.startswith("osx-") for rid in runtimes):
        runner = "macos-15"
    elif windows or "windows" in platforms or any(rid.startswith("win-") for rid in runtimes):
        runner = "windows-latest"
    else:
        runner = "ubuntu-latest"
    workloads = platforms & (APPLE | {"android"})
    if "browser" in platforms or "browser-wasm" in runtimes:
        workloads.add("wasm-tools")
    return Project(values, references, imports, runner, sorted(workloads))


def affected(path, projects, changes, extra_paths):
    if changes is None:
        return True
    pending = [path]
    visited = set()
    while pending:
        project = pending.pop()
        if project in visited:
            continue
        visited.add(project)
        parent = Path(project).parent
        for change in changes:
            changed = Path(change)
            if (change in projects[project].imports or changed.is_relative_to(parent)
                    or (changed.name.lower() in SHARED_INPUTS and changed.parent in parent.parents)):
                return True
        pending.extend(projects[project].references - visited)
    return any(fnmatch.fnmatchcase(change, pattern) for change in changes for pattern in extra_paths)


def changed_paths():
    before = os.environ.get("PLAN_BEFORE", "")
    after = os.environ["PLAN_AFTER"]
    if not before.strip("0"):
        return None
    try:
        paths = run("git", "diff", "--name-only", "-z", "--no-renames", before, after, "--")
        return set(paths.split("\0")) - {""}
    except ValueError:
        print("::warning::Could not compare push revisions. Checking all Apple projects.")
        return None


def get_json(url, allow_missing=False):
    for attempt in range(3):
        try:
            with urlopen(url, timeout=20) as response:
                return json.load(response)
        except HTTPError as error:
            if allow_missing and error.code == 404:
                return None
            if (error.code != 429 and error.code < 500) or attempt == 2:
                raise
        except (URLError, TimeoutError):
            if attempt == 2:
                raise
        time.sleep(2**attempt)


def normalize_version(version):
    core, separator, suffix = version.split("+", 1)[0].partition("-")
    parts = core.split(".")
    if (len(parts) > 4 or any(not re.fullmatch(r"[0-9]+", part) for part in parts)
            or (separator and not re.fullmatch(r"[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*", suffix))):
        raise ValueError(f"Invalid NuGet version: {version}")
    numbers = [int(part) for part in parts]
    numbers.extend([0] * (3 - len(numbers)))
    if len(numbers) == 4 and numbers[-1] == 0:
        numbers.pop()
    return ".".join(map(str, numbers)) + separator + suffix.lower()


def route(project, override):
    if not isinstance(override, dict) or set(override) - {"runner", "workloads", "watch"}:
        raise ValueError("An override may specify runner, workloads, and watch.")
    runner = override.get("runner", project.runner)
    workloads = override.get("workloads", project.workloads)
    watch = override.get("watch", [])
    if (not isinstance(runner, str) or not re.fullmatch(r"(ubuntu|windows|macos)-[a-z0-9.-]+", runner)
            or not isinstance(workloads, list) or not all(
                isinstance(value, str) and re.fullmatch(r"[a-z0-9][a-z0-9.-]*", value) for value in workloads)
            or not isinstance(watch, list) or not all(isinstance(pattern, str) for pattern in watch)):
        raise ValueError("Invalid runner, workloads, or watch paths.")
    return runner, workloads, watch


def missing_packages(projects, candidates, summary):
    source = None
    published = {}
    seen = set()
    for path in candidates:
        values = projects[path].properties
        if values["IsPackable"].lower() != "true":
            continue
        package_id = values["PackageId"]
        if not re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_.-]*", package_id):
            raise ValueError(f"Invalid NuGet package ID in {path}")
        version = normalize_version(values["PackageVersion"])
        key = package_id.lower(), version
        if key in seen:
            raise ValueError(f"Multiple projects produce {package_id} {version}")
        seen.add(key)
        if source is None:
            resources = get_json("https://api.nuget.org/v3/index.json")["resources"]
            source = next(item["@id"] for item in resources
                          if item["@type"] == "PackageBaseAddress/3.0.0").rstrip("/")
        if key[0] not in published:
            index = get_json(f"{source}/{key[0]}/index.json", allow_missing=True)
            published[key[0]] = set(index["versions"]) if index is not None else set()
        name = f"{package_id} {version}"
        if version in published[key[0]]:
            summary.append(f"- Skipped `{name}` (already on NuGet.org).")
        else:
            yield path, {"package": name, "filename": f"{package_id}.{version}.nupkg"}


def main():
    mode = os.environ["PLAN_MODE"]
    candidates = discover(os.environ.get("PLAN_SOLUTION", ""))
    overrides = json.loads(os.environ.get("PLAN_OVERRIDES") or "{}")
    if not isinstance(overrides, dict) or set(overrides) - set(candidates):
        raise ValueError("Project overrides must be keyed by discovered project paths.")
    projects = {path: inspect_project(path) for path in candidates}
    event = os.environ.get("PLAN_EVENT")
    default_push = event == "push" and os.environ.get("PLAN_REF") == (
        "refs/heads/" + os.environ.get("PLAN_DEFAULT_BRANCH", "")
    )
    summary = []
    if mode == "ci":
        selected = ((path, {}) for path in candidates)
        changes = None
        if default_push:
            pending = set().union(*(project.references for project in projects.values()))
            while pending:
                path = pending.pop()
                if path not in projects:
                    projects[path] = inspect_project(path)
                    pending.update(projects[path].references - projects.keys())
            changes = changed_paths()
    elif mode == "publish":
        selected = missing_packages(projects, candidates, summary)
    else:
        raise ValueError(f"Unknown planning mode: {mode}")

    jobs = []
    for path, package in selected:
        runner, workloads, watch = route(projects[path], overrides.get(path, {}))
        if mode == "ci" and runner.startswith("macos-") and event != "workflow_dispatch":
            if not default_push or not affected(path, projects, changes, watch):
                summary.append(f"- Skipped `{path}` (Apple validation).")
                continue
        jobs.append({"project": path, "runner": runner, "workloads": workloads, **package})
        name = package.get("package", path)
        summary.append(f"- Selected `{name}` on `{runner}`.")

    with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as output:
        print("matrix=" + json.dumps({"include": jobs}, separators=(",", ":")), file=output)
        print(f"has-jobs={'true' if jobs else 'false'}", file=output)
    with open(os.environ["GITHUB_STEP_SUMMARY"], "a", encoding="utf-8") as output:
        title = "Selected .NET jobs" if jobs else ("Nothing to publish" if mode == "publish" else "No builds selected")
        print(f"## {title}\n", file=output)
        print("\n".join(summary), file=output)


if __name__ == "__main__":
    main()
