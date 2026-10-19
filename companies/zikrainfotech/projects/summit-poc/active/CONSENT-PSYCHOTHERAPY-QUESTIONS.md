<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-PSYCHOTHERAPY-QUESTIONS",
  "title": "Ask psychotherapy notes release details as real consent questions",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-psychotherapy-questions",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-psychotherapy-questions",
  "claimId": "55dca4e5-cb71-4f13-9620-3b047b8ab39c",
  "startedAt": "2026-10-19T18:04:02.2385529+05:00",
  "updatedAt": "2026-10-19T13:49:04Z",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to PR 148; adds seed questions to consent-psychotherapy-notes only; no open PR touches it",
  "changeRequest": {
    "provider": "github",
    "id": "150",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/150",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/consent-psychotherapy-questions",
    "title": "fix(consents): ask psychotherapy notes release details as questions",
    "updatedAt": "2026-10-19T13:49:04Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CONSENT-PSYCHOTHERAPY-QUESTIONS: Ask psychotherapy notes release details as real consent questions

## Summary
<!-- engineering-memory:summary:start -->
Patients signing the psychotherapy notes release now enter the recipient, purpose, date range and expiry, so the signed form names them.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Seeded Psychotherapy notes release had paper blanks (recipient, contact, purpose, date range, specific notes, expiry) that the digital form never asked for, so signed releases named no recipient, purpose or expiry.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The seed had no questions; only consent-roi had been converted from paper blanks to digital questions.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Model on consent-roi: wording ends in 'Disclosure Details'; answers print under it.
- Question ids use disclosure-* because recipient-* forces the 'Recipient (clinic or physician)' PDF heading.
- New optional minDate today on date questions; server allows one day of slack (UTC today minus one).
- Stacked on fix/consent-seed-signature-lines (PR 148) to avoid conflicts in the same seed body.
- Kept server slack of UTC today minus one day: checked it is one day for US time zones (down to UTC-12), not two as one review claimed.
- Rejected 'no backfill for existing orgs': the update-default-consent offer is the path.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Six seed questions plus required signing date.
2. 2. Added conditioning statement and redisclosure notice (consent-roi text).
3. 3. minDate today validated on signing screen and at page acceptance.
4. 4. Consent editor keeps minDate when it rebuilds date questions.
5. 5. Stricter guard: no ____ blanks in any seed.
6. Consent editor locks the signer role on date questions with minDate (setConsentDateQuestionSignerRole); expiry input sets min to today and shows its error on blur. Commit b00d4b2f.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Psychotherapy notes consent signing, signed PDF, consent editor; update offer for clinics on old wording.
- convex/lib/defaultLibrary.ts, convex/lib/digitalConsent.ts, src/lib/digital-consent-questions.ts, src/components/signing/digital-consent-flow.tsx, src/components/settings/template-library/consent-editor-model.ts, tests
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Seed, consent and PDF tests 375 pass; signing flow tests 65 pass; editor model tests 32 pass.
- Biome and typecheck pass; rendered a sample signed PDF and checked it by eye.
- Codex gpt-6-astra/high and gpt-6.1-sol reviews: found missing legal statements, past expiry accepted, editor dropping minDate - all fixed.
- Not checked in a browser.
- External AI review (Opus 5.5 + Sol 6.1) verified: signer-role change turned the expiry into a plain date field auto-filled with today - confirmed in code and fixed with a model test; 111 consent/signing tests + typecheck pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T18:04:02.2385529+05:00 — Task claimed.
- 2026-10-19T18:08:52.5400481+05:00 — Problem: seed had paper blanks (recipient, purpose, dates, expiry) with no digital questions; signed PDFs printed them empty.,Fix: wording ends in Disclosure Details; six disclosure-* questions (expiry is a date, specific notes optional); signatureDate true. ids avoid recipient- prefix which forces the Recipient (clinic or physician) heading. Stacked on fix/consent-seed-signature-lines (PR 148) to avoid conflicts. Commit 8a148ae4.,Checks: 335 seed/consent/PDF tests pass; stricter guard (no ____ in any seed); rendered sample PDF looks right; biome; typecheck pass.
- 2026-10-19T18:22:43.6467169+05:00 — Codex Astra/high review: missing conditioning + redisclosure statements (pre-existing) - added from consent-roi text; past expiry accepted - added optional minDate today on date questions (client local day, server UTC-1 slack at acceptance); updater may drop clinic-added questions (pre-existing, follow-up).,Codex Sol follow-up review: consent editor dropped minDate when rebuilding date questions - fixed in consent-editor-model.ts with test.,Final commit e68328e4. Checks: 375 seed/consent/PDF tests, 65 signing-flow tests, 32 editor-model tests pass; biome; typecheck pass.
- 2026-10-19T18:32:04.5276345+05:00 — Handoff: PR 150 open, base fix/consent-seed-signature-lines; retarget to dev after PR 148 merges.
- 2026-10-19T18:32:05.4205065+05:00 — Follow-up: update offer can drop clinic-added questions on old wording (hasDraftEdits false when draft equals published).
- 2026-10-19T18:32:06.1664187+05:00 — Follow-up: this PDF prints patient details twice (header and wording).
- 2026-10-19T18:32:06.8442682+05:00 — Pending: after screenshot of the Psychotherapy notes form once on staging.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
> Stacked on #148. Merge #148 first; this PR then retargets to `dev`.

## Summary

The seeded Psychotherapy notes release had paper blanks for the recipient, purpose, date range and expiry. Nothing in the digital form asked for them, so patients signed a release that never named who gets the notes, why, or until when, and the signed PDF printed empty lines.

## Changes

| # | Fix | Where |
|---|---|---|
| 1 | Six questions replace the blanks: recipient, recipient contact, purpose, date range, specific notes (optional), expiry date. A signing date is required | `convex/lib/defaultLibrary.ts` |
| 2 | Add the conditioning statement and redisclosure notice the wording lacked (same text as the medical records release) | `convex/lib/defaultLibrary.ts` |
| 3 | New optional `minDate: "today"` on date questions. The expiry can't be in the past: checked on the signing screen and at page acceptance | `convex/lib/digitalConsent.ts`, `src/lib/digital-consent-questions.ts`, `src/components/signing/digital-consent-flow.tsx` |
| 4 | The consent editor keeps `minDate` when it loads a definition | `src/components/settings/template-library/consent-editor-model.ts` |
| 5 | Tests: no `____` blanks in any seed, the new questions, the expiry rule, the editor round-trip | `*.test.ts` next to each file |

## Notes for review

- Question ids use `disclosure-*`, not `recipient-*`. The `recipient-` prefix prints a "Recipient (clinic or physician)" heading.
- Clinics on the old wording get the usual update offer. An old wording never gains the new questions.
- The server allows one day of slack (UTC today minus one day), because a US signer's "today" can be yesterday in UTC.
- Follow-ups, not in this PR: the update offer can drop questions a clinic added to an old wording, and this form prints patient details twice (header and wording).
- Checks: seed, consent and PDF tests (375 pass), signing flow tests (65), consent editor tests (32), Biome, typecheck. Codex Astra/high and Sol reviews: all findings fixed or listed above. Rendered a sample signed PDF. Not checked in a browser.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/150?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795008321&installation_model_id=432349&pr_number=150&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F150&signature=6b21f9207b03c81686d896afdec46b52df0db2ddcabf2c2ce228bf3ab3e5ead2"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
