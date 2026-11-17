<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-579",
  "title": "Fix the guardian heading in booking",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-579-guardian-heading",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-579",
  "claimId": "f9ef5150-56da-4813-a32e-17824ed4d58f",
  "startedAt": "2026-11-17T20:31:17.4287543+05:00",
  "updatedAt": "2026-11-17T15:58:15Z",
  "completedAt": "2026-11-17T15:58:15Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Web heading copy for guardian bookings; open PRs 868/878 touch Library onboarding and API identity lookup only",
  "changeRequest": {
    "provider": "github",
    "id": "884",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/884",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-579-guardian-heading",
    "title": "SDEV-579: Booking speaks to a guardian, not as their child",
    "updatedAt": "2026-11-17T15:58:17Z",
    "mergedAt": "2026-11-17T15:58:15Z",
    "closedAt": "2026-11-17T15:58:15Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-579: Fix the guardian heading in booking

## Summary
<!-- engineering-memory:summary:start -->
A parent booking for their child now sees headings meant for them on the found, not-found and registered steps.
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
- 2026-11-17T20:42:02.4889189+05:00 — Four Astra xhigh reviews: flag correctness and tests clean; added guardian Welcome back and Register your child headings (92eb3baf5); confirmation page wording left for a follow-up.
- 2026-11-17T20:46:51.2980980+05:00 — Shared the guardian lookup between the two guardian tests (007693f13); 44 booking DOM tests, biome, web tsc pass.
- 2026-11-17T15:58:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A parent booking for their child was spoken to as if they were the patient. They now see headings meant for them. A patient booking for themselves sees no change.

## What changed

| Step | Guardian saw | Guardian now sees |
|---|---|---|
| Child has a record | Welcome back, Ava | Welcome back. You're booking for Ava. |
| Child has no record | Register as a new patient | Register your child |
| After registering | You're registering as Ava | You're registering Ava |

- All three use the guardian choice already in the booking draft, so no new state is needed.
- The guardian test expected the old wording, so it had locked the bug in. It now expects the guardian headings, and a new test covers a guardian whose child has a record.

## Review notes

- The wording follows strings already in this flow, such as "About your child" and "Welcome back. Let's find your child."
- Not in scope: the confirmation page says "You're booked, Ava". The guardian choice does not reach that page, so the fix needs extra plumbing. It fits a follow-up.
<!-- engineering-memory:change-description:end -->
