<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-SUMMIT-REP-DASHBOARD-REPAIR-20260827",
  "title": "Repair Convex sync conflicts and reputation dashboard",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/summit-in-app-review-replies",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\summit-in-app-review-replies",
  "claimId": "ffd2fd7e-9536-4ddd-a922-4fa4abfeeee0",
  "startedAt": "2026-08-27T23:05:59.0935161+05:00",
  "updatedAt": "2026-12-31T23:29:41.7243787+05:00",
  "completedAt": "2026-08-27T23:13:37.7189594+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "The threshold-card task has completed. This task addresses a distinct deployed Convex reply-detail contract mismatch and will preserve all existing worktree changes.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LOCAL-SUMMIT-REP-DASHBOARD-REPAIR-20260827: Repair Convex sync conflicts and reputation dashboard

## Summary
<!-- engineering-memory:summary:start -->
The reputation dashboard on the development setup works again after a sync, and a reply with missing details shows a refreshing message instead of crashing the page.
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
1. 1. Verified the intended dev deployment beloved-reindeer-818 and logged-in team, then ran bunx convex dev one-time sync with and without code generation. The sync added four reply-related indexes and deployed the current function surface.
2. 2. Added a fail-closed reply-contract boundary in summit-review-reply.tsx. Stale details render a contained refreshing message, submission stays disabled, and the component replaces incomplete local state when a valid reactive response arrives.
3. 3. Did not delete development seed documents: schema sync succeeded, DEV_SEED_ENABLED was true, and the pre-sync deployed contract itself omitted eligibility for all review details, independently explaining the crash.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- TDD regression reproduced the exact undefined eligibility crash, then passed after the fix. Focused reputation and reply suite: 52 passed, 0 failed across 10 files. Full lint: 3,067 files clean. Deployed function-spec now includes eligibility, clinicReply, eligibleDeliveryModes, and publishReply. No conflict markers, no unmerged paths, git diff --check clean. Port 3002 remained listening; repeated reputation requests returned 200 and no new dashboard error was logged after HMR.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-27T23:05:59.0935161+05:00 — Task claimed.
- 2026-08-27T23:06:10.0455655+05:00 — Task rebound: The overlapping threshold-card task completed, so bind this repair record to the requested review-replies worktree.
- 2026-08-27T23:13:37.7189594+05:00 — Task closed as completed: Repaired dev deployment drift and hardened the reply boundary so stale contract data cannot crash the reputation dashboard.
- 2026-12-31T23:29:41.7243787+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
