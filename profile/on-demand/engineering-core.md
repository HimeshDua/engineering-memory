# Engineering core

Adopted 2026-12-05. The profile points here at the start of every code task.

How every task runs, in every repo. A repo's own `AGENTS.md` wins where it differs, and the firm rules in the profile (Checks, Git and PRs, Risky actions) win over this file. Where knowledge lives is in `repo-knowledge.md`; this file does not repeat it.

## 1. One task, one branch, one worktree

- Claim the task first with engineering memory `start`, then create the branch and worktree it names.
- Branch from the repo's base branch. The repo's `AGENTS.md` names it; ask when it does not.
- Put worktrees in the one git-ignored folder the repo names (default `.worktrees/` at the repo root). Never inside `.agents/`, `.codex/` or `.cursor/`.
- One task changes one area. Work that is out of scope becomes a follow-up, not part of this branch.

## 2. Build

- Reproduce first: a failing test before the fix or the feature. For UI, a failing e2e or component test, or a screenshot of the broken state when a test is not practical.
- Fix the root cause with the smallest change that passes. Refactor only with the test green.
- Run the narrow test while you work, and the repo's gate command (`make check`, `pnpm check`) before the PR.

## 3. Definition of done (every PR)

A PR is ready only when each line is true or marked "not needed" in its description:

1. The repo's gate command passes locally. Name each check you ran.
2. One independent review for a substantive change (other model family, read-only). Real findings are fixed.
3. Current-state docs changed in the same PR when behaviour, commands, environment variables or boundaries changed.
4. A what-changed fragment for anything users can see, or the line "No release note: nothing visible changed".
5. A decision file for each real choice (see `repo-knowledge.md`).
6. Screenshots for a visible change; before and after when the weekly demo needs it.
7. The engineering-memory record holds the summary, checks run and handoff state.

## 4. Pull requests

- One task per PR, small enough to review in one sitting. A big feature uses an umbrella PR for review and split PRs that merge (profile rule).
- Open as a draft while you still push fixes. Mark it ready when the definition of done holds; CI after that costs money on every push.
- Commit locally and push once per round of fixes.
- Description, in this order: what changed for users, how to test, screenshots, follow-ups, open questions. Keep the person's own "My wording:" block word for word.
- A stacked PR states the stack and the merge order in its description.

## 5. Merge and close

- Merge only when asked. The session that wrote a PR fixes and merges it; other sessions send findings.
- Merge with a merge commit (profile rule). In a stack, never squash a PR that another PR builds on.
- After the merge: `reconcile`, then `commit` for the task record. Ask before removing the worktree or branch.

## What each repo decides for itself

The base branch, the gate command, the e2e tool, the release mechanism, and any extra review (Greptile, Loom, a human reviewer). Each repo states these in its `AGENTS.md`.
