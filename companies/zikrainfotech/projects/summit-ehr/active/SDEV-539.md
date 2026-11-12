<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539",
  "title": "Resolve GitHub issues",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-github-issues",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-github-issues",
  "claimId": "fbc61f94-9182-4bd8-a058-1b78be004fc4",
  "startedAt": "2026-11-12T14:45:51.4220081+05:00",
  "updatedAt": "2026-11-12T14:48:21.3293199+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Styling-only scale fix in the notification popover; PR 629 touches only acknowledge logic there; other matches are keyword hits",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-539: Resolve GitHub issues

## Summary
<!-- engineering-memory:summary:start -->
The notification popover now matches the compact size of other Summit popovers instead of looking oversized.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue: the notification popover's scale is bigger than Summit's other components (14px text, 36px tiles, 448px width).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Notification center and rows were styled at form scale (text-sm, size-9 tiles, px-4 py-3, w-28rem) instead of the Mira compact popover scale (text-xs, 28px controls).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Notification popover, rows, row actions and empty/error/loading states moved to compact scale: 12px text, 28px tiles, 24px row actions, 352px width (commit d9f2f6bbe).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/notifications/notification-center.tsx and notification-row.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check on both files, web tsc --noEmit, notifications.test.tsx (3 pass), ui-policy.test.ts (13 pass); not checked in a browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T14:45:51.4220081+05:00 — Task claimed.
- 2026-11-12T14:48:21.3293199+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-before.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
