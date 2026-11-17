<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-577",
  "title": "Show friendly time zones and 12-hour times on Settings Hours",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-577-hours-row",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-577-hours-row",
  "claimId": "65478fe4-df37-4525-a2a2-3e50793e689e",
  "startedAt": "2026-11-17T20:56:49.1426337+05:00",
  "updatedAt": "2026-11-17T20:58:43.5908060+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only the Settings Hours summary row; open PRs 730/828/875 and merged SDEV-578 do not change it",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-577: Show friendly time zones and 12-hour times on Settings Hours

## Summary
<!-- engineering-memory:summary:start -->
Settings > Hours shows clinic hours as 9 AM–5 PM and the time zone as Central Time, not 17:00 and America/Chicago.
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
- 2026-11-17T20:56:49.1426337+05:00 — Task claimed.
- 2026-11-17T20:58:36.1127489+05:00 — Verified SDEV-578 PRs 870/871 fixed booking and Clinic info; only the Settings > Hours summary row still used 24-hour times and the raw zone id.
- 2026-11-17T20:58:39.3674481+05:00 — Fix 1: settings-workspace.tsx Hours row uses clockTime and zoneName; fixture test asserts 9 AM–5 PM · Eastern Time. Checks: fixture test 18 pass, biome check, tsc apps/web clean.
- 2026-11-17T20:58:43.5908060+05:00 — Deferred: time zone picker options still list IANA ids; shared with patient booking, needs its own design call.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
