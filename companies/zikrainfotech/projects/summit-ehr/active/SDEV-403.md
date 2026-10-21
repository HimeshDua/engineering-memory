<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403",
  "title": "Fax and Referral Claude Suggestion as Inbox",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "dev",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "a6d134e0-79c6-44a9-9872-1f58be980afd",
  "startedAt": "2026-10-21T01:05:46.3123962+05:00",
  "updatedAt": "2026-10-21T14:50:46.9048461+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-403 builds fax and referral work into the staff Inbox on top of SDEV-385 (Maryam B1a-B5, Himesh FE1-FE3) and Shahzeb's Inbox stack #375-#392; it harvests FE4 #379 into the Inbox and replaces none of them. SDEV-411 and SDEV-399 are unrelated.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-403: Fax and Referral Claude Suggestion as Inbox

## Summary
<!-- engineering-memory:summary:start -->
Staff file faxes, send faxes and track referrals as jobs in the one staff Inbox instead of separate Fax and Referrals pages.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Fax and referral work (SDEV-385) was built as separate pages while a staff Inbox (#392) now exists; the prototype puts both into the Inbox.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- 21 build decisions agreed in grilling 2026-10-21; full list in .tmp/learning/sdev-403/decisions.md (gitignored).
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
- 2026-10-21T01:05:46.3123962+05:00 — Task claimed.
- 2026-10-21T01:09:38.1761367+05:00 — Plan written: .tmp/learning/sdev-403/plan.md (umbrella, then P1-P7); poteto check-plan shows 8 deliberate deviations (no grok lanes, base dev not main).
- 2026-10-21T01:16:14.9016710+05:00 — Task rebound: User authorized full implementation and waived routine approval pauses in this conversation; move the existing planning task to its approved umbrella worktree.
- 2026-10-21T01:18:17.4664206+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before.png (Shahzeb Inbox at 79d52dee8, empty, clinic admin)
- 2026-10-21T01:54:02.0261350+05:00 — Implemented Inbox jobs and referral record views, chart stage consistency, named handoff, and atomic claim guards. Targeted web and API checks pass. Real local verification exposed missing simulator service permissions; dedicated local identity is being added without changing production management policy.
- 2026-10-21T14:50:46.9048461+05:00 — Umbrella P1-P7 implemented. Independent Opus findings resolved with real Medplum permission and lifecycle verification. Final aggregate passed 350 targeted tests; browser report filing and sign-off reached Closed. Final sweep is fixing seeded retry payload and exact filed-report PDF selection before commit.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
