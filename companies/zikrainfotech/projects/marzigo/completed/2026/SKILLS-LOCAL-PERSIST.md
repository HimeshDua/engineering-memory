<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SKILLS-LOCAL-PERSIST",
  "title": "Local skills publish writes to the shared Wrangler state folder",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/skills-local-persist",
  "worktree": "/home/hems/projects/marzigo/.worktrees/skills-local-persist",
  "claimId": "602b4b27-01de-45db-b11c-7ab2f11328d1",
  "startedAt": "2026-12-07T17:43:41.3281106+05:00",
  "updatedAt": "2026-12-28T23:19:41.8579594+05:00",
  "completedAt": "2026-12-07T18:52:16.9169237+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical tasks only: D928 moved cmo-jobs dev state, skill map page built the endpoint; this fixes the publish script path",
  "changeRequest": {
    "provider": "github",
    "id": "638",
    "url": "https://github.com/marzigo/marzigo/pull/638",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/skills-local-persist",
    "title": "Publish local skills to the shared Wrangler state folder",
    "updatedAt": "2026-12-07T14:09:38Z",
    "mergedAt": "2026-12-07T13:57:19Z",
    "closedAt": "2026-12-07T13:57:19Z"
  }
}
engineering-memory:metadata:end -->

# SKILLS-LOCAL-PERSIST: Local skills publish writes to the shared Wrangler state folder

## Summary
<!-- engineering-memory:summary:start -->
Local skills publish now writes to the same Wrangler state folder pnpm dev reads, so the skill map loads skill files locally.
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
- None recorded.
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
- biome and tsc on publish.ts clean,dry run shows --persist-to repo .wrangler/state on r2 put and d1 execute,build replayed into thecmo-200 state; user saw SKILL.md load on 8787
- fresh worktree: db:migrate:local then skills:publish -- local exit 0; R2 and D1 land in repo .wrangler/state, apps/app/.wrangler never created
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T17:43:41.3281106+05:00 — Task claimed.
- 2026-12-07T18:05:07.0290048+05:00 — Committed 201e0102d on fix/skills-local-persist; not pushed, no PR; pnpm check not run yet
- 2026-12-07T18:28:26.2775833+05:00 — PR 638 marked ready; merged origin/main (progress.md append conflict) and pushed b6e94641f; waiting on CI to merge
- 2026-12-07T18:51:35.3173325+05:00 — PR 638 ready; watcher merges it with a merge commit when CI is green
- 2026-12-07T18:52:16.9169237+05:00 — Task closed as completed: Fix done and verified; PR 638 open, merges when CI is green
- 2026-12-28T23:19:41.8579594+05:00 — Change request state refreshed: draft to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `pnpm skills:publish -- local` now passes `--persist-to <repo>/.wrangler/state` to the R2 uploads and the D1 index refresh. That is the folder `pnpm dev` and `pnpm db:migrate:local` already use (Card 18, D928).
- Before, the local files and index landed in `apps/app/.wrangler/state`, which `pnpm dev` never reads. So locally the skill map's `GET /api/skill-map/skills/:name` answered 502 `read_failed`, and "How the skill works" said the skill file did not load.
- The header comment in `skills/build/publish.ts` is corrected.
- `docs/runbooks/skills.md`: the local steps say where the state goes, and the one-Worker `wrangler dev` command gets the same `--persist-to` flag.

## How to test
1. In a fresh checkout: `pnpm db:migrate:local`, then `pnpm skills:publish -- local`.
2. Check that `.wrangler/state` at the repo root holds the R2 and D1 state, and `apps/app/.wrangler` does not exist.
3. `pnpm dev`, sign in, open a skill on `/app/skill-map`: the skill file loads.

## Checks run
- Biome and `tsc` on `publish.ts`: clean.
- `pnpm skills:publish -- local --dry-run` prints `--persist-to <repo>/.wrangler/state` on both the R2 and D1 commands.
- Fresh worktree: `pnpm db:migrate:local` and `pnpm skills:publish -- local` both exit 0, the state lands at the repo root, and `apps/app/.wrangler` is never created.
- The same build written to a running dev server's state: the skill file loads in the skill map.
- Not run locally: full `pnpm check`.

## Notes
- No release note: nothing visible changed for users. This is local dev tooling only.
- No decision logged: this follows Card 18 and D928.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799241957&installation_model_id=444514&pr_number=638&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F638&variant=show_it_working&signature=9d11121e17f69c27e0eb08bee273476754f081697724340239901b26844cbf63"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/638?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
