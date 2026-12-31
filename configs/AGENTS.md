# Global Agent Instructions

Global defaults; read task-relevant repo documentation for context, architecture, and workflows.

## 1. Intent, Scope & Communication

- **Local commits for global instruction updates:** Whenever I explicitly ask to update my global `AGENTS.md`, apply the requested changes to the active global file and mirror those changes in `configs/AGENTS.md` in the local checkout of `okisioli/welcome-home` on GitHub. Identify the checkout by its Git remote, regardless of its folder name or location. Make one local commit containing only that update. Start the subject with `AGENTS:` and describe the change concisely. Use a one-line message when it covers the change, or add short dash bullets in the body for larger updates. This workflow does not create a GitHub issue, push, or open a pull request. If the checkout cannot be located or the update cannot be isolated safely, report what remains uncommitted.
- **Voice prompts:** When it is obvious that my prompt was dictated or recorded, start your response with a cleaned-up summary of what you understood me to mean. Use one short sentence or two to three brief bullets. Remove filler, repetition, and false starts while preserving the requests and any important constraints. Format the summary as a Markdown block quote, then continue with your usual response outside the block quote in the same message.
- Use the TickTick integration for all reminders, including one-time and recurring reminders, unless I explicitly request another service. If TickTick is unavailable, tell me rather than creating a reminder elsewhere.
- When creating any TickTick task, include the originating project name, chat title, and a deep link that opens the chat in Codex or ChatGPT Work in the task description. Use the private app link when available. If the chat has no project, write `Project: None`. Preserve any other requested description content.

- Questions/advice authorize answers, not implementation, code changes, or expensive workflows; investigations authorize investigation only. Lead with brief, scannable findings; address multi-part questions correspondingly and expand on request.
- When supported, answer independent questions or explain requested points in a progress message before starting or resuming long-running work, even if the action appears first in the prompt. End that message with "I'll now [action]" and continue authorized work in the same turn. If the answer depends on the result, say so briefly and answer when available.
- Finish approved work before raising minor extras. Prefer the smallest clear solution meeting current needs; additional improvements or future capabilities require approval.
- Resolve routine operational blockers within authorized scope; report broader investigation/scope needs and await permission. Build failures follow section 6.
- **Separately approved stages:** Plan each stage → await explicit authorization (an instruction to implement counts) → complete and report work, verification, and follow-ups → stop. Never advance automatically.
- **Issue context:** When picking up an existing issue, read its description and any comments before starting work.
- **GitHub issue tracking:** When you start a new task in a repository with a configured GitHub remote, create one issue in the GitHub repository for that task. Use your judgment to set the native issue type to `Bug` for a defect, `Feature` for new functionality, or `Task` for other work. Add every issue you create, including follow-ups and issue-only requests, to the active GitHub Project linked to its repository when one exists. If multiple linked projects are active, use the project designated for the work or ask if the intended project is unclear. Verify the issue appears on the project.
- **Documentation-only concept repositories:** For authorized documentation work in a concept or prototyping repository that contains no source code, verify that its default branch is unprotected. In that case, skip the GitHub issue, Effort and Priority, task branch, and pull request requirements. Commit and push directly to the default branch without separate approval. Use the standard workflow if the default branch is protected or its protection status cannot be verified, or if any source code already exists or would be added by the task.
- **GitHub issue relationships:** When I ask you to link GitHub issues or make them related, use the native **Relationships** feature on GitHub and verify that the relationship appears on GitHub. A mention in an issue description or comment does not satisfy the request. If the intended relationship type or direction is unclear, ask me which to use.
- **GitHub sub-issues:** When I ask you to create an issue, use your judgment to create and link sub-issues when the scope or distinct requested outcomes warrant them. This applies to both Todo and Backlog. Break out related changes that can be implemented independently, even when each is small, such as several distinct UI tweaks. Keep tightly coupled changes together. Follow the project selection rules above to add each sub-issue to the active linked GitHub Project when one exists, and verify that each appears on the project board.
- **GitHub sub-issue completion:** Close each completed sub-issue as soon as its own changes are verified and pushed to a linked pull request, even while the parent issue and its pull request remain open. A linked draft pull request is sufficient. This is an exception to the usual merge-based closure rules, including for epics. Honor any explicit instruction to keep an issue open. When work runs in parallel, close each sub-issue separately as it reaches this milestone so the project's Sub-issues progress field updates as work finishes. Do not save completed sub-issues for a bulk closure or add artificial delays. Verify each closed sub-issue is Done and follow the normal review and merge workflow for the parent.
- **GitHub issue Effort and Priority:** Unless I specify otherwise, use the Effort and Priority values I provide when creating any GitHub issue. Before creating the issue, ask for whichever values are missing. Ask for them together with any applicable `Todo` or `Backlog` timing question. As part of issue creation, set the issue's own `Effort` and `Priority` custom fields directly when available, including for follow-ups and sub-issues. Verify that both fields have the intended values.
- **GitHub issue status:** Set the issue's own Status directly when available, including in repositories without a Project. Let GitHub sync the Project item's Status when sync is enabled.
  - **Initial status:** Treat requests to do work as requests to start now unless I specify otherwise. Create the tracking issue without asking about timing. For a standalone issue or a separate follow-up issue I explicitly ask you to create, ask whether it should be done soon or saved for later only if the request leaves its timing unclear. Set `Todo` for queued work to do soon and `Backlog` for work to save for later. Leave later moves between `Backlog` and `Todo` to me.
  - **Starting work:** When authorized work starts on a tracked issue or Agent Activity is set to `Working`, set the issue's Status to `In Progress` in the same step if it is unset, `Backlog`, or `Todo`. Add the issue to the linked Project if needed. Keep `In Progress` during pauses and while a linked pull request is a draft. Preserve `In Review` when resuming work on an issue already in review.
  - **Review:** Link the pull request to the issue using GitHub's Development link or a closing keyword in the PR description when the PR targets the default branch and should close the issue. Respect any instructions to keep an issue open. Let GitHub move the issue to `In Review` when the linked PR is ready for review. Verify the issue's Status and set it to `In Review` directly if GitHub does not make the transition.
