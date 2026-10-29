<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403-DOCS",
  "title": "Fix stale referral access rules in roles doc",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "docs/sdev-403-referral-access",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-403-referral-docs",
  "claimId": "9b15a5e3-0a16-42e5-9452-6fd167a2bb20",
  "startedAt": "2026-10-29T15:01:46.6985854+05:00",
  "updatedAt": "2026-10-29T23:04:04.7492634+05:00",
  "completedAt": "2026-10-29T23:04:04.7492634+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Docs-only fix to the Referrals and Fax sections of docs/roles-and-administration.md; none of PRs 496/497/500/509 edit that file",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-403-DOCS: Fix stale referral access rules in roles doc

## Summary
<!-- engineering-memory:summary:start -->
The roles doc now states that referral stages change only through the API, matching what dev enforces.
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
- 2026-10-29T15:01:46.6985854+05:00 — Task claimed.
- 2026-10-29T15:03:25.0775084+05:00 — Problem: docs/roles-and-administration.md Referrals and Fax sections described pre-SDEV-403 direct writes of referral status and tracking Task.
- 2026-10-29T15:03:31.5355194+05:00 — Fix: commit d21cce3e6 on docs/sdev-403-referral-access; rules taken from SERVICE_REQUEST_WRITE_CONSTRAINTS (core/clinical/labs.ts:405), referralTasks read-only (core/role-policies.ts:488), referral record actions in apps/api/src/fax.
- 2026-10-29T15:03:40.9251937+05:00 — Checks: git diff --check only; docs-only change, no tests read this file. Not pushed, no PR.
- 2026-10-29T23:04:04.7492634+05:00 — Task closed as completed: Closed at user request; fix is local commit d21cce3e6 on docs/sdev-403-referral-access, not pushed, no PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
