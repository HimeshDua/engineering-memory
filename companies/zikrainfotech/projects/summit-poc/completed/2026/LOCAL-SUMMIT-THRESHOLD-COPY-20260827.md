<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-SUMMIT-THRESHOLD-COPY-20260827",
  "title": "Clarify minimum public rating settings copy",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/summit-in-app-review-replies",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\summit-in-app-review-replies",
  "claimId": "f1f058e6-25ac-4569-8d6b-c1b9161d6acf",
  "startedAt": "2026-08-27T23:00:26.5297687+05:00",
  "updatedAt": "2026-12-31T23:29:43.9638223+05:00",
  "completedAt": "2026-08-27T23:02:02.1118287+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "This is a narrow copy correction in the existing review-replies worktree and does not overlap the active team-removal task.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LOCAL-SUMMIT-THRESHOLD-COPY-20260827: Clarify minimum public rating settings copy

## Summary
<!-- engineering-memory:summary:start -->
The review settings card now says plainly that the minimum rating decides both who is invited to Google and what can be shown publicly, and that consent and staff approval are still needed.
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
1. Updated the reputation settings card from Google-only wording to Public review threshold and Minimum public rating. Copy now explains both Google invitation eligibility and public display eligibility, plus the separate consent, written-feedback, and staff-approval requirements. Updated the source-level regression test and normalized JSX whitespace for durable copy assertions.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Focused settings tests: 2 passed, 0 failed. Biome check passed for both touched files. git diff --check passed. No typecheck, build, browser validation, commit, or push performed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-27T23:00:26.5297687+05:00 — Task claimed.
- 2026-08-27T23:00:30.4949041+05:00 — Task rebound: Bind the coordination record from its placeholder to the requested review-replies worktree.
- 2026-08-27T23:02:02.1118287+05:00 — Task closed as completed: Corrected the misleading threshold-card copy without changing product behavior.
- 2026-12-31T23:29:43.9638223+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
