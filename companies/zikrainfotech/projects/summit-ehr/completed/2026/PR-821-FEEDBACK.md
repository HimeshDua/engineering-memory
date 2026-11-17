<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PR-821-FEEDBACK",
  "title": "Review fixes on PR 821 (video lobby mic release)",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr-821-feedback",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr-821-feedback",
  "claimId": "101c584f-fb02-4891-b0d2-b26d48bdf95f",
  "startedAt": "2026-11-17T16:43:10.0197853+05:00",
  "updatedAt": "2026-11-17T16:53:26.9132422+05:00",
  "completedAt": "2026-11-17T16:53:26.9132422+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Review-feedback-only update for PR 821 (SDEV-539-797, completed); pushes to its existing branch.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PR-821-FEEDBACK: Review fixes on PR 821 (video lobby mic release)

## Summary
<!-- engineering-memory:summary:start -->
A patient whose microphone is refused when turned back on now sees why, and a device chosen while off stays released.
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
- 2026-11-17T16:43:10.0197853+05:00 — Task claimed.
- 2026-11-17T16:46:55.6495591+05:00 — Fix 1: toggle catches a refused reopen of a released mic or camera and sets problem; stopOnMute set only when muting
- 2026-11-17T16:47:04.3043984+05:00 — Fix 2: choose on a released track only calls setDeviceId, so the device stays released until turned on
- 2026-11-17T16:47:13.0225061+05:00 — Checks: video-visit tests 42 pass (2 new fail without the fix); biome lint/format clean; tsc apps/web clean
- 2026-11-17T16:47:21.5049909+05:00 — Pushed 8bb4491d7; replied to and resolved both threads; watching CI
- 2026-11-17T16:53:24.2731753+05:00 — CI green on 8bb4491d7 (check, validate)
- 2026-11-17T16:53:26.9132422+05:00 — Task closed as completed: Review fixes pushed and CI green; PR 821 merge is tracked by SDEV-539-797
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
