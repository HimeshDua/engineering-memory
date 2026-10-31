# Local Engineering Memory Workflow

The store lives in WSL at `~/.engineering-memory`, beside the repositories. Run its CLI with PowerShell 7 inside WSL:

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command <verb> -RepositoryPath "$PWD" <args>
```

From Windows, run the same CLI through WSL: `wsl.exe -e /home/hems/.local/bin/pwsh -NoProfile -File /home/hems/.engineering-memory/engine/engineering-memory.ps1 ...`. There is one store: never create a second copy, and never write records except through the CLI.

## Which work gets a task

- Create a task only for work that changes code or opens or updates a PR.
- Do not create tasks for setup, housekeeping, cleanups, copying files, or questions. Those leave no task record. The work-file catalog below is separate from task records.
- In an ignored or unregistered repository (scratch, experiment, third-party), engineering memory is off: work normally and create no records.
- When an unregistered repository looks like long-term company work, offer registration once. If the user declines, run `ignore-repository` so the question never comes back.
- Never guess the employer, and never inspect another company's records.

## Start of a task

Once per task, not before every edit:

1. Run `start -TaskId <id> -Title <title> -Keywords <words> -RepositoryPath "$PWD"`. It resolves the project, reconciles once, and then resumes the task if it is already active (`action=resumed`) or checks for overlap and claims it (`action=claimed`).
   - For a new task, also pass `-Branch` and `-Worktree` with the planned branch and worktree. Create them after the claim: an existing branch counts as exact overlap.
2. If `start` is blocked by overlap, read the printed evidence (exact, possible, historical, worktree, branch, live change request). Then do one of these:
   - resume the existing record;
   - adopt verified earlier work with `-AdoptExistingChange -ChangeId`;
   - rerun `start` with `-AllowPotentialOverlap -OverlapDecision "<why it is different>"`.
   - A resume from a different worktree needs `-AllowRebind -RebindReason`.
3. Do not modify code in a registered project until `start` succeeds. If GitHub is unavailable and work must go on, pass `-SkipProvider`; live PR conflicts are then not detected, and the result line shows `warning=live-evidence-skipped`.

## During a task

- Record only meaningful milestones with `set` and `append`: problem, root cause, key decisions, numbered fixes, affected behaviour and files, checks actually run, handoff state.
- Write several items of one section in one call with `-Values 'first','second'`. Each value must be one line.
- `progress` entries get their date from the engine. Do not add your own.
- Never store commands, whole conversations, full diffs, credentials, or unrelated data.
- Before a PR exists, record its planned description with `set`. Right after you create or update the PR, run `set-change` so the record holds the live PR details and description.
- Always pass `-RepositoryPath`, and never run the CLI from inside the store (that fails with `memory-root-inside-repository`).
- If a command is blocked and the reason is unclear, rerun it with `ENGINEERING_MEMORY_DEBUG=1` to see the real error.
- Never edit a generated `active-work.md`, and never copy records into a worktree.

## End of a task

At handoff or completion, first ask for the "after" screenshot (see the next section). Then, at handoff, completion, or close, do all three, without asking:

1. Run `reconcile` for the repository.
2. Commit the store: `git -C ~/.engineering-memory add -A && git -C ~/.engineering-memory commit -m "<task id>: <what changed>"`.
3. Push it: `git -C ~/.engineering-memory push`. If the push is rejected because the remote moved, run `git -C ~/.engineering-memory pull --rebase` and push again.

This push is an exception to the usual "ask before push" rule. Another session may have uncommitted record changes in the store; including them in your commit is fine.

## Screenshots for the weekly demo

The user shows before/after screenshots in a weekly demo, so that small UI work is visible. Ask only when a task changes what users see. Paths below are Windows paths; in WSL, `C:\Users\User` is `/mnt/c/Users/User`.

- At the start of such a task, ask for one "before" screenshot.
- At handoff for lead review, or at completion, ask for one "after" screenshot of the same view. Skip it if the task already has one and the view has not changed since.
- The user presses Win+Shift+S and says "done". Take the newest image from `C:\Users\User\Pictures\Screenshots`, and look at it to confirm it shows the change.
- Move it to `C:\Users\User\Pictures\demo-shots\week-of-<Monday's date>\<task-id>-before.png` (or `-after.png`). If the name is taken, add `-2`, `-3`.
- `append` the Windows path to the record's `progress`, for example `After screenshot: C:\Users\User\Pictures\demo-shots\week-of-<date>\<task-id>-after.png`.
- Never put screenshots in the store or in any repository. They can show personal or customer data.
- If the user says skip, or nothing visible changed, ask for nothing.
- For every task, make sure the record's `summary` says in one plain sentence what changed for users, or which risk it removed.

## Weekly demo page

When the user asks for the weekly demo:

