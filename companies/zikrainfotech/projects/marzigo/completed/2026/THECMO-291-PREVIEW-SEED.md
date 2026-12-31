<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-PREVIEW-SEED",
  "title": "Preview seed fills the v2 Zernio operation list",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-v2-preview-seed",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-preview-seed",
  "claimId": "6ea1572e-5114-4d20-995d-d4bb3a1400e8",
  "startedAt": "2026-12-18T16:37:45.1022216+05:00",
  "updatedAt": "2026-12-31T23:31:38.8549544+05:00",
  "completedAt": "2026-12-18T12:16:55Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-19 and THECMO-228 are closed historical tasks; this fixes the Preview seed skip that broke MCP Inspector after the v2 move (THECMO-291)",
  "changeRequest": {
    "provider": "github",
    "id": "808",
    "url": "https://github.com/marzigo/marzigo/pull/808",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/zernio-v2-preview-seed",
    "title": "THECMO-291: Preview seed fills the v2 Zernio operation list",
    "updatedAt": "2026-12-18T12:16:58Z",
    "mergedAt": "2026-12-18T12:16:55Z",
    "closedAt": "2026-12-18T12:16:56Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-291-PREVIEW-SEED: Preview seed fills the v2 Zernio operation list

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: the connector check on pull request Previews no longer fails because of an old list of Zernio operations in the shared database.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
MCP Inspector step 3b14 failed on every Preview after PR 804's e2e run: zernio_find answered ok with 0 operations for 'update product stock'.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The shared Preview zernio_operation table kept 1222 live v1 rows, so the Preview seed skipped and the v2 list never loaded; the e2e seam then added 4 v2 rows, so zernio_find saw a loaded list that matched nothing.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The Preview seed counts only live v2 rows from a sync (not v1, not sync_run e2e), so the next Preview run fills the full v2 list (D1286).
2. The seed's D1 stand-in answers all() with an empty table; since PR 799 saveOperations reads every row first, so the seed threw 'all is not a function' once it stopped skipping.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- node --check and biome clean on the script; the new count query returns 0 for v1 plus e2e rows and 1 after a v2 fill (sqlite check).
- Seed dry run with a fake zero count builds 1295 v2 operations in 21 commands; first CI run showed the all() crash in the Preview job.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T16:37:45.1022216+05:00 — Task claimed.
- 2026-12-18T16:37:45.7163020+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T12:16:55Z — Change request merged.
- 2026-12-31T23:31:38.8549544+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `scripts/zernio-catalog-seed.ts` now fills `zernio_operation` when the table has no live **v2** row from a sync. Old v1 rows and the e2e seam's rows (`sync_run = 'e2e'`) no longer count (D1286).
- The CI comment above "Fill the Zernio operation list once" says the same.
- The seed's D1 stand-in now answers `all()` with an empty table. Since #799, `saveOperations` reads every row first, so once the seed stopped skipping it threw `db.prepare(...).all is not a function` (first CI run of this PR).

## Why
MCP Inspector step 3b14 has failed on every Preview since #804's e2e run (seen on #792, #798 and #805):
`hints true, find false, sms [error vendor_error not_set_up], ...`

- The shared Preview core database kept its 1222 live v1 rows after the v2 move, so the seed skipped and the v2 list never loaded.
- Until then, `zernio_find` answered `not_ready` there, which the check accepts.
- Since #799, the e2e seam `/api/test/apps/seed-catalog` adds 4 v2 rows. After an e2e run added them, `zernio_find` saw a loaded list that matched nothing for "update product stock", so the step failed.

This is shared state, so rerunning a failed job does not help. Once this PR's Preview job runs, the shared table holds the full v2 list, and a rerun of the failed MCP Inspector job on any open PR should pass.

## How to test
- The Preview job log shows `zernio_catalog_seed` with a fill (not `skipped: "already filled"`).
- MCP Inspector on this PR passes step 3b14 with "(operations loaded)".

## Checks run
- `node --check` and Biome on the script: clean.
- The new count query on a sqlite copy: 0 with only v1 and e2e rows, 1 after a v2 fill.
- A dry run of the seed with a fake zero count builds 1295 v2 operations in 21 commands.

## Follow-ups
- On Previews, the old v1 rows stay in the table, marked live. `zernio_find` and `zernio_run` read only `/v2/` rows, so nothing shows them.

<!-- engineering-memory:change-description:end -->
