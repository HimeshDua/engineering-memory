<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-924-FOLLOWUP",
  "title": "Get started and the sidebar card read again together",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-924-get-started-refresh",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-924b",
  "claimId": "b211b188-d4c6-4a75-b2be-a1cfe6e96fe9",
  "startedAt": "2026-11-19T16:20:17.3130867+05:00",
  "updatedAt": "2026-11-19T16:23:47.0372282+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 953 for Astra review findings; SDEV-539-924 is closed on merge.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-539-924-FOLLOWUP: Get started and the sidebar card read again together

## Summary
<!-- engineering-memory:summary:start -->
Get started and the sidebar setup card now update together when you return to the tab, and the card no longer blanks while a failed read retries.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Astra xhigh review of merged PR 953 found the page and card disagree after focus, and a retrying read blanks the card.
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
1. 1. GetStartedPage uses useFreshSetupData; useSetupData returns the last whole answer for any reload, not only a mixed one.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Two new tests failed first, then 42 targeted tests pass with --isolate; biome clean; tsc 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-19T16:20:17.3130867+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