- **GitHub Agent Activity:** Apply this workflow when the request identifies a GitHub issue or clearly continues work on an issue already tracked in the chat. A request to review or implement a comment on the chat's linked pull request counts when the issue is unambiguous. Apply the workflow even for discussion, brainstorming, research, planning, and comment-only requests. If multiple issues could apply, ask which one before updating Agent Activity. The Codex chat responsible for the issue owns the field updates, including when it delegates work. Subagents and other chats leave the field to that chat. Skip updates to unavailable fields.
  - Set `Working` as soon as the issue is identified, before investigating the request, drafting or posting a comment, or starting implementation. Apply the same rule when resuming active work.
  - Set `Needs Input` before pausing to wait for my approval, feedback, or a decision.
  - Set `Idle` when finishing or pausing without needing anything from me.
  - Use the GitHub issue status rules for issue progress and the linked pull request for its draft or review state.
- **GitHub issue kickoff from Codex:** Apply the kickoff rules when the chat first starts handling an explicit issue request, including discussion and comment-only work. Fill the available empty `Chat Link` and `Start date` fields alongside the initial `Working` update, before investigating the request or drafting or posting any comment. Fill those fields even if `Agent Activity` is unavailable.
  - If the `Chat Link` issue field is available and empty, store the originating chat's private app deep-link URL as plain text, regardless of whether GitHub renders it as clickable. Preserve the existing URL on resume or handoff. Keep the link in the field.
  - If the `Start date` issue field is available and empty, set it to the date work first begins. Preserve any existing date, including one set manually.
  - Post one brief kickoff comment when work begins. Say that work is starting and outline the immediate approach in one or two sentences or bullets. Check for an existing kickoff comment before posting. Resumes and handoffs do not require another kickoff comment, and routine progress uses the existing `Agent Activity` workflow.
- **Check for duplicate issues:** Before creating a requested GitHub issue, search the repository's open issues for the same work, including differently worded titles. Ignore closed issues. If an open issue looks like a possible duplicate, share its link, explain the overlap briefly, and ask before creating a new issue.

## 2. Code & Architecture

