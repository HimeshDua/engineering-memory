<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-CONNECT",
  "title": "Zernio v2: connect, accounts and files",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-c-connect",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-connect-16db70",
  "claimId": "434d6c0e-6dc9-43c9-a019-1bdd4f9d8016",
  "startedAt": "2026-12-17T17:25:24.8376542+05:00",
  "updatedAt": "2026-12-17T18:53:51.6068818+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 1 group of THECMO-215 plan rev 4 (connect, accounts, files); earlier THECMO-215 records cover client, posts, inbox, webhooks",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-215-CONNECT: Zernio v2: connect, accounts and files

## Summary
<!-- engineering-memory:summary:start -->
Zernio connect, accounts, account health, disconnect, chat-network connects and Files moved from API v1 to v2; owners see no change.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T17:25:24.8376542+05:00 — Task claimed.
- 2026-12-17T17:25:25.6259959+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-17T17:25:45.9486828+05:00 — Task rebound: Desktop session worktree; claimed with a planned path never created
- 2026-12-17T18:23:54.6737392+05:00 — 2026-12-17 checks: adapters 1751 tests pass; apps/app social, connections and tools suites pass; jobs zernio files pass; turbo typecheck 20 of 20; biome clean; pnpm contracts no drift; no /v1/ paths left in the four adapter files
- 2026-12-17T18:35:18.2021075+05:00 — Reviewer pass: 3 defects fixed (hostedSelection on hosted connects, running disconnect not marked removed, unknown disconnect outcome is status_unknown). Decisions D1210 to D1215. Head 7c482366d, not pushed.
- 2026-12-17T18:53:51.6068818+05:00 — Merged origin/main (D1205 parking, THECMO-288); disconnect unparks first on v2; head d91516ed8, not pushed
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Profiles tie to a business by externalId. Every connect is POST /v2/connections with a strict body per platform; GA/GSC and Discord picks complete the connection. Disconnect keeps a 10 minute key and follows the job. Files creates carry an Idempotency-Key from the approval. Fakes and tests moved to v2. Commit fafcf59a7, not pushed.
<!-- engineering-memory:change-description:end -->
