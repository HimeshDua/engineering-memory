<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-207-LAUNCH",
  "title": "Launch safety: no waived Critical, domain move cutover, failed first build",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/launch-safety",
  "worktree": "/home/hems/projects/marzigo/.worktrees/launch-safety",
  "claimId": "ccd23c55-ec4e-47fe-ba5b-7646783ceaaf",
  "startedAt": "2026-12-08T23:16:59.4052531+05:00",
  "updatedAt": "2026-12-08T23:17:32.9404578+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged THECMO-207 (PR 649); fixes the older-code launch gaps T2-2, T2-3 and T2-8 from the flow test, separate from THECMO-207-SITE which changes site service code",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-207-LAUNCH: Launch safety: no waived Critical, domain move cutover, failed first build

## Summary
<!-- engineering-memory:summary:start -->
A launch cannot go ahead with an open Critical problem, a domain move follows a day-one cutover checklist with one redirect status rule, and a failed first production build has a recovery step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
THECMO-207 flow tests found old-code launch gaps: T2-2 (a routine yes can waive a Critical no-go), T2-3 (no day-one domain move checklist, 301 and 308 rules disagree), T2-8 (no recovery step for a failed first production build on builder and developer launches).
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
- 2026-12-08T23:16:59.4052531+05:00 — Task claimed.
- 2026-12-08T23:17:32.9404578+05:00 — Claimed after THECMO-207 merged; worktree .worktrees/launch-safety on skills/launch-safety from main 93e45232a. Remaining older gaps for later tasks: T4-2, T4-4, T4-5, T4-9 (website chat path) and T3-1 (simultaneous duplicate form entries).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