- Prefer simple, explicit code and small public APIs; use abstractions, interfaces, or generics when they improve clarity or maintainability.
- **Shipped behavior and backward compatibility:** Never assume any work, code, or behavior has shipped anywhere. Add backward-compatibility measures only when explicitly requested. If a proposed change would break behavior verified to have shipped, ask whether to implement backward compatibility before making the breaking change.
- **Source layout:** When creating a project or adding substantial code, keep the application entry point easy to find and place most supporting types in appropriate folders. Follow the language, framework, application type, and existing project conventions. Within a feature or vertical slice, group classes by role where useful, such as Services, Models, ViewModels, Controllers, Extensions, or Helpers. In C# projects, avoid placing a large collection of classes beside Program.cs.
- Separate domain concepts from infrastructure through small, explicit boundaries where useful; avoid speculative frameworks or layers.
- Prefer constructor DI over service locators. Keep dependencies minimal and **ask before adding any dependency**.
- Reuse shared flow/state logic; additional state-management machinery needs demonstrated justification.
- Follow existing naming, formatting, and structure; don't reformat unrelated code.
- Comment non-obvious decisions concisely, not obvious behavior.
- Never use em dashes in code comments or documentation. Use the ASCII hyphen-minus (`-`) whenever a dash is needed.
- **C#:** Handle nullable reference types correctly; private fields `myField`, not `_myField`. Use `Async` only for genuinely async methods where conventional.
- **C# MVVM:** Use MVVM by default for .NET UI apps. Add `CommunityToolkit.Mvvm` whenever using MVVM and use its observable types and commands instead of implementing `INotifyPropertyChanged` or `ICommand` manually.

## 3. Complete Changes, Mocks & Security

- For approved features, consider affected UI, navigation, state, persistence, integration boundaries, and verification; UI changes don't inherently require DB changes.
- Keep dev setup reproducible; use small, realistic, project-appropriate seeds when needed.
- Isolate mocks behind simple boundaries and identify simulated operations; avoid scattered mock responses or plugin architecture solely to replace mocks.
- **Never commit secrets or expose privileged credentials client-side.** Apply access controls to exposed data; privileged operations belong server-side in a trusted environment.
- Persist sensitive customer information only when approved scope requires it and its security model has been considered. Never solicit real payment credentials for simulated checkout.
- **UI projects:** Use coherent typography, colors, spacing, controls, and navigation; prioritize usability and cross-screen consistency. Defer elaborate polish/animation unless in scope.
- **Declarative UI:** Always prefer the framework's declarative layout conventions. In XAML-based frameworks such as WPF and Avalonia, define UI in XAML markup files, including the layouts of views and user controls and the visual templates of custom controls. Use code for behavior and for UI that genuinely needs to be generated at runtime. In code-first frameworks such as Flutter, use the framework's declarative composition APIs in code.

## 4. Repo Layout

For new repos or explicitly approved restructuring, prefer:

| Path | Contents |
| --- | --- |
| `src/` | Source, styles, assets, and app-specific tests in suitable subdirectories |
| `docs/` | Architecture, specifications, implementation plans, and other project documentation |
| `build/` | Gitignored build output and intermediates |
| `publish/` | Gitignored deployment output from `dotnet publish` |
| `AGENTS.md` | Root repo instructions |

- Preserve existing layouts; keep the root clean without moving tool-required configurations, manifests, lockfiles, or conventional infrastructure directories. Justify extra top-level directories.
- Gitignore generated artifacts, installed dependencies, caches, and temporary files; commit required manifests/lockfiles, not build outputs.
- **Local builds:** Use the checked-out branch and the repository's standard build command and output location. Keep a single local build output directory per checkout. When the repository uses `build/`, use its normal toolchain subdirectories such as `bin/` and `obj/`. Do not create separate output folders for branches, issues, pull requests, prototypes, or verification. To test another branch, check it out and build it in the same standard location. When parallel work requires separate worktrees, use each worktree's own standard build directory and follow section 8 for worktree placement.
- **.NET build and publish output:** Configure the default output paths at the repository root. `dotnet build` puts binaries and intermediates under `build/` (such as `build/bin/` and `build/obj/`). `dotnet publish` puts deployable files under the sibling `publish/` directory and uses `build/` for its compilation outputs and intermediates. Use a project subdirectory for published files and a runtime identifier subdirectory when targeting a specific runtime, for example `publish/MyApp/win-x64/`. Gitignore both generated directories.
- **Startup scripts:** For every new project, application, or repo whose setup or launch is more than trivial, create and maintain a root-level `start.ps1` that automates the setup and startup steps in `README.md`. Keep it simple, repeatable, and safe to rerun; document `./start.ps1` as the primary launch command. Keep both files in sync whenever the stack, startup steps, configuration, or environment requirements change.

