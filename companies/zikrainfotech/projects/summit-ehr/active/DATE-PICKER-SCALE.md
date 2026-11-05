<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "DATE-PICKER-SCALE",
  "title": "Date exception fields and calendar at the normal compact scale",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/date-picker-scale",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/date-picker-scale",
  "claimId": "9b5ea4a6-2456-4d76-aa06-0f6e5d71f6c4",
  "startedAt": "2026-11-04T16:14:16.3992183+05:00",
  "updatedAt": "2026-11-05T23:00:55.9465809+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Different files: only the shared date calendar size and the date exception fields; 441 and 563 do not touch them",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# DATE-PICKER-SCALE: Date exception fields and calendar at the normal compact scale

## Summary
<!-- engineering-memory:summary:start -->
The date exception dialog and the shared calendar now match the normal Summit control size, while touch screens keep their larger calendar cells.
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
- 2026-11-04T16:14:16.3992183+05:00 — Task claimed.
- 2026-11-04T17:21:45.7268030+05:00 — Date exception date and first hours row moved from 40px to 28px with small labels above; shared calendar cells 34px to 28px for a mouse, 34px kept on touch for kiosk and patient pages. User approved after a first attempt that changed the layout was reverted.
- 2026-11-04T17:22:08.5646971+05:00 — Committed 9b874b0f4 on fix/date-picker-scale from dev, not pushed, no PR yet. Same change uncommitted in .worktrees/umb-482-ci for the running stack. Checks: date exception, hours and date picker tests, web typecheck; tests not rerun on the new branch. After screenshot still owed.
- 2026-11-05T23:00:55.9465809+05:00 — Live check 2026-11-05 23:00: 9b874b0f4 still local only; branch is not on GitHub and the change is not in dev; no PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
