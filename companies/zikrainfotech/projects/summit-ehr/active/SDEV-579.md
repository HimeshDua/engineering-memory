<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-579",
  "title": "Fix the guardian heading in booking",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-579-guardian-heading",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-579",
  "claimId": "f9ef5150-56da-4813-a32e-17824ed4d58f",
  "startedAt": "2026-11-17T20:31:17.4287543+05:00",
  "updatedAt": "2026-11-17T15:37:10Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Web heading copy for guardian bookings; open PRs 868/878 touch Library onboarding and API identity lookup only",
  "changeRequest": {
    "provider": "github",
    "id": "884",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/884",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-579-guardian-heading",
    "title": "SDEV-579: A guardian registering their child reads \"You're registering Ava\"",
    "updatedAt": "2026-11-17T15:37:10Z",
    "mergedAt": null,
    "closedAt": null
  }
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
A parent booking for their new child saw "You're registering as Ava", as if the parent were the patient. They now see "You're registering Ava". A patient booking for themselves still sees "You're registering as Ava".

## What changed

- The heading after a new patient registers checks whether the lookup was made as a parent or guardian.
- The guardian booking test expected the old wording, so it had locked the bug in. It now expects the guardian heading.

## Review notes

- The guardian choice was already in the booking draft, so no new state is needed.
- Not in scope: a guardian whose child is a returning patient sees "Welcome back, Ava", which greets the child. That can be a follow-up if wanted.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797521830&installation_model_id=432349&pr_number=884&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F884&signature=c9aadb293c012466f5cc564d2bfa2f197aad8e2cfc723ab7ad8d8db045594fa6"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/884?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