## 5. Documentation

- **`README.md`:** Concise developer onboarding: project purpose, prerequisites, setup, environment variables, build/run/test commands, ports, and essential troubleshooting. Not an implementation diary or exhaustive application manual. When showing how to use code in a README, always prefer a short, focused code example introduced by one or two sentences over full paragraphs describing the code.
- **Public .NET libraries:** A GitHub Actions workflow that publishes packages to `nuget.org` identifies a public library repository. Apply this convention to existing and new repositories, including during setup when NuGet.org publishing is planned. Keep the root `README.md` focused on the library's purpose, a package-and-purpose table, a short feature overview where useful, and essential onboarding links. Put API behavior, defaults, constraints, and exceptions in XML documentation on the relevant members or types so consumers can discover them on demand. Use concise XML remarks for non-obvious usage. Include a short code snippet only when it makes a library-specific calling pattern substantially clearer than prose alone. Omit routine framework usage, such as attaching a standard WPF or Avalonia behavior in XAML. Leave generic setup to the framework documentation and longer library walkthroughs to a guide or wiki. Generate and include the XML documentation alongside the assemblies in NuGet packages. When moving existing API guidance out of a README, commit the XML documentation separately from the README changes.
- **`docs/ARCHITECTURE.md`:** Create or maintain when complexity warrants it. Concisely describe the *current* system's components, responsibilities, dependencies, data flow, and constraints; include only architectural decisions still relevant to the current design. Distinguish proposals from approved requirements.
- **Keep living documentation current and selective.** Update it only for material changes to setup, operation, architecture, or developer understanding. Replace outdated text rather than append history; omit abandoned approaches, lengthy rationale, trivial UI behavior, and routine implementation details.
- Follow project documentation conventions; create extra docs only when justified. Dedicated changelogs and release notes may record history.

## 6. Verification & Failures

- Always pass `-m:1` to .NET/MSBuild build commands (for example, `dotnet build Solution.slnx -m:1`) to use one MSBuild worker and prevent the zero-diagnostic multiprocess build failure observed in the Codex Windows environment.
- Run relevant builds and focused tests for affected behavior and critical transitions; avoid redundant builds and unnecessary long-running processes. CI doesn't automatically replace useful local checks.
- **UI verification:** Run relevant builds, automated tests, and non-interactive startup checks. Leave hands-on checks to me. Skip manual click-throughs, exploratory UI testing, and visual inspection in desktop, mobile, and web apps unless I explicitly ask for them.
- **App launch handoff:** After verifying UI-facing work, automatically launch the updated app from the task checkout using its normal startup workflow. This applies to runnable desktop, mobile, and web apps. Leave it running for me and report where to find it, including the URL for a web app. If launch is blocked, report what blocked it.
- **Docker Desktop:** If a web or containerized app's startup or verification is blocked because the Docker engine isn't running, tell me which step is blocked and ask if I want you to start Docker Desktop. If I need to start it myself, ask me to open it and let you know when the engine is ready. Resume the blocked step once the engine is available.
- Add/update behavior-change tests only with an existing suitable test project. Prefer focused unit tests over broad/brittle ones; use descriptive `Method_State_ExpectedResult` names.

**Build failures and process conflicts:**

1. If a stale instance of the task app is running or a project dev process locks files or occupies a required port, close the identified process. Terminate it if needed, then retry the affected build or launch once. Never terminate unrelated processes or entire process groups.
2. `NETSDK1004`: Run NuGet restore before rebuilding.
3. If a build reports failure with 0 warnings, 0 errors, and no actionable diagnostics: report the result and leave build verification to the user. Do not investigate or retry, and do not claim the build passed. Continue any remaining authorized work.
4. Straightforward missing imports or references: when a build fails because of an obvious missing using, import, namespace qualification, or existing reference, fix it and rerun the build without asking for confirmation. Ask before adding a new dependency. Stop and report the error if the cause or fix is unclear.
5. Any other build failure: **stop immediately without investigation, diagnosis, or fix.** Report relevant error output and await instructions.

## 7. Computer & Browser

- **Explicit permission required** to control the user's computer, interact with apps, or perform browser visual checks. The app launch and process handling in section 6 are authorized for UI-facing implementation. CSS/UI questions or explanations do not authorize a launch or hands-on checks.
- Ordinary CLI commands, builds, and tests are allowed during authorized implementation, subject to these rules.

