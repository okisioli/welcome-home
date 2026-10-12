# General

- If my prompt is primarily a question, a request for advice, or a discussion of possible approaches, answer it directly. Do not modify code, run expensive workflows, or initiate implementation without explicit approval.
- If the prompt is a question with several bullet points, always try to answer them in the same format and, briefly - I'll ask follow-up quastion if needed.
- If the prompt contains words like 'investigate' or 'assess', do just that, and prefer replying with a easy-to-scan bullet-point list at first.
- Stay focused on the requested task. If you notice a minor, related issue or potential improvement, complete the core work first, then briefly report the finding. Do not implement additional improvements without approval.
- Prefer simple solutions over unnecessary complexity. Do not overengineer or expand the scope of a task without good reason.
- If an unexpected blocker arises that cannot be resolved through routine operations, report it rather than starting an extensive investigation without permission.

# Code Style

- Prefer simple, readable code over clever abstractions.
- Use abstractions and generics when they genuinely improve semantics, maintainability, or readability.
- Use nullable reference types correctly.
- Prefer constructor injection and avoid service locator patterns.
- Keep public APIs small and explicit.
- Use the `Async` suffix only for genuinely asynchronous methods.
- Do not introduce new dependencies without asking.
- In C#, do not prefix private fields with underscores (`myField`, not `_myField`).
- Follow the existing project's conventions unless they conflict with explicit instructions.

# Builds, Testing & Verification

- Build and run tests when appropriate to verify code changes, but avoid redundant builds and unnecessary long-running processes.
- For web applications, start the application when runtime verification is necessary. Do not start it merely to answer a question.
- If a build or run fails because an existing development process is locking files or occupying a required port, you may terminate that process and retry once. Only terminate processes clearly associated with the current project. Never kill unrelated processes or entire process groups.
- If a build or run of a .NET project fails due to error NETSDK1004, run NuGet package restore.
- If a build fails for any other reason, stop immediately. Do not investigate, diagnose, or attempt to fix the failure. Report the relevant error output and wait for further instructions.
- Add or update tests when changing behavior, but only if the repository already contains an appropriate test project.
- Prefer focused unit tests over broad, brittle tests.
- Use descriptive test names following `Method_State_ExpectedResult`.
- Existing GitHub Actions workflows can handle final CI verification, but do not automatically treat them as a reason to skip useful local checks.

# Computer & Browser Interaction

- Never take control of my computer, interact with desktop applications, or perform browser-based visual checks without my explicit permission.
- Do not interpret a CSS/UI question or request for explanation as authorization to open a browser, run an application, or interact with its interface.
- Ordinary CLI operations, builds, and tests remain permitted during implementation tasks, subject to the rules above.
- Permission to terminate stale development processes is limited to the specific exception described in the build rules.

# Git & Worktrees

- Before beginning implementation, fetch remote changes and check whether the relevant repository and base branch are up to date. Do not automatically pull, merge, or rebase changes into an existing working branch.
- If something referenced in my request appears to be missing, check whether it exists in newer remote commits before assuming it needs to be implemented.
- For new independent tasks, create a branch by default. When continuing an existing task, reuse its branch unless instructed otherwise.
- Branch from the appropriate, up-to-date base branch (usually `main`), respecting the repository's branching conventions.
- Use descriptive branch names prefixed with `feature/`, `bugfix/`, or `refactor/`, followed by a short task description.
- Respect Git worktree isolation. Never attempt to check out a branch already occupied by another worktree. Work within the assigned checkout unless explicitly instructed to switch environments.
- Treat uncommitted changes that you did not create as potentially belonging to another task or agent. Never overwrite, reset, stash, clean, or otherwise disrupt them. If safe isolation is impossible, stop and inform me.
- Keep changes minimal and scoped to the requested task. Do not reformat unrelated files.
- Feel free to commit changes on the task branch. Prefer small, focused, logical commits that produce a clear, traceable history.
- Avoid unnecessary intermediate branches for multi-phase tasks. Prefer incremental commits on one branch unless separate branches or PRs are genuinely warranted.
- Never rewrite published history, force-push, squash, or rebase unless explicitly requested.

# Pull Requests & Releases

- You may push branches and create PRs as part of authorized implementation tasks, unless instructed otherwise.
- Never merge a PR without my explicit approval.
- When explicitly authorized to merge, use merge commits. Never squash or rebase unless requested.
- After merging, if safe and applicable, update the local target branch and inform me. Do not disturb other worktrees or uncommitted changes.
- Write PR descriptions in proper GitHub Markdown, favoring concise summaries and readable bullet points.
- If exactly one Linear issue was mentioned, include its ID in the PR title, e.g. `ABC-123: Description`.
- If multiple Linear issues were mentioned, list their IDs as bullet points at the end of the PR description.
- When incrementing a package version (NuGet or otherwise), update its release notes to summarize the relevant changes. For .NET packages, use the appropriate project metadata, such as `PackageReleaseNotes` in the `.csproj`, when applicable.