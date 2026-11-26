<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-623-CLEANUP",
  "title": "Inbox code cleanup: remove duplicated and dead code across the inbox module",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "refactor/sdev-623-inbox-cleanup",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-623-cleanup",
  "claimId": "a9e3892a-1258-437d-a04e-f7b3d368f0b8",
  "startedAt": "2026-11-26T16:44:40.0633286+05:00",
  "updatedAt": "2026-11-26T16:49:09.7157044+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Behaviour-preserving cleanup of the SDEV-623 inbox code on its own branch stacked on feat/sdev-623-inbox-views; no new features",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-623-CLEANUP: Inbox code cleanup: remove duplicated and dead code across the inbox module

## Summary
<!-- engineering-memory:summary:start -->
Removes duplicated and dead Inbox code without changing what staff see; Retry now treats a fax timeout as unconfirmed, like the other send screens.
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
- 2026-11-26T16:44:40.0633286+05:00 — Task claimed.
- 2026-11-26T16:48:47.0587234+05:00 — Read-only audit by 6 Sonnet + 3 GPT Sol agents; five passes chosen (uncertain-send rule, web cleanup, dialog parts, test fixtures, backend).
- 2026-11-26T16:48:50.6956179+05:00 — Pass 1 committed 149cd66a5: isUncertainOutcome + UNCONFIRMED_SEND in lib/fax/errors; retry-fax-detail now counts 408 as uncertain.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
