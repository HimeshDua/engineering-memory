# Local Engineering Memory Workflow

The store lives in WSL at `~/.engineering-memory`, beside the repositories. Run its CLI with PowerShell 7 inside WSL:

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command <verb> -RepositoryPath "$PWD" <args>
```

From Windows, run the same CLI through WSL: `wsl.exe -e /home/hems/.local/bin/pwsh -NoProfile -File /home/hems/.engineering-memory/engine/engineering-memory.ps1 ...`. There is one store: never create a second copy, and never write records except through the CLI.

## Which work gets a task

- Create a task only for work that changes code or opens or updates a PR.
- Do not create tasks for setup, housekeeping, cleanups, copying files, or questions. Those leave no task record. The work-file archive (last section) is separate from task records.
- In an ignored or unregistered repository (scratch, experiment, third-party), engineering memory is off: work normally and create no records.
- When an unregistered repository looks like long-term company work, offer registration once. If the user declines, run `ignore-repository` so the question never comes back.
- Never guess the employer, and never inspect another company's records.

## Start of a task

Once per task, not before every edit:

1. Run `start -TaskId <id> -Title <title> -Keywords <words> -Goal <G1|unplanned> -RepositoryPath "$PWD"`. It resolves the project, reconciles once, and then resumes the task if it is already active (`action=resumed`) or checks for overlap and claims it (`action=claimed`).
   - For a new task, also pass `-Branch` and `-Worktree` with the planned branch and worktree. Create them after the claim: an existing branch counts as exact overlap.
2. If `start` is blocked by overlap, read the printed evidence (exact, possible, historical, worktree, branch, live change request). Then do one of these:
   - resume the existing record;
   - adopt verified earlier work with `-AdoptExistingChange -ChangeId`;
   - rerun `start` with `-AllowPotentialOverlap -OverlapDecision "<why it is different>"`.
   - A resume from a different worktree needs `-AllowRebind -RebindReason`.
3. Do not modify code in a registered project until `start` succeeds. If GitHub is unavailable and work must go on, pass `-SkipProvider`; live PR conflicts are then not detected, and the result line shows `warning=live-evidence-skipped`.

## Project goals

- Each project can have a `goals.json` with the owner's current goals, deadlines and parked work. Goals are listed in priority order: G1 first. Session hooks show them at start and after compaction, and `start` prints them.
- If a registered repo shows no goals, run `-Command goals` once. No output means the project has none.
- Pass `-Goal <id>` on `start` to say which goal the task serves, or `-Goal unplanned` when it serves none. The choice is logged as a progress entry.
- Agents change `goals.json` only when the owner asks. Otherwise they suggest changes in their summary. `goals-review` stamps the review date, commits only `goals.json`, then pushes the store like `commit`; run it only when the owner has reviewed the goals. Task commits never include `goals.json`.
- A direct ask from the owner beats a goal. Goals set defaults, never refusals. Treat draft or stale goals as hints.

## During a task

- Record only meaningful milestones with `set` and `append`: problem, root cause, key decisions, numbered fixes, affected behaviour and files, checks actually run, handoff state.
- Write several items of one section in one call with `-Values 'first','second'`. Each value must be one line.
- `progress` entries get their date from the engine. Do not add your own.
- Never store commands, whole conversations, full diffs, credentials, or unrelated data.
- Before a PR exists, record its planned description with `set`. Right after you create or update the PR, run `set-change` so the record holds the live PR details and description.
- `reconcile` updates active records only. When a PR merges or closes after its record is finished, run `refresh-change` (`-TaskId <id>` for one record), then `commit -TaskId <id>` for each record it names. It changes only the PR state.
- Always pass `-RepositoryPath`, and never run the CLI from inside the store (that fails with `memory-root-inside-repository`).
- If a command is blocked and the reason is unclear, rerun it with `ENGINEERING_MEMORY_DEBUG=1` to see the real error.
- Never edit a generated `active-work.md`, and never copy records into a worktree.

## Decision IDs: one shared list

Many conversations and pull requests run at once, and each one can add decisions (`docs/decisions/D1434.md`). Take every decision ID from the shared list, so two of them never use one number. This holds in every registered repository that has `docs/decisions/`, also for work with no task record.

The list is `companies/<company>/projects/<project>/decision-ids/`, one small file per ID. It says who holds the ID: task, branch, PR and a one-line title. The decision itself stays in the repository. The PR is a field, never a folder: an ID is needed before its PR exists, and one PR can hold several.

```bash
python3 ~/.engineering-memory/engine/decision-ids.py claim --task <TASK-ID> --title "<the decision in one line>" [--title "<a second one>"] [--branch <branch>]
python3 ~/.engineering-memory/engine/decision-ids.py list [--all] [--grep <word>]
python3 ~/.engineering-memory/engine/decision-ids.py update --id D1434 --pr <number>
python3 ~/.engineering-memory/engine/decision-ids.py check
python3 ~/.engineering-memory/engine/decision-ids.py release --id D1434 --reason "<why it is dropped>"
```

1. **Claim before you write the ID anywhere**: a decision file, plan, brief, comment, test or PR. Pass `--branch` unless you run it in that branch's own worktree. Never pick a number yourself, and never take it from the repository's own next-ID script, which cannot see unpushed work.
2. **Several PRs or helpers in one conversation:** the lead claims all the IDs in the plan, each with its PR's `--branch`, and gives each helper its own. Helpers never claim.
3. **Read each `similar:` line that `claim` prints.** Another conversation may be deciding the same thing. Read its decision, then build on it, name it, or tell the user when the two disagree.
4. **Run `check` in the branch's worktree** before the first push, after you merge the base branch in, and before you mark the PR ready. On a clash, a decision that is already on the base branch keeps its ID. If neither is, the one that holds the ID in the list keeps it. The other one claims a new ID, renames its own file and every mention, and runs `release` on the old ID if it held it.
5. **After you open the PR**, run `update --pr`. When a decision is dropped, run `release`. A number is never used again, so gaps are normal.

Never edit another conversation's or teammate's decision file, and never edit the list by hand. Teammates do not use this list: their IDs are seen once they push, so rule 4 still matters. The names of tasks and branches are already checked by `start`.

## End of a task

At handoff or completion, first ask for the "after" screenshot (see the next section) when the task changed what users see. Then, at handoff, completion, or close, do all three, without asking:

1. Run `reconcile` for the repository.
2. Run `commit -TaskId <id> -Value "<what changed>" -RepositoryPath "$PWD"`. It commits only this task's record, its learning proposals and the project's `active-work.md`, then pushes. When the remote moved, it rebases with autostash and pushes again.
3. Check the result line: `pushed=yes`, or `pushed=no` when the store has no upstream. On `store-push-failed` or `store-autostash-conflict`, report it to the user; do not commit other sessions' files to work around it. After the cause is fixed, run `commit` again: it pushes any commit still waiting.

This push is an exception to the usual "ask before push" rule. Leave other sessions' uncommitted record changes alone; each session commits its own task.

## Waiting for CI

To wait for a pull request's required CI job, use the shared watcher. Never write your own polling loop.

```bash
python3 ~/.engineering-memory/engine/watch-ci.py --pr <number> [--repo owner/name] [--job "<check name>"]
```

- Run it in the background. It ends on its own, and you are notified when it does.
- With no `--job`, it reads the repository's required job from `~/.engineering-memory/config/ci-watch.json`. Add a repository there the first time you watch one; never guess a job name.
- It follows the PR's head, so a new push re-pins it. It survives a cancelled run that gets rerun, falls back to `gh pr checks` when the API fails, and backs off on `gh` errors.
- The last line is JSON with the verdict. Exit codes: 0 pass, 1 fail, 2 cancelled, 3 timeout, 4 error, 5 closed, 6 missing.
- Merge only on exit 0, and only when the user asked for a merge.

## PR reviews and the daily summary

The user's daily summary counts the PRs they reviewed, per person. Most reviews run in chat and never reach GitHub, so log each one.

```bash
python3 ~/.engineering-memory/engine/reviews.py log --pr <number> [--repo owner/name] [--verdict approve|changes|comment] [--findings <n>] [--posted]
python3 ~/.engineering-memory/engine/reviews.py summary [--since today|yesterday|7d|YYYY-MM-DD] [--json]
```

- Run `log` once when you finish a review of someone else's PR for the user: posted or not, by you or by a reviewer agent you ran. Do not log the user's own PRs or a reviewer pass on your own work.
- `log` commits and pushes only its own file, like `commit`. Another review of the same PR that day adds a round.
- For a daily summary, status or weekly report, run `summary` and include its per-person lines. It merges the log with reviews posted on GitHub and counts each PR once a day.
- `config/people.json` maps a GitHub login to a name. Add a person there when the summary shows only a login.

## Screenshots and the weekly demo

The user shows before/after screenshots in a weekly demo, so that small UI work is visible.

- When a task changes what users see, ask for one "before" screenshot at the start. At handoff for lead review, or at completion, ask for one "after" screenshot of the same view; skip it if the task already has one and the view has not changed since.
- If the user says skip, or nothing visible changed, ask for nothing.
- Before you file a screenshot, and when the user asks for the weekly demo, read `~/.engineering-memory/engine/weekly-demo.md` and follow it.
- For every task, make sure the record's `summary` says in one plain sentence what changed for users, or which risk it removed.

## Store git rules

The store is a git repository. Commit and push it only as `Himesh Dua <himeshdua22@gmail.com>`, and only to the `github-personal` SSH remote. Hooks in `.githooks` refuse any other identity, `Co-Authored-By` trailers, and any other remote. Never bypass them with `--no-verify`, and never use the work account here.

## Work-file archive

Actual files live in `/home/hems/work-artifacts`, outside Git. Before any `artifact-*` command, before you recreate a task's files, and before you suggest removing a file, read the Rules section of `~/.engineering-memory/engine/artifact-archive.md` and follow it. That file also holds the commands.
