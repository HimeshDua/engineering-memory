# Local Engineering Memory Workflow

The store lives in WSL at `~/.engineering-memory`, beside the repositories. Run its CLI with PowerShell 7 inside WSL:

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command <verb> -RepositoryPath "$PWD" <args>
```

Windows tools reach the same store at `\\wsl.localhost\Ubuntu\home\hems\.engineering-memory`; from Windows, run the CLI through WSL (`wsl.exe -e /home/hems/.local/bin/pwsh -NoProfile -File /home/hems/.engineering-memory/engine/engineering-memory.ps1 ...`). Old `\\wsl.localhost\...` repository paths are still accepted. There is one store: never create a second copy, and never write records except through the CLI.

For every Git repository, resolve it through `~/.engineering-memory/config/registry.json` before starting work. If resolution reports the repository as ignored, or it is an unregistered scratch, experimental, or third-party repository, engineering memory is not active there: proceed with normal work and create no records. When an unregistered repository looks like long-term company work, offer registration once; if the user declines, record the decision with `ignore-repository` so the question is never repeated. Never guess the employer or inspect other company namespaces.

Before starting or resuming work on a task in a registered project (once per task, not before every individual edit):

1. Run `start -TaskId <id> -Title <title> -Keywords <words> -RepositoryPath "$PWD"`. For a new task also pass `-Branch` and `-Worktree` with the planned branch and worktree; create them after the claim, because an existing branch counts as exact overlap. `start` resolves the project, reconciles once, resumes the task when it is already active (`action=resumed`), and otherwise runs the overlap check and claims it (`action=claimed`).
2. If `start` is blocked by overlap, inspect the printed exact, possible, historical, worktree, branch, and live change-request evidence. Then resume the existing record, adopt verified pre-existing work (`-AdoptExistingChange -ChangeId`), or rerun `start` with `-AllowPotentialOverlap -OverlapDecision` explaining why the overlap is distinct. A resume from a different worktree needs `-AllowRebind -RebindReason`.
3. In a registered project, do not modify code unless `start` (or `claim`/`resume`) succeeds. If live GitHub state is unavailable and work must continue, pass `-SkipProvider`, accept that live change-request conflicts will not be detected, and note that the result line carries `warning=live-evidence-skipped`.

The separate `resolve-project`, `reconcile`, `check`, `claim`, and `resume` commands still work; use them only when a step needs to run on its own.

During work, use CLI `set`/`append` operations to record only meaningful milestones: problem, established root cause, important decisions, numbered fixes, affected behavior/files, checks actually performed, and handoff state. Record several items of one section in a single call with `-Values 'first','second'`. Values must be single-line. `progress` entries are timestamped by the engine, so do not add your own date. Always pass `-RepositoryPath` and never run the CLI from inside the store, which is refused with `memory-root-inside-repository`. Do not store commands, complete conversations, full diffs, credentials, or unrelated data. When a command is blocked and the reason is unclear, rerun it with `ENGINEERING_MEMORY_DEBUG=1` to print the underlying error.

Before a change request exists, record its proposed description through CLI `set`. Immediately after creation and after later updates, use `set-change` so exact live metadata and the current description are stored. At handoff and completion, run `reconcile`. Never edit a generated `active-work.md`, never copy records into a worktree, and never search another company during normal project work.

The store is a git repository. Commit and push it only as `Himesh Dua <himeshdua22@gmail.com>`, and push only to the `github-personal` SSH remote. Hooks in `.githooks` refuse any other identity, `Co-Authored-By` trailers, or any other remote; never bypass them with `--no-verify`, and never use the work account here.

At the end of each task (handoff, completion, or close), commit and push the store without asking: `git -C ~/.engineering-memory add -A && git -C ~/.engineering-memory commit -m "<task id>: <what changed>" && git -C ~/.engineering-memory push`. This is an exception to the usual "ask before push" rule. Another session may have uncommitted record changes in the store; including them in your commit is fine. If the push is rejected because the remote moved, run `git -C ~/.engineering-memory pull --rebase` and push again.

Portable personal learning requires a company-isolated proposal and explicit user approval. Never copy company task content directly into personal memory.
