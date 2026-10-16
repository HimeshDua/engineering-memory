<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-397",
  "title": "Frisco Feedback Phone Field Bug",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-397-frisco-date-field",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-397-frisco-date-field",
  "claimId": "487cc1ce-fca8-4031-82bc-74729a32963d",
  "startedAt": "2026-10-16T17:43:09.2806731+05:00",
  "updatedAt": "2026-10-16T18:53:22.6866709+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket SDEV-397 (date field bug); listed items are other tickets or generic branches/PRs, none about this date field",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-397: Frisco Feedback Phone Field Bug

## Summary
<!-- engineering-memory:summary:start -->
Patients can type full phone numbers in intake again, and ZIP, date, whitespace and keyboard problems in the intake fields are fixed. (Ticket retitled Frisco Feedback Phone Field Bug.)
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
toE164 read a half-typed +1 number with 10 digits as a national number, doubling the country code and scrambling the phone input at the 9th digit.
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
- Biome clean; 278 targeted tests pass; typecheck exit 0; no browser check,Second opinion (Codex Sol/medium) found 4 real issues, all fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-16T17:43:09.2806731+05:00 — Task claimed.
- 2026-10-16T18:53:04.7785774+05:00 — Committed ea1c9bb7 (phone fix) and 53a9ae65 (intake hardening + ZIP refill); not pushed
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
