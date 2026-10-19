<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-SEED-SIGNATURE-LINES",
  "title": "Remove blank signature/date/witness lines from seeded consent wording",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-seed-signature-lines",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-seed-signature-lines",
  "claimId": "30cab153-c90b-4623-9dbb-867843759371",
  "startedAt": "2026-10-19T17:36:19.9693466+05:00",
  "updatedAt": "2026-10-19T12:56:59Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Stage review finding; user chose to edit seed wording only; no open PR edits seeded consent wording",
  "changeRequest": {
    "provider": "github",
    "id": "148",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/148",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/consent-seed-signature-lines",
    "title": "fix(consents): drop paper signature lines from seeded consent wording",
    "updatedAt": "2026-10-19T12:56:59Z",
    "mergedAt": null,
    "closedAt": null
  }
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
## Summary

Found on staging: the signed Financial responsibility PDF showed empty "Patient or legal representative signature: ____", "Date: ____" and "Staff / witness signature: ____" lines above the real digital signature, so the form looked unsigned. Seeded consents are signed digitally, and the PDF footer already prints the signature, signing time and representative relationship.

## Changes

| # | Fix | Where |
|---|---|---|
| 1 | Remove the paper signature, date, relationship and staff lines from 7 seeded consents. The "By signing below…" sentence stays | `convex/lib/defaultLibrary.ts` |
| 2 | Guard test so blank signature or date lines can't return to seed wording | `convex/lib/defaultLibrary.test.ts` |

## Notes for review

- Clinics on the old wording get the usual "update default consent" offer. Published definitions and already-signed consents keep their saved wording.
- Medical records release (`consent-roi`) is unchanged; it already had no blank lines.
- Not in this PR: Psychotherapy notes still has fill-in blanks (recipient, purpose, expiry) that need real questions like the records release.
- Checks: seed and consent template tests (301 pass) plus the guard test, Biome, typecheck. Independent Codex review: no findings.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/148?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795006618&installation_model_id=432349&pr_number=148&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F148&signature=550d7f07b658ea8ed632bfb4326e120479ab2d9cd3361761b74ffc96a715c8f4"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
