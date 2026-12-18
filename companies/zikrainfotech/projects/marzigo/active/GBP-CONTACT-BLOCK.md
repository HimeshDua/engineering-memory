<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "GBP-CONTACT-BLOCK",
  "title": "Block Business Profile posts with contact details before the yes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/gbp-contact-details-block",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "f79f3113-ff91-41cd-8c3f-eb99655bd097",
  "startedAt": "2026-12-18T18:23:33.1790861+05:00",
  "updatedAt": "2026-12-18T18:36:07.2383360+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 792, 806, 810, 811 do not touch apps/app/src/tools/social.ts; historical records are finished keyword matches",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# GBP-CONTACT-BLOCK: Block Business Profile posts with contact details before the yes

## Summary
<!-- engineering-memory:summary:start -->
Marketers can no longer approve a Business Profile post that Google will refuse for a phone number, email or handle in its text; Marzigo stops it first and says what to remove.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Google refused four Business Profile posts with a phone number on 2026-12-14; D248 only warned, a warning never stops a yes, and bulk posts had no warning until v0.2.96.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1297: refuse clear contact details for googlebusiness targets in planPost (covers single, bulk, check and execute paths); stricter PHONE regex; loose match keeps the old warning; timed jobs exempt.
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
- apps/app vitest social.test.ts 123 passed,tsc apps/app clean; biome on changed files clean,skills build --check up to date; packages/core skills tests 68 passed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T18:23:33.1790861+05:00 — Task claimed.
- 2026-12-18T18:23:34.2919527+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T18:23:42.3465183+05:00 — Task rebound: Desktop session edits only its own worktree; planned path never created
- 2026-12-18T18:36:07.2383360+05:00 — Built and committed locally on fix/gbp-contact-details-block (2 commits); Sonnet review found no P1, fixed order number after #; not pushed, no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
