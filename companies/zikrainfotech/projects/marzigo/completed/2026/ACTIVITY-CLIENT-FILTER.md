<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ACTIVITY-CLIENT-FILTER",
  "title": "Activity: filter by AI app",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "api/activity-client-filter",
  "worktree": "/home/hems/projects/marzigo/.worktrees/activity-client-filter",
  "claimId": "d46e5d78-218c-4eaf-a45f-b8a1899357ec",
  "startedAt": "2026-12-10T15:53:38.5263259+05:00",
  "updatedAt": "2026-12-11T01:31:54.2691805+05:00",
  "completedAt": "2026-12-11T01:31:54.2691805+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 is site edits; this adds an Activity client filter in usage/service.ts, activity routes and web billing lib. No shared code.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# ACTIVITY-CLIENT-FILTER: Activity: filter by AI app

## Summary
<!-- engineering-memory:summary:start -->
Owners can filter Activity, its totals and the CSV by the AI app that asked for the work.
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
- core filters.test 8 pass; app billing/pages.test 41 pass; web billing.test 17 pass; tsc core/app/web clean; biome clean
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T15:53:38.5263259+05:00 — Task claimed.
- 2026-12-10T15:57:35.6569843+05:00 — Added client filter (name or none) to Activity list, summary, export and web ActivityFilters; D1036; local commit b36efae6c on api/activity-client-filter, not pushed
- 2026-12-11T01:31:01.5560511+05:00 — Merged into ui/activity-polish and shipped in PR 692 (merge 0b9d29dcc); review renamed the null-app value to __none__ (D1051) and the decision became D1054
- 2026-12-11T01:31:54.2691805+05:00 — Task closed as completed: Shipped inside PR 692 with the Activity polish work
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
