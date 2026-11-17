<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-579",
  "title": "Fix the guardian heading in booking",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-579-guardian-heading",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-579",
  "claimId": "f9ef5150-56da-4813-a32e-17824ed4d58f",
  "startedAt": "2026-11-17T20:31:17.4287543+05:00",
  "updatedAt": "2026-11-17T20:33:04.1763989+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Web heading copy for guardian bookings; open PRs 868/878 touch Library onboarding and API identity lookup only",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-579: Fix the guardian heading in booking

## Summary
<!-- engineering-memory:summary:start -->
A parent registering a child now sees You're registering Ava, not You're registering as Ava.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The registered step heading ignored draft.guardian, which the lookup form already sets.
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
- 2026-11-17T20:31:17.4287543+05:00 — Task claimed.
- 2026-11-17T20:32:45.5496397+05:00 — Fix committed on fix/sdev-579-guardian-heading; guardian DOM test now asserts the guardian heading.
- 2026-11-17T20:32:48.7222348+05:00 — Checks: public-booking DOM test, biome lint on 2 files, web tsc --noEmit all pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
