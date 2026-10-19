<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "ACTIVITY-NOTIFICATION-RECIPIENT",
  "title": "Show the recipient on intake Activity notification entries",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/activity-notification-recipient",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/activity-notification-recipient",
  "claimId": "6eb637ca-dd00-4155-8740-cf4b32d3dfa5",
  "startedAt": "2026-10-19T17:37:07.5949902+05:00",
  "updatedAt": "2026-10-19T17:46:18.6260765+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Stage review: patient and clinic completion emails look duplicated; UI-only label change",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# ACTIVITY-NOTIFICATION-RECIPIENT: Show the recipient on intake Activity notification entries

## Summary
<!-- engineering-memory:summary:start -->
Intake Activity now shows who each notification went to, so patient and clinic completion emails no longer look like a duplicate send.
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
- 2026-10-19T17:37:07.5949902+05:00 — Task claimed.
- 2026-10-19T17:45:36.0547667+05:00 — Root cause: completion sends patient + clinic emails (convex/model/notifications/intake/completion.ts), both type completion; Activity showed no recipient. Not a double send.,Added describeNotificationDetail helper (src/lib/intake/notification-activity.ts) used by intake page Activity tab. Commit bf5dc937.,Checks: helper tests pass; biome; typecheck pass. Browser check not done (no local dev server run; not on staging yet).
- 2026-10-19T17:46:18.6260765+05:00 — Codex Sol review bf5dc937: no findings; roles with intake.read already see patient email/phone via patients.get.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
