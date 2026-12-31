<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-REP-LIFECYCLE-CONVEX-SYNC-20260904",
  "title": "Sync reputation lifecycle function to development Convex",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "codex/memory-reputation-lifecycle-convex-sync",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\memory-reputation-lifecycle-convex-sync",
  "claimId": "c8e21648-0c4e-4f63-876d-16f86ac75271",
  "startedAt": "2026-09-04T23:11:00.4027189+05:00",
  "updatedAt": "2026-12-31T23:30:29.9137448+05:00",
  "completedAt": "2026-09-04T23:11:17.1119161+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Development deployment sync for the already-delivered lifecycle branch; no code changes.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-REP-LIFECYCLE-CONVEX-SYNC-20260904: Sync reputation lifecycle function to development Convex

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: the reputation functions of the feature branch were published once to the development backend.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Next.js client loaded listRequestLifecycle from the feature branch while the connected development Convex deployment still exposed an older function set.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Published the feature branch Convex functions once to the configured development deployment with typecheck and codegen disabled.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Convex function-spec now contains feedback/reputationFeed.js:listRequestLifecycle and the Git worktree remains clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-04T23:11:00.4027189+05:00 — Task claimed.
- 2026-09-04T23:11:17.1119161+05:00 — Task closed as completed: Development deployment function mismatch resolved without code changes.
- 2026-12-31T23:30:29.9137448+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