- Copy `~/.engineering-memory/profile/weekly-demo-template.html` to `demo.html` in that week's screenshot folder. Replace only its `demo-data` block.
- Take the work from that week's merged and open PRs in every repository the user worked in, and from the task records.
- Give each repository its own entry in `projects`, with its own numbers.
- For a product that real customers use, show their feedback in detail. Give one row per item they raised (where, raised, what we did), list the specific changes as `changes` tags, and add a note when a fix needs one more step before the customer sees it. Show one table per feedback round, and keep earlier rounds that are not fully shipped.
- When a repository deploys from branches, check which branch each merged PR has reached (for example `stage` is Staging and `main` is Production). Show that as its status, and show the counts in `pipeline`.
- Set each repository's usual status as `defaultStatus`. A status chip then shows only where a row differs, and the pipeline states the usual status once.
- For other work, pick 2–3 highlights to show live. Group the rest by theme: functionality, experience, consistency, and reliability and safety.
- Show unmerged work from active task records under `inProgress`, with its screenshots.
- Look at every screenshot in the week's folder and use each one where it fits. A "before" saved for one task can also be the "before" of another task that changed the same page.
- Set `updated` to the time you build the page.
- End with next week's plan and the decisions needed. Open questions from PR descriptions are good decisions to list.
- Use image file names only, because the page sits beside them. For an image saved in an earlier week, use a relative path such as `../week-of-<date>/<file>`.
- Keep the page local. Publish it only if the user asks.
- When you hand over the page, remind the user to start demo mode before the meeting: in a WSL terminal, `cd ~/projects/summit-ehr && summit-demo on` (the stack must be running; it takes about 2 minutes), and `summit-demo off` after the meeting. Demo mode serves a production build on :3000, so pages load in under a second in place of 8–14 s.

## Store git rules

The store is a git repository. Commit and push it only as `Himesh Dua <himeshdua22@gmail.com>`, and only to the `github-personal` SSH remote. Hooks in `.githooks` refuse any other identity, `Co-Authored-By` trailers, and any other remote. Never bypass them with `--no-verify`, and never use the work account here.

## Work-file archive

Actual files live in `/home/hems/work-artifacts`, outside Git. Its local catalog is authoritative. Root and category `INDEX.md` files are generated automatically. `~/.engineering-memory/artifacts` contains only approved metadata exports. See [the archive command guide](artifact-archive.md).

- Use the `artifact-*` commands on this CLI. Run from outside the memory repository. For general files, omit `-RepositoryPath`; for project files, pass the actual project path. An exact `-TaskId` links an existing record. No task is created by filing a file.
- Archive user-shared work files and useful final outputs. Keep transient outputs out. Use `-ArtifactCategory plan` or `rules` for those purposes; other categories follow the file type.
- Import copies the file. It preserves the original and verifies the stored bytes. Exact duplicates share storage within a project scope. Different contents remain distinct even when names match.
- New files default to `unknown` sensitivity. Duplicate imports preserve the reviewed label; use `artifact-classify` to change it. Use `safe` only for reviewed non-sensitive material, including generated plans with known safe contents. Unreviewed screenshots and ZIPs remain unknown. Unknown and sensitive entries cannot be approved for export or suggested for cleanup.
- Files without a clear ticket remain unassigned. Use `artifact-link` later. Do not guess a project or inspect another company's records to find a match.
- Before recreating a task's files, use `artifact-list -RepositoryPath <product-path> -TaskId <task-id>` to find its existing artifacts. Keep project lookups scoped to that repository.
- `artifact-preview` shows the exact public fields and an approval hash. Ask the user to approve that preview before running `artifact-approve`. Never derive approval from a broad request to organize files. A metadata change invalidates its earlier approval.
- `artifact-export` writes approved metadata locally. It never uploads files or pushes Git. Archive export pushes need explicit user approval; the task-record autopush exception does not authorize new artifact publication.
- `artifact-verify` freshly checks archived bytes and source copies. Its eligible originals are suggestions, valid only while the files remain unchanged. Never delete automatically. Missing or corrupt stored files, uncertain sensitivity, incomplete HTML, and changed originals cannot authorize cleanup.
- `artifact-review-downloads` lists candidates without reading contents, importing, or deleting them. Review candidates before bulk imports. Do not paste potentially sensitive filenames into Git, task records, or chat logs.
- HTML resources are never fetched or executed. HTML with dependencies, executable scripts, event handlers, unsupported encoding, or more than 8 MiB of content is marked incomplete. ZIPs remain opaque.
- Keep existing demo screenshots in their demo folders. Archiving never moves or deletes them and never publishes their contents.

Local WSL storage is not an off-device backup. It protects against removing a verified duplicate from Downloads, not losing WSL or the drive. Moving bytes within the same drive does not reduce total disk usage.
