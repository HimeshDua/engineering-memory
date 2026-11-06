<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "DATE-PICKER-SCALE",
  "title": "Date exception fields and calendar at the normal compact scale",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/date-picker-scale",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/date-picker-scale",
  "claimId": "9b5ea4a6-2456-4d76-aa06-0f6e5d71f6c4",
  "startedAt": "2026-11-04T16:14:16.3992183+05:00",
  "updatedAt": "2026-11-06T22:17:28.8124691+05:00",
  "completedAt": "2026-11-06T22:17:28.8124691+05:00",
  "fixCount": 1,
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
A date exception's date and first hours row stood at 40px while the rows below them and the buttons beside them were 28px. The shared calendar's day cells were 34px for a mouse.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The date and time fields had no compact mode, so they took the 40px form height, and the calendar used one cell size for every pointer.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Calendar cells drop to 28px for a mouse and stay 34px on touch, so the kiosk and patient pages stay easy to tap.
- A first attempt changed the dialog layout and was reverted. The user approved keeping the layout, with smaller controls and small labels above.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Date exception date and first hours row are 28px with small labels above. Shared calendar cells are 28px for a mouse and 34px on touch.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Date exception dialog and every shared date calendar. Files: scheduling/fields.tsx, scheduling/settings/settings-forms.tsx, universal/date-time/date-calendar.tsx.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Date exception, hours and date picker tests and web typecheck were run before the commit. Tests were not rerun on this branch. It was never pushed, so it has no CI.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-04T16:14:16.3992183+05:00 — Task claimed.
- 2026-11-04T17:21:45.7268030+05:00 — Date exception date and first hours row moved from 40px to 28px with small labels above; shared calendar cells 34px to 28px for a mouse, 34px kept on touch for kiosk and patient pages. User approved after a first attempt that changed the layout was reverted.
- 2026-11-04T17:22:08.5646971+05:00 — Committed 9b874b0f4 on fix/date-picker-scale from dev, not pushed, no PR yet. Same change uncommitted in .worktrees/umb-482-ci for the running stack. Checks: date exception, hours and date picker tests, web typecheck; tests not rerun on the new branch. After screenshot still owed.
- 2026-11-05T23:00:55.9465809+05:00 — Live check 2026-11-05 23:00: 9b874b0f4 still local only; branch is not on GitHub and the change is not in dev; no PR.
- 2026-11-06T19:07:18.0947170+05:00 — Live check: 9b874b0f4 is still local with no PR. The branch is 320 commits behind dev, and a trial merge with dev is clean. After screenshot still owed.
- 2026-11-06T21:20:33.8327649+05:00 — Live check 6 Nov 21:20: 9b874b0f4 is still local with no PR, and the branch is now 469 commits behind dev after the admin merges.
- 2026-11-06T22:17:16.7380984+05:00 — Verified 2026-11-06: the change reached dev through PR 612 (SETTINGS-BY-ROLE copied it). date-calendar.tsx matches 9b874b0f4 exactly; all compact field changes in fields.tsx and settings-forms.tsx are in dev. No separate PR is needed.
- 2026-11-06T22:17:28.8124691+05:00 — Task closed as completed: Delivered to dev through merged PR 612; verified against commit 9b874b0f4, so no separate PR is needed
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
