<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-580-STEPBAR",
  "title": "Progress bars show the current step as a tint, not solid",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/stepbar-current-tint",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/stepbar-current-tint",
  "claimId": "60825928-b165-4557-bc20-1a0120a637af",
  "startedAt": "2026-11-17T19:22:37.4837072+05:00",
  "updatedAt": "2026-11-17T19:33:04.7353650+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up from SDEV-580 review: only the shared StepBar's current-step fill; no undo or toast code",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-580-STEPBAR: Progress bars show the current step as a tint, not solid

## Summary
<!-- engineering-memory:summary:start -->
In the Inbox task and referral progress bars, the current step now shows as a light tint, so only steps already passed look complete.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The current step's segment was solid blue, so a task waiting for Done looked done; the user saw it right after pressing Undo.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Tint mixed into --color-border, not transparent, so the opening sweep gradient never paints the segment twice (Sol review finding).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/universal/intake/session-status.tsx (labelled StepBar only)
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New session-status tests (3) and 310 caller tests pass; biome lint, ui-policy, web tsc clean; import-order error pre-exists on dev.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T19:22:37.4837072+05:00 — Task claimed.
- 2026-11-17T19:32:23.9468625+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-STEPBAR-before.png
- 2026-11-17T19:32:27.1639432+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-STEPBAR-after.png
- 2026-11-17T19:32:30.8558464+05:00 — After-dark screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-STEPBAR-after-dark.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
