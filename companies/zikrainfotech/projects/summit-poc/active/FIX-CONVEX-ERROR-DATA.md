<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "FIX-CONVEX-ERROR-DATA",
  "title": "Show ConvexError data messages in production toasts",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/convex-error-data-messages",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/convex-error-data-messages",
  "claimId": "b988081e-d756-4ead-a373-dd692aa97871",
  "startedAt": "2026-10-09T14:31:48.2140535+05:00",
  "updatedAt": "2026-10-09T14:34:13.7921594+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only src/lib/errors.ts; PR 62 edits clinical record dialogs, not the shared error helper",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# FIX-CONVEX-ERROR-DATA: Show ConvexError data messages in production toasts

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Production intake packet delete showed only a generic toast; the real FK_REFERENCED reason was hidden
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
- 2026-10-09T14:31:48.2140535+05:00 — Task claimed.
- 2026-10-09T14:34:13.7921594+05:00 — Root cause: Convex prod redacts ConvexError message to Server Error; extractErrorMessage read only message, never error.data,Fix: extractErrorMessage reads error.data (string or .message) first; test in src/lib/errors.test.ts,Checks: bun test errors.test.ts, biome, tsc pass; pushed fix/convex-error-data-messages, no PR yet
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
