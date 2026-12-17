<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ADS-REPORTS",
  "title": "Zernio v2: ads reports, lead forms, conversions, commerce",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-f-ads-reports",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-ads-reports-4a7d27",
  "claimId": "7ba6426b-a82e-4621-b158-ce65998555fe",
  "startedAt": "2026-12-18T00:18:03.7327586+05:00",
  "updatedAt": "2026-12-18T01:04:22.3496791+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 2 group 6 of THECMO-215: ads-insight, lead-forms, conversions, commerce files only. Ad create and boost sessions own ads.ts and ads-manage.ts.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-215-ADS-REPORTS: Zernio v2: ads reports, lead forms, conversions, commerce

## Summary
<!-- engineering-memory:summary:start -->
Zernio ads reports, lead forms, conversion destinations and the store tools now use API v2, so they keep working after v1 ends on 2027-03-07; users see no change.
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
- D1255 store job still running reads as status_unknown, not deferred
- D1256 pre-move undo plans refused
- D1257 conversion destination connectable, id read from tracking destinations
- D1258 blog ownership read first
- D1259 validateCreate stays on v1, moves in THECMO-215 (5)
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
- ads.test.ts passes 246 of 246
- Adapters zernio tests, app store, ads, ads-insight, conversion, watch and zernio-run tests, core store-orders and site tests pass; pnpm contracts shows no drift
- apps/app typecheck not run: worker-configuration.d.ts is missing in this worktree
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T00:18:03.7327586+05:00 — Task claimed.
- 2026-12-18T00:18:04.5930932+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T00:18:08.1352236+05:00 — Task rebound: Desktop session worktree; claimed with a never-created planned path first
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
