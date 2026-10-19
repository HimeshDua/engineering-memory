<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-PSYCHOTHERAPY-QUESTIONS",
  "title": "Ask psychotherapy notes release details as real consent questions",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-psychotherapy-questions",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-psychotherapy-questions",
  "claimId": "55dca4e5-cb71-4f13-9620-3b047b8ab39c",
  "startedAt": "2026-10-19T18:04:02.2385529+05:00",
  "updatedAt": "2026-10-19T17:35:09Z",
  "completedAt": "2026-10-19T17:35:09Z",
  "fixCount": 8,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to PR 148; adds seed questions to consent-psychotherapy-notes only; no open PR touches it",
  "changeRequest": {
    "provider": "github",
    "id": "150",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/150",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/consent-psychotherapy-questions",
    "title": "fix(consents): ask psychotherapy notes release details as questions",
    "updatedAt": "2026-10-19T17:35:09Z",
    "mergedAt": "2026-10-19T17:35:09Z",
    "closedAt": "2026-10-19T17:35:09Z"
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
- Expiry event added as an optional answer box beside the required date (whichever comes first), not a choice plus conditional questions, because the publish check allows only Date and answer-box questions.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Six seed questions plus required signing date.
2. 2. Added conditioning statement and redisclosure notice (consent-roi text).
3. 3. minDate today validated on signing screen and at page acceptance.
4. 4. Consent editor keeps minDate when it rebuilds date questions.
5. 5. Stricter guard: no ____ blanks in any seed.
6. Consent editor locks the signer role on date questions with minDate (setConsentDateQuestionSignerRole); expiry input sets min to today and shows its error on blur. Commit b00d4b2f.
7. Review feedback: optional earlier expiration event question and wording.
8. Review feedback: revert note on the minDate validator field.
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
- Seed, digital consent, consent template and editor tests 168 pass; new test runs the publish check on the seeded draft; Biome and typecheck pass.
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
- 2026-10-19T22:28:45.9163942+05:00 — Resolved two review comments on PR 150, pushed aba83ae6, replied on both threads, updated the PR description.
- 2026-10-19T17:35:09Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/16XkbT8Ny5mWyK8EkRRjG0vCTUj410sQhPNDIapdjF88/play?usp=sharing

> **Stacked on #148.** Merge #148 first. Then change this PR's base to `dev`. GitHub does that on its own only if #148's branch is deleted after merging.

## Summary

The seeded **Psychotherapy notes release** had paper blanks for the recipient, contact, purpose, date range, specific notes and expiry. Nothing in the digital form asked for them. So patients signed a release that **never named who gets the notes, why, or until when**, and the signed PDF printed empty lines. This PR turns those blanks into real questions, as the Medical records release already does. It also adds two required legal statements the form lacked, and stops the expiry date from being in the past.

## Real-life scenario

A patient is moving to a new therapist and wants their psychotherapy notes sent over.

- **Before:** the form shows "Recipient name / organization: ____" and "This authorization expires on: ____" as plain text, with no box to type in. The patient just signs. The signed PDF names no recipient, no purpose and no expiry date. Under HIPAA that authorization is not valid, so the clinic cannot send the notes. The patient must come back and fill in a paper form.
- **After:** the patient answers seven questions in the form:
  - Recipient: "Dr. Maya Lee, Frisco Counseling"
  - Contact: "Fax (214) 555-0110"
  - Purpose: "Continuing care with a new therapist"
  - Dates covered: "January 2026 to October 2026"
  - Specific notes: optional
  - Expires on: a date picker that **blocks past days**
  - Earlier expiration event: optional, for example "end of treatment" (whichever comes first)

  The signed PDF prints every answer under "Disclosure Details", next to a dated signature. The clinic can act on it.

Another case this PR guards against: an admin edits the template and changes who fills the expiry date. Before the review fix, that silently turned the expiry into the signing date. Now the signer is locked for that question.

## What changed

| # | Change | Where |
|---|---|---|
| 1 | Seven questions replace the blanks: recipient, recipient contact, purpose, date range, specific notes (optional), expiry date, and an earlier expiration event (optional). The wording says it ends on the date or the event, whichever comes first. A signing date is now required | `convex/lib/defaultLibrary.ts` |
| 2 | Added the conditioning statement ("my treatment does not depend on signing") and the redisclosure notice, using the Medical records release's exact wording | same |
| 3 | New optional `minDate: "today"` on date questions. The expiry can't be in the past. It's checked on the signing screen (patient's local day) and on the server at page acceptance | `convex/lib/digitalConsent.ts`, `src/lib/digital-consent-questions.ts`, `src/components/signing/digital-consent-flow.tsx` |
| 4 | Expiry input: past days are blocked in the picker (`min`), and the error shows on blur, not only on Continue | `src/components/signing/digital-consent-flow.tsx` |
| 5 | Consent editor: `minDate` survives loading a definition, and the signer role is locked for date questions with `minDate` | `src/components/settings/template-library/consent-editor-model.ts`, `consent-fields-editor.tsx` |
| 6 | Tests: no `____` blanks in any seed, the new questions, the seeded draft passes the publish check, the expiry rule on client and server, and the editor round trip and role lock | tests next to each file |
| 7 | Review feedback: a revert note on the `minDate` validator. Stored definitions carry the field, so keep it in any revert | `convex/lib/digitalConsent.ts` |

## How to test

1. Assign the Psychotherapy notes consent in an intake and open it as the patient.
2. Check that all seven questions appear. Try an expiry date in the past: the picker blocks it, and a typed past date shows "Choose today or a later date."
3. Fill everything in, sign and finish. Open the signed PDF. The answers should sit under "Disclosure Details", with a signing date.
4. As an admin, open the template in the consent editor. The signer select on "This authorization expires on" should be disabled.

## Notes for review

- Question IDs use `disclosure-*`, not `recipient-*`. The `recipient-` prefix prints a "Recipient (clinic or physician)" heading, which is wrong here.
- **Server slack:** the server accepts a date from UTC today minus one day. A US signer's "today" can be yesterday in UTC, so without this, real evening signers would be rejected. For US time zones the gap is one day at most. The signing screen still uses the patient's own local day.
- **Existing clinics:** a template on the old wording gets the usual update offer. An old wording never gains the new questions.
- **Follow-ups, not in this PR:**
  - The update offer can drop questions a clinic added itself to an old wording, because `hasDraftEdits` is false when the draft equals the published version.
  - This form prints patient details twice in the PDF: once in the header and once in the wording.

## Checks

- Seed, consent and PDF tests: 375 pass. Signing flow and editor tests: 111 pass. Biome and typecheck pass. CI passes.
- Rendered a sample signed PDF and checked it by eye.
- Reviews:
  - Codex Astra/high found the missing legal statements and the past-expiry gap. Both fixed.
  - Codex Sol found the editor dropping `minDate`. Fixed.
  - An external Opus + Sol review found the signer-role change. Fixed.
  - Team review (abdullahz360): add the HIPAA "expiration event" option, and keep `minDate` in any revert. Both done in aba83ae6.
- Not done: a browser check on staging.


<!-- engineering-memory:change-description:end -->
