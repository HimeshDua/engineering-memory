<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-212-BUSINESS-NAME",
  "title": "Sign-up business step starts with an empty name",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-212-business-name",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-212-business-name",
  "claimId": "6e78e55d-ec95-4f25-b842-0a93e5fe093b",
  "startedAt": "2026-12-09T21:26:05.1078425+05:00",
  "updatedAt": "2026-12-09T21:26:58.0210541+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only the sign-up name field's starting value changes; no other task edits business-form.tsx",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-212-BUSINESS-NAME: Sign-up business step starts with an empty name

## Summary
<!-- engineering-memory:summary:start -->
New owners must type their business name; a stray click can no longer save the guessed name and skip the step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
BusinessForm prefilled the sign-up name guess (My business), so Save was enabled; staging shows the save 6.7 s after account creation for himesh@marzigo.com.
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
- Biome clean on 3 files. No typecheck or e2e run yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T21:26:05.1078425+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
