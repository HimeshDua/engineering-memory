<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-368",
  "title": "Feedback Given by Frisco 2",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feature/sdev-368-frisco-feedback-2",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-368-frisco-feedback-2",
  "claimId": "c1dc132f-2d53-45e5-8a57-e485f20932a5",
  "startedAt": "2026-10-07T17:07:26.3448368+05:00",
  "updatedAt": "2026-10-07T17:12:31Z",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Second Frisco feedback round (11 registration, consent, mobile, insurance fixes). Prior consent PRs 91-93 merged; PR 90 is a superseded umbrella; PR 99 covers eligibility settings, not payer search.",
  "changeRequest": {
    "provider": "github",
    "id": "118",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/118",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feature/sdev-368-frisco-feedback-2",
    "title": "[SDEV-368] Feedback Given by Frisco 2",
    "updatedAt": "2026-10-07T17:12:31Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-368: Feedback Given by Frisco 2

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Frisco clinic feedback round 2: 11 fixes across registration fields (language order, Address Line 2, no profile picture, middle name, no pronouns, Gender dropdown, separate Race and Ethnicity, SSN, optional employer and PCP, emergency contact not self), a standalone medical records release form with recipient details, consent signature placement and mobile readability, a 2-minute insurance card processing state, and Stedi payer search ranking by insurer and state.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Scope: items 1,2,3,4,5,8,9,10; user excluded 6 (emergency contact), 7 (records release), 11 (Stedi search).,Existing orgs get new default forms via the admin Update button (new canonical fields trigger it); no migration.,SSN stored on patient record, gated by patient.sensitive-identifiers.read, masked in chart, excluded from CSV export; not encrypted (no precedent).,Language priority order (English, Spanish, Chinese, Tagalog, Vietnamese) applies to patient-facing pickers only; staff translation menus stay alphabetical.,Implementation split across three parallel agents by file ownership: registration, consent layout, insurance processing.
- Extract route maxDuration 120s confirmed by user (Vercel Pro); model work self-aborts at 110s; client timer 120s.
- User dropped item 8 (consent signature placement): already covered by merged PR 113 (SDEV-366). Item 8 changes backed up on local branch backup/sdev-368-wip-before-item8-removal (8d20a500) and removed. Item 9 (mobile consent layout) kept.,SSN never returned raw to any client: patients.get returns server-computed ssnMasked; intake answers masked in get/list/getByToken/PDF-by-token; follow-up prefill strips it; resent masks restored server-side on save.
- Items 6, 7 and 11 added to scope on 2026-10-07 at user request.,Item 6 emergency contact: self-check blocks on name only (families share phones), Unicode-aware names, applied by field name so un-updated clinic forms are covered; completion guard never saves patient as own contact.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Self-review: Patient Pulse AI prompt received raw SSN via getPatientInternal and listByPatientInternal; both internal queries now strip it.,Self-review: optional demographics now sent only when edited (shared changedOptionalDemographics), so the list dialog can clear them and saves stop audit-logging untouched fields.,Self-review: prefill keeps unmatched free-text gender, race and ethnicity for clinics still on the old form.
2. Middle name carried through staff Add patient dialog and patients.create (length-checked on create and update), EPD ADT payload, and insurance subscriber prefill. Public kiosk, QR and booking creation left unchanged: the intake demographics form collects it.
3. Item 6 committed 229b3a20: emergency contact cannot be the patient (name-only match), no self prefill, completion guard, relationship dropdown, staff dialog check.,Item 7 committed db45609b: consent-roi rewritten as Medical records release with required recipient name/phone/fax/address, signature and date; added to PCP new-patient packet; consent editor preserves seed text/phone questions. Seeded consents only exist where DEV_SEED_ENABLED (ZQA-008), so production clinics need their own template.,Item 11 committed bee46d2b: payer search re-ranked by insurer + state using Stedi operatingStates with name fallback; grouped results with state badges; patient state passed in intake and staff screens.
4. Release recipient fields validated (094426ef): shared rules on screen and server for name, 10-digit NANP phone and fax via the app PhoneInput (digits only), street address, city, state dropdown, ZIP, with max lengths; errors show on blur.
5. Release form UX (a5561b35): consent text answers are single-line inputs; recipient fields in a boxed 6-column grid; ZIP autofills city and state via the existing useZipCityState lookup; ZIP ordered before city and state.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun run typecheck clean; biome clean on 49 changed files; 784 targeted tests pass, 0 fail (touched tests plus pdf, signing, intake, sessions folders). Not browser-verified.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-07T17:07:26.3448368+05:00 — Task claimed.
- 2026-10-07T18:06:34.9548943+05:00 — Committed on feature/sdev-368-frisco-feedback-2: 3a3cc0fc insurance processing, fe5b8f4b mobile consents, 70628d76 registration fields; three changesets. Not pushed.
- 2026-10-07T18:28:08.7831077+05:00 — Fixed CI (portal source-text test followed shared GENDER_OPTIONS); trimmed added tests 1004 to 523 lines and comments 213 to 62. Full suite 7949 pass 0 fail locally; PR 118 Checks green.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Second round of Frisco clinic feedback (Patient Registration and Consent Corrections). This PR covers items 1–5, 9 and 10.

Out of scope:
- Items 6, 7 and 11 (emergency contact, records release, payer search) are deferred.
- Item 8 (consent signature placement) is already covered by #113.

## Changes

### Registration fields (items 1–5) — `70628d76`
- **Languages:** patient language pickers list English, Spanish, Chinese, Tagalog and Vietnamese first. Staff translation pickers are unchanged. The packet prints the language name instead of the code.
- **Default registration form:**
  - Adds Middle name or initial between first and last name.
  - Replaces free-text gender identity with a Gender dropdown.
  - Adds separate Race and Ethnicity dropdowns.
  - Adds SSN.
  - Adds optional Employer name/phone and Primary care physician name/phone.
  - Removes Profile picture and Pronouns.
- **Patient record:** each answer is saved as its own field on the patient.
- **Staff chart:** staff can view and edit the new fields and Address line 2. Race and Ethnicity can be cleared.
- **Existing clinics** get the new form through the template library **Update** action. Answers to retired questions still print in regenerated packets under "Earlier answers".

### SSN handling
- The full SSN never reaches a client:
  - `patients.get` returns only a server-computed `ssnMasked`.
  - Intake answers are masked in `get`, `list`, `getByToken` and the PDF-by-token queries.
  - Follow-up intake prefill strips the SSN.
- On save, a resent mask is swapped back to the stored value server-side, so a mask never overwrites the real number.
- Reads and writes are gated by `patient.sensitive-identifiers.read`.
- The SSN is kept out of AI tools, encounter answers and CSV export.

### Mobile consents (item 9) — `fe5b8f4b`
- The action bar stays in the page flow, so it never covers the last signature.
- Long words wrap instead of widening the page.
- Headings use a consistent scale.
- Each signature field shows which consent it belongs to.

### Insurance card reading (item 10) — `3a3cc0fc`
- **Processing screen:** "We are reading your insurance card. This may take up to two minutes." Skip and manual entry are hidden while it runs.
- **Success:** the review opens as soon as the data arrives.
- **Failure or timeout (120s):** the patient sees which card couldn't be read, and manual entry opens.
- **Back during reading** can't leave the patient on a loading screen.
- **Extract route:**
  - `maxDuration = 120` (Vercel Pro).
  - The model call stops after 110s.
  - Retries come from one layer only, at most 3 calls.

## Review notes
- Each commit is one area, so the PR can be reviewed commit by commit or split.
- Follow-up: `getSessionDataForPdfByToken` is a public query nothing calls. It is masked now and can be removed separately.

## Checks
- `bun run typecheck`: clean.
- Biome: clean on all changed files.
- Targeted tests: 784 pass, 0 fail (touched tests plus the pdf, signing, intake and sessions folders).
- Not verified in a browser yet.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/118?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793970471&installation_model_id=432349&pr_number=118&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F118&signature=4542a206a81b800f94abc25bbafdeed0fff34d8d8aaec3d6649a8371117ea591"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
