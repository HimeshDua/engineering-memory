<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-390-TEAM-INACTIVE-FILTER",
  "title": "SDEV-390 team page inactive members filter",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-390-team-inactive-filter",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-390-team-inactive-filter",
  "claimId": "21e68a68-b667-4184-ad6f-b8fec2ca79b1",
  "startedAt": "2026-10-16T18:21:10.0258910+05:00",
  "updatedAt": "2026-10-16T21:15:07.8268735+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical, merged tasks touch the team page; this adds an inactive-members filter",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-390-TEAM-INACTIVE-FILTER: SDEV-390 team page inactive members filter

## Summary
<!-- engineering-memory:summary:start -->
Team page gets an icon toggle beside Invite member that switches between active and inactive members.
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
- 2026-10-16T18:21:10.0258910+05:00 — Task claimed.
- 2026-10-16T18:25:09.3905360+05:00 — Filter toggle committed on feat/sdev-390-team-inactive-filter; typecheck, root lint and 13 targeted tests pass. Remove action and footprint checks are the next PR.
- 2026-10-16T18:34:58.1019390+05:00 — Self-review fixes: toggle matches Invite height, shows only when an inactive member exists, inactive rows drop the repeated chip and the caption names the list. Tests, typecheck and lint pass. Browser check pending; user asked not to run containers for now.
- 2026-10-16T20:02:07.6685961+05:00 — Audit fixes: self and last-admin rows hide Deactivate and block losing the admin role with a reason; platform-admin rows have no edit; toggle shows a count, a blue on-state and keeps ?view=inactive; filter resets after the last reactivation and after an invite; toasts say reactivated and offer View inactive; dialog names the person. Team tests, typecheck, lint pass; headless Chromium run as Clinic Admin confirmed the flow.
- 2026-10-16T21:10:53.7395506+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\sdev-390-team-inactive-filter-after.png
- 2026-10-16T21:10:57.4089817+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\sdev-390-team-inactive-filter-after-2.png
- 2026-10-16T21:15:00.7043056+05:00 — Deactivate and role-change confirm now opens inside the member dialog instead of a second dialog on top; only the pressed button shows a busy label (28054541e). Visits-ahead count verified working (API returns 1 for Hashir); the generic note only shows before it loads.
- 2026-10-16T21:15:07.8268735+05:00 — Needs review: subagent review of the branch running; branch not pushed yet, no PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