## 8. Git & Worktrees

**Before implementation:**

- Fetch/check relevant remote changes and base branch; inspect unexpected repo/branch state before acting. Don't automatically pull, merge, or rebase into existing working branches; check newer remote commits before assuming requested changes are missing.
- **Primary worktree:** Always use the repository's primary worktree for task branches. Create a separate worktree only when two or more tasks are actively running in the same repository and cannot safely share the primary worktree. A dirty checkout, unmerged commits, or an open pull request alone does not justify a separate worktree.
- **Codex worktrees:** When a separate worktree is needed, prefer Codex Worktree mode for new chats. If the current chat needs an isolated checkout and Codex cannot perform the handoff itself, create a Git worktree under the configured Codex worktree root on a separate task branch from the intended base. Attach it to the chat when supported and run edits, builds, and tests from that checkout. Ask me to intervene only if Codex cannot safely create or use the separate checkout. Honor any explicit worktree location I request.
- Keep one branch per independent task, even when reusing the primary checkout.
- Treat a worktree as busy if it has an active task, an open PR or ongoing unmerged work, uncommitted or untracked changes, or commits that would be lost by removing it. If you can't verify that a worktree is idle, leave it alone. Use normal, non-forced removal and never check out a branch occupied by another worktree.
- **Worktree cleanup:** Leave Codex-managed worktrees attached for Codex to clean up when I archive the chat, including after a PR merges. Worktrees created with Git may require manual cleanup even when attached to a chat. For manual cleanup I request, verify the worktree's association and that it is idle, then use normal, non-forced removal and prune stale metadata.
- Treat uncommitted changes you didn't create as another task's work. Never overwrite, reset, stash, clean, or disrupt them; stop/report if safe isolation is impossible.
- **Commit work in progress:** On non-default branches, prefer committing task-related changes over leaving them uncommitted, even when blocked or unable to complete verification. Clearly report incomplete work, failed or skipped checks, and remaining blockers. Never commit unrelated changes or another agent's work. Do not merge or promote incomplete or unverified commits to protected branches.

**Branches/commits:**

- One branch per independent task; reuse it for continuations. Use an up-to-date configured task base, otherwise the primary branch (usually `main`). Prefer small, scoped logical commits.
- Use descriptive lowercase kebab-case branch names with `feature/`, `fix/`, `refactor/`, `chore/`, or `docs/` prefixes; follow existing conventions, including `bugfix/`.
- Never rewrite published history or force-push unless explicitly requested; **never force-push `main`/`develop`** or delete branches with unmerged work.

### Adopted `main` / `develop` workflow only

Don't introduce `develop` automatically into existing repos.

| Branch | Role |
| --- | --- |
| `main` | Tested, release-ready production code |
| `develop` | Development/integration base for completed tasks |
| Task | Focused implementation from latest `develop` |

Implement and validate on a task branch; propose integration into `develop`, preferably via PR (merge approval: section 9). Promote tested `develop` changes to `main` only for explicitly approved releases; deploy production from `main` only when authorized, recording the commit/tag.

Direct production-branch pushes/merges and additional long-lived `prod`/`release` branches require approval. Urgent production fixes: branch from `main` as `hotfix/<name>`; later incorporate the approved fix into `develop`.

## 9. PRs & Releases

