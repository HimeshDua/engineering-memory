<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-204",
  "title": "Copy .dev.var on new worktrees",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/worktree-env",
  "worktree": "/home/hems/projects/marzigo/.worktrees/worktree-env",
  "claimId": "d2845a78-bb79-4306-9afb-94ed2d58b5ff",
  "startedAt": "2026-12-07T22:43:26.1746798+05:00",
  "updatedAt": "2026-12-07T22:43:46.4719015+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "644",
    "url": "https://github.com/marzigo/marzigo/pull/644",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "chore/worktree-env",
    "title": "THECMO-204: pnpm worktree:env links local secrets into new worktrees",
    "updatedAt": "2026-12-07T17:42:44Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-204: Copy .dev.var on new worktrees

## Summary
<!-- engineering-memory:summary:start -->
New worktrees get the local secrets file with pnpm worktree:env, so localhost sign-in survives Worker reloads.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D984 (owner): pnpm worktree:env symlinks the main checkout root secrets file into a worktree root and apps/app, apps/public, apps/jobs; never opens or replaces it; agents may run only this command
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome clean on the script and package.json,Script run twice in the worktree: linked four, then kept four; no secrets file in git status,Temp repo: dangling link reported with exit 1; subfolder run finds the main checkout,Redesign stack restarted: no throwaway secret warning after a sign-in request
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T22:43:26.1746798+05:00 — Task claimed.
- 2026-12-07T22:43:43.5391914+05:00 — Root cause: new worktrees had no secrets file, so the app used a throwaway BETTER_AUTH_SECRET and every Worker reload signed the owner out,PR 644 opened with the script, CLAUDE.md and AGENTS.md rule exception, D984 and a progress line,Codex Sol high review: no P1; fixed both P2s (absolute git dir from subfolders, dangling links reported with exit 1); P3 (git add -f) left as a follow-up,PR 644 marked ready; the owner merges when CI is green
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-204

## What changed
- New `pnpm worktree:env` (`scripts/worktree-env.mjs`). Run it once in a new worktree. It links the main checkout's root local secrets file into the worktree root and into `apps/app`, `apps/public` and `apps/jobs`, where `wrangler dev` reads it.
- It makes symlinks only. It never opens the file, and it never replaces a file or link that is already there, so a second run changes nothing.
- `CLAUDE.md` lists the command, and hard rule 9 names it as the one allowed exception. `AGENTS.md` says the same. Logged as D984 (owner decision).

## Why
A new worktree starts without the gitignored secrets file. The app then runs with a throwaway sign-in secret, so every Worker reload (a rebuild, a config change) signed the owner out of localhost.

## How to test
1. Create a worktree, then run `pnpm worktree:env` in it: four lines say `linked`.
2. Run it again: every line says `kept`.
3. `pnpm dev`: the log no longer warns "No BETTER_AUTH_SECRET; using a throwaway one".

## Checks
- Codex Sol (high) review: no P1. Fixed both P2s: the main checkout is found from any subfolder (`--path-format=absolute`), and a dangling link is reported with exit 1 instead of "kept". Tested both in a temp repo.
- Biome on the script and `package.json`: clean.
- Ran the script twice in this worktree: linked four files, then kept all four. `git status` shows no secrets file.

## Follow-ups
- `git add -f` could still stage an ignored secrets link. A CI check that rejects any tracked secrets path would close that (Sol P3).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799257019&installation_model_id=444514&pr_number=644&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F644&variant=proof_this_pr&signature=98efd048105814d775179e472ab51776fc3beb802053ca7d31b60fd887c29160"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/644?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
