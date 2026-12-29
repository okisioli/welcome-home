
# Reusable .NET library workflows

Add the following caller files to the library repository. The shared workflows use the caller's source and build configuration. The examples follow `welcome-home/main`. To control upgrades, pin both references to the same reviewed commit SHA or release tag that contains the workflows.

## CI

Save as `.github/workflows/ci.yml`. Change `main` to the repository's default branch if needed.

```yaml
name: .NET Library CI
on:
  pull_request:
    branches: [main]
  push:
    branches: [main]
  workflow_dispatch:

jobs:
  ci:
    permissions:
      contents: read
    uses: okisioli/welcome-home/.github/workflows/dotnet-library-ci.yml@main
```

Portable projects build and test on Ubuntu, Windows-targeted projects use Windows, and Apple-targeted projects use macOS. On a default-branch push, macOS jobs run when the project directory, an evaluated project reference, a known shared configuration file, an evaluated import, or an extra watch path changed. The comparison covers the whole push. First pushes and pushes whose previous commit is unavailable check all Apple projects. A manual run builds all discovered projects.

## NuGet.org

Save as `.github/workflows/publish-nuget.yml` and replace the example username.

```yaml
name: Publish to NuGet.org
on:
  workflow_dispatch:

jobs:
  publish:
    permissions:
      contents: read
      id-token: write
    uses: okisioli/welcome-home/.github/workflows/dotnet-library-nuget.yml@main
    with:
      nuget-user: your-nuget-username
```

Configure NuGet.org Trusted Publishing for the calling repository and workflow filename. Ensure the policy permits the package IDs and first-time package creation if needed. Run this caller manually from a trusted ref. The workflow checks NuGet.org before scheduling package builds, then builds and packs each missing version on its selected runner. Each package job authenticates and pushes independently. Referenced projects can still be compiled as part of the selected package's build. The planning job summary lists selected and skipped packages.

## Project discovery and overrides

Both workflows discover C#, F#, and Visual Basic projects in a single root solution. With no root solution, they discover tracked project files. Set `solution` to a repository-relative path when there are multiple root solutions or when the intended solution is elsewhere. Add new projects to the solution as usual. Mark apps, demos, or tests with `IsPackable=false` when they should be excluded from publishing.

A root `global.json` selects the SDK. Without one, the workflow uses `dotnet-version`, which defaults to `10.0.x`. Set `locked-restore: true` to require NuGet lock files. MSBuild evaluates projects in Release configuration on the Ubuntu planning runner. Package IDs and versions must agree with the values used when packing on the selected runner.

Pass `project-overrides` as a JSON object keyed by repository-relative project paths when defaults need adjusting. For example, a desktop control test suite might need Windows even with a portable target framework. Use forward slashes and exact project paths.

```yaml
with:
  locked-restore: true
  project-overrides: >-
    {
      "tests/My.Controls.Tests/My.Controls.Tests.csproj": {"runner": "windows-latest"},
      "src/My.Apple.Library/My.Apple.Library.csproj": {
        "runner": "macos-15",
        "watch": ["eng/*", "shared/AppleResources/*"]
      }
    }
```

An explicit `workloads` list replaces the inferred workloads for that project. Use `watch` for repository-relative glob patterns that cover other build inputs outside project and dependency directories. Apple routing is per project and uses macOS for its full target set. Projects with mixed target frameworks must support building that set on the chosen runner.
