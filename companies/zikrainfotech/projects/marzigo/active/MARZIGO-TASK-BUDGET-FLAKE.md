<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-TASK-BUDGET-FLAKE",
  "title": "Make the expired task budget test deterministic",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/task-budget-expiry-flake",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/task-budget-flake",
  "claimId": "0bc274f7-33ac-4e3c-acfb-246cc4445639",
  "startedAt": "2026-12-04T02:03:27.7801623+05:00",
  "updatedAt": "2026-12-04T02:13:25.1352781+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 600, 606, 608 and THECMO-187-RUN-POLICY do not touch task-budget.test.ts or the budget draw code",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-TASK-BUDGET-FLAKE: Make the expired task budget test deterministic

## Summary
<!-- engineering-memory:summary:start -->
A core test that failed CI at random now passes every time; no product behavior changed.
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
- 2026-12-04T02:03:27.7801623+05:00 — Task claimed.
- 2026-12-04T02:13:25.1352781+05:00 — Root cause: the test set task_budget.expires_at to Date.now() - 1 after callTool had read its clock, so the reserve guard (expires_at > now) could still see the budget open.,Fix: set expires_at a minute in the past in packages/core/test/approvals/task-budget.test.ts.,Checks: the test file passes (33 of 33); with a 5 ms delay probe the old value fails with status ok and the new value passes; Biome clean.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
