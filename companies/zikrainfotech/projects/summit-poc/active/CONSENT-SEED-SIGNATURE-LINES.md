<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-SEED-SIGNATURE-LINES",
  "title": "Remove blank signature/date/witness lines from seeded consent wording",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-seed-signature-lines",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-seed-signature-lines",
  "claimId": "30cab153-c90b-4623-9dbb-867843759371",
  "startedAt": "2026-10-19T17:36:19.9693466+05:00",
  "updatedAt": "2026-10-19T17:46:15.8182514+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Stage review finding; user chose to edit seed wording only; no open PR edits seeded consent wording",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# CONSENT-SEED-SIGNATURE-LINES: Remove blank signature/date/witness lines from seeded consent wording

## Summary
<!-- engineering-memory:summary:start -->
Signed seeded consents no longer print empty paper signature, date and witness lines above the real digital signature.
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
- 2026-10-19T17:36:19.9693466+05:00 — Task claimed.
- 2026-10-19T17:45:30.0173965+05:00 — Found on staging Financial responsibility PDF; user chose to edit seed wording only.,Removed blank Patient/Date/Relationship/Staff witness/Staff date lines from 7 seed bodies in convex/lib/defaultLibrary.ts; existing clinics get the update-default-consent offer. Guard test convex/lib/defaultLibrary.test.ts fails on old text. Commit f88c7f59.,Checks: 301 seed/consent tests + guard test pass; biome; typecheck pass.,Follow-up: Psychotherapy notes seed still has fill-in blanks (recipient, purpose, expiry) that need real questions like consent-roi.
- 2026-10-19T17:46:15.8182514+05:00 — Codex Sol review f88c7f59: no findings (ROI unchanged, update offer intact, signed snapshots keep saved wording).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
