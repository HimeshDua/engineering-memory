<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-SUMMIT-PRIVATE-REPLIES-GREEN2-20260827",
  "title": "Make Summit private review reply verification green",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/summit-in-app-review-replies",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\summit-in-app-review-replies",
  "claimId": "76e31aef-d0b0-47a0-8407-3836305da5df",
  "startedAt": "2026-08-27T20:43:45.3731278+05:00",
  "updatedAt": "2026-12-31T23:29:39.6288241+05:00",
  "completedAt": "2026-08-27T20:53:50.0303610+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up for completed private-replies implementation; provider change 11 is a separate dependent Google integration.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LOCAL-SUMMIT-PRIVATE-REPLIES-GREEN2-20260827: Make Summit private review reply verification green

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: type errors and failing tests in the private review reply work were fixed.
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
1. Fixed typed portal activity narrowing, notification schema and inbox mappings, internal reply eligibility narrowing, discriminated detail props, reputation bounded-read expectation, and a full-suite-only Convex module-mock collision by replacing it with a scoped fetch spy.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Final snapshot: bun run lint passed (3055 files); bun run test passed (7444 pass, 13 skip, 37 todo, 0 fail across 766 files); bun run typecheck passed; git diff --check passed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-27T20:43:45.3731278+05:00 — Task claimed.
- 2026-08-27T20:43:47.9330514+05:00 — Task rebound: Bind the follow-up verification task to the user-requested existing feature worktree.
- 2026-08-27T20:53:50.0303610+05:00 — Task closed as completed: Implementation fixes applied and lint, full tests, typecheck, and diff checks all pass.
- 2026-12-31T23:29:39.6288241+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
