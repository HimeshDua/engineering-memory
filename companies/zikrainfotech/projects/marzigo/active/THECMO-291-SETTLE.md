<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-SETTLE",
  "title": "THECMO-291 (C): remove the Zernio v1 settle fallback",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "claude/zernio-v2-settle-cleanup-478833",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-settle-cleanup-478833",
  "claimId": "ee4d4121-3e0e-4403-8fdb-5d4baea7e9bd",
  "startedAt": "2026-12-18T15:20:38.0423215+05:00",
  "updatedAt": "2026-12-18T15:26:09.9936410+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier THECMO-215 tasks moved features to v2; this removes only the v1 settle fallback, a separate unit (wave 3 PR C)",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-291-SETTLE: THECMO-291 (C): remove the Zernio v1 settle fallback

## Summary
<!-- engineering-memory:summary:start -->
Post settling no longer calls Zernio v1; old unknown rows without an external id stay unknown. Merge on or after 2026-12-23 after a production count of 0.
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
- 2026-12-18T15:20:38.0423215+05:00 — Task claimed.
- 2026-12-18T15:20:38.6886841+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T15:20:47.4219732+05:00 — Task rebound: Session worktree exists; planned path was never created
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
