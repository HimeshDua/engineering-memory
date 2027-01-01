<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-367",
  "title": "Make low balance emails say what will stop, and when",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-367-low-balance-emails",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-367",
  "claimId": "aeb6f91b-7ee2-4408-b287-75b61755b741",
  "startedAt": "2026-12-30T20:14:56.4114114+05:00",
  "updatedAt": "2027-01-01T21:34:42.8068505+05:00",
  "completedAt": "2026-12-30T21:13:52.8565948+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Built together with THECMO-360, in one PR from branch feat/thecmo-360-367-credits-emails: both share the email sent when credits run out. The engine allows one record per branch, so this record's own branch and worktree names are only placeholders. Code waits for PR 927 (THECMO-361).",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-367: Make low balance emails say what will stop, and when

## Summary
<!-- engineering-memory:summary:start -->
Low balance emails now say how many days the credits last and what stops then, with a second warning below 2 dollars. Asked by Sami.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The low balance email gives one line with the amount left. An owner does not learn which accounts, scheduled posts and paid timed jobs will stop, or when.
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
- 2026-12-30T20:14:56.4114114+05:00 — Task claimed.
- 2026-12-30T20:17:27.4551604+05:00 — Goal: unplanned. Planning. Built together with THECMO-360, on its branch and in one PR. Code waits for PR 927 (THECMO-361) to merge.
- 2026-12-30T20:19:36.0212413+05:00 — Plan and email words approved. One PR, no migration. Still waiting for PR 927 to merge before any code.
- 2026-12-30T20:34:06.9627264+05:00 — Built with THECMO-360 on branch feat/thecmo-360-367-credits-emails: the low balance email says days left and what stops, with a second warning below 2 dollars that never starts a top-up (D1460). Tests written, none run.
- 2026-12-30T21:12:40.5184526+05:00 — Shipped in PR 932 together with THECMO-360; all checks green on dab62b837.
- 2026-12-30T21:13:52.8565948+05:00 — Task closed as completed: Shipped with THECMO-360 in PR 932, merged 2026-12-30
- 2027-01-01T21:34:42.8068505+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
