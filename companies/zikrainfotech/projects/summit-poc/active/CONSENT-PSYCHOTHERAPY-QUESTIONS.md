<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-PSYCHOTHERAPY-QUESTIONS",
  "title": "Ask psychotherapy notes release details as real consent questions",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-psychotherapy-questions",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-psychotherapy-questions",
  "claimId": "55dca4e5-cb71-4f13-9620-3b047b8ab39c",
  "startedAt": "2026-10-19T18:04:02.2385529+05:00",
  "updatedAt": "2026-10-19T18:22:43.6467169+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to PR 148; adds seed questions to consent-psychotherapy-notes only; no open PR touches it",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# CONSENT-PSYCHOTHERAPY-QUESTIONS: Ask psychotherapy notes release details as real consent questions

## Summary
<!-- engineering-memory:summary:start -->
Patients signing the psychotherapy notes release now enter the recipient, purpose, date range and expiry, so the signed form names them.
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
- 2026-10-19T18:04:02.2385529+05:00 — Task claimed.
- 2026-10-19T18:08:52.5400481+05:00 — Problem: seed had paper blanks (recipient, purpose, dates, expiry) with no digital questions; signed PDFs printed them empty.,Fix: wording ends in Disclosure Details; six disclosure-* questions (expiry is a date, specific notes optional); signatureDate true. ids avoid recipient- prefix which forces the Recipient (clinic or physician) heading. Stacked on fix/consent-seed-signature-lines (PR 148) to avoid conflicts. Commit 8a148ae4.,Checks: 335 seed/consent/PDF tests pass; stricter guard (no ____ in any seed); rendered sample PDF looks right; biome; typecheck pass.
- 2026-10-19T18:22:43.6467169+05:00 — Codex Astra/high review: missing conditioning + redisclosure statements (pre-existing) - added from consent-roi text; past expiry accepted - added optional minDate today on date questions (client local day, server UTC-1 slack at acceptance); updater may drop clinic-added questions (pre-existing, follow-up).,Codex Sol follow-up review: consent editor dropped minDate when rebuilding date questions - fixed in consent-editor-model.ts with test.,Final commit e68328e4. Checks: 375 seed/consent/PDF tests, 65 signing-flow tests, 32 editor-model tests pass; biome; typecheck pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