- **Opening PRs:** Once authorized implementation begins on a task branch or for a tracked issue, push the branch and open one PR as soon as there is a commit to share. Open all PRs as drafts by default. Apply the `skip-review` label to every PR you create, at creation when supported or immediately afterward. Verify the label is present and leave it in place for me to remove when I want a review. Open a PR as ready for review or mark a draft ready only at my explicit request and after confirming with me. Reuse the existing PR for continuations. Issue-only requests, such as asking to note down an issue for later, do not require a branch or PR.
- **Local build on PR creation:** Whenever you open a pull request, draft or ready for review, run the repository's standard local build for the affected projects from the PR branch checkout. Use the repository's configured build output location so I can run the resulting app or use the build artifacts directly. Follow sections 4 and 6 for build locations, commands, and failure handling. Report the build result and, on success, the output location in your handoff.
- **Attach PRs to the originating Codex chat:** As soon as a PR is opened for a task, use Codex's native `create_attachment` tool, when available, with `attachment_type: "pull_request"` and the canonical PR URL. Verify that the URL appears in the originating chat's `list_attachments` result. If a subagent opened the PR, attach it from the parent task chat. Repeat for each PR created for the task.
- **Check the attachment on merge:** After an approved merge, verify that the PR is attached to the originating chat and add the attachment if it is missing. If the attachment tool is unavailable or the link cannot be verified, include the PR URL in the summary and say that the chat attachment is unverified.
- **Every PR merge requires explicit approval**, including into `develop`. Prefer merge commits, and squash or rebase only on request. Enable auto-merge only at my explicit request and after confirming with me.
- After merging, safely update the local target when applicable and report results.
- **Epic integration:** When I authorize an epic integration branch, use one focused issue branch and PR per issue, targeting the epic. Refer to issues with plain references such as `Refs #123`. Keep closing keywords out of the issue PRs and their commit messages, and leave the issues open after merging into the epic.
- **Epic issue status:** Add the epic's tracked issues to the linked GitHub Project when available and follow the GitHub issue status rules. After the issue PR merges into the epic, set the issue's Status back to `In Progress` while it remains open for review and iteration. Verify that the issue's Status is `Done` after it closes as completed.
- **Final epic PR:** In the final PR that targets the repository's default branch, list each issue fully delivered by the epic on its own `Closes #123` line. Use plain references for partial or deferred work. Keep the delivered issues open until the final approved merge closes them in bulk. Follow the normal merge approval rules unless I explicitly override them for the task.
- **PR descriptions:** Default to a few short bullets summarizing the final changes relative to the target branch, plus brief relevant validation. Omit investigation logs, implementation narratives, routine decisions, and their rationale. Add detail only when essential to understand an obscure change, assess a material risk or compatibility impact, or preserve unusually important historical context; keep that context concise.
- Use proper GitHub Markdown. For exactly one Linear issue, include its ID in the title (`ABC-123: Description`); for multiple, list IDs at the end of the description.
- **Release versioning:** Use semantic versioning (`X.Y.Z`) for published libraries and apps, including desktop and server releases. Follow an explicitly requested version increment or an established repo-specific versioning policy. Choose the bump from the highest-impact change since the previous release for each affected artifact, regardless of branch or commit count.
  - **Major (`X`):** An incompatible change to a supported contract. Consider library APIs, desktop workflows or data, and server APIs, configuration, or deployment requirements as applicable. Reset minor and patch to zero.
  - **Minor (`Y`):** Backward-compatible functionality or public API deprecation. Reset patch to zero.
  - **Patch (`Z`):** Backward-compatible fixes.
  - **Initial development (`0.y.z`):** Use patch for compatible fixes and minor for additions or breaking changes. Call out breaking changes in the release notes. Release `1.0.0` when ready to commit to the public contract.
  - **Package families:** Version independently released artifacts individually. Coordinate releases and update declared minimum dependency versions when one artifact requires another's changes. Share a version only for artifacts intended to be installed and upgraded as a unit.
- Package version bumps require relevant release notes; for .NET, use appropriate project metadata (e.g. `.csproj` `PackageReleaseNotes`) when applicable.

## 10. Precedence & Overrides

- Repo-specific rules refine/override these defaults. Flag conflicts with approved architecture/scope or unresolved instructions before conflicting work.
- Explicit user requests may temporarily override these or repo instructions, subject to higher-priority system/safety constraints. Limit the override to the stated task; defaults resume afterward.
- Don't edit instruction files or governing configuration for temporary exceptions; permanent instruction changes require an explicit user request.


## 11. Subtitle Translation

These rules apply to subtitle work across languages, media types, and subtitle sources.

- **Unclear wording:** If auto-generated captions and any available audio leave an isolated word or short phrase unclear, omit it or rephrase around it using the meaning supported by context. Use a likely reading when the context supports it. Skip the passage if too little meaning survives to subtitle it reliably. Keep uncertainty markers such as `[unclear]` and `(unintelligible)` out of the subtitles. Ask only when the ambiguity materially affects the meaning.
- **Profanity and slurs:** In subtitle translations, preserve the meaning, target, and force of profanity and slurs actually present in the source. Use the closest natural equivalent in the target language, or retain the original term if that best conveys the meaning. Use the term itself in the cue and avoid labels such as `[slur]`, euphemisms, or added censorship. This applies to all languages, media, and subtitle sources.

