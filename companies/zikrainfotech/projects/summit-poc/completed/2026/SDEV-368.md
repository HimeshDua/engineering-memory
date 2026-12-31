<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-368",
  "title": "Feedback Given by Frisco 2",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feature/sdev-368-frisco-feedback-2",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-368-frisco-feedback-2",
  "claimId": "c1dc132f-2d53-45e5-8a57-e485f20932a5",
  "startedAt": "2026-10-07T17:07:26.3448368+05:00",
  "updatedAt": "2026-12-31T23:30:15.1882519+05:00",
  "completedAt": "2026-10-08T23:17:09.8566759+05:00",
  "fixCount": 12,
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
    "updatedAt": "2026-10-08T15:02:38Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-368: Feedback Given by Frisco 2

## Summary
<!-- engineering-memory:summary:start -->
Built, but pull request 118 has not merged: the default registration form gets common languages first, separate race and ethnicity, gender and SSN fields, and optional employer and doctor details.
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
- Item 7 for production: user chose consent editor support so staff can add answer-box questions (text with name/phone/address/city/state/zip formats) and an Add recipient fields action; ships in the umbrella and the consents split PR.,Gap found: item 8 generic patient/clinic signature footer still drawn on registration/insurance/ID pages in dev (merge.ts addPage(false, packetSigners)); fix exists on local backup/sdev-368-wip-before-item8-removal. Awaiting user decision.
- Default consent templates no longer depend on DEV_SEED_ENABLED (user chose Option A): in production they seed as drafts an admin reviews and publishes; the Update option works in production without changing what patients see until publish. Keeps ZQA-008 safety.
- Middle name standard everywhere (lookups, displays, integrations) agreed as a separate follow-up PR, not PR 118: one shared name formatter (full / initial / short), legal and clinical surfaces show First Middle Last, search matches middle name with a one-time backfill, busy screens keep First Last or First M. Last, duplicate matching stays on first+last+DOB with middle name only as a tie-breaker.
- Middle name everywhere follow-up dropped by user: PRs 121-123 already meet feedback item 4; revisit only on a concrete need such as Stedi eligibility.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Self-review: Patient Pulse AI prompt received raw SSN via getPatientInternal and listByPatientInternal; both internal queries now strip it.,Self-review: optional demographics now sent only when edited (shared changedOptionalDemographics), so the list dialog can clear them and saves stop audit-logging untouched fields.,Self-review: prefill keeps unmatched free-text gender, race and ethnicity for clinics still on the old form.
2. Middle name carried through staff Add patient dialog and patients.create (length-checked on create and update), EPD ADT payload, and insurance subscriber prefill. Public kiosk, QR and booking creation left unchanged: the intake demographics form collects it.
3. Item 6 committed 229b3a20: emergency contact cannot be the patient (name-only match), no self prefill, completion guard, relationship dropdown, staff dialog check.,Item 7 committed db45609b: consent-roi rewritten as Medical records release with required recipient name/phone/fax/address, signature and date; added to PCP new-patient packet; consent editor preserves seed text/phone questions. Seeded consents only exist where DEV_SEED_ENABLED (ZQA-008), so production clinics need their own template.,Item 11 committed bee46d2b: payer search re-ranked by insurer + state using Stedi operatingStates with name fallback; grouped results with state badges; patient state passed in intake and staff screens.
4. Release recipient fields validated (094426ef): shared rules on screen and server for name, 10-digit NANP phone and fax via the app PhoneInput (digits only), street address, city, state dropdown, ZIP, with max lengths; errors show on blur.
5. Release form UX (a5561b35): consent text answers are single-line inputs; recipient fields in a boxed 6-column grid; ZIP autofills city and state via the existing useZipCityState lookup; ZIP ordered before city and state.
6. Self-review 2 (0442b0f0): ZIP autofill only after the patient changes the ZIP (saved ZIP on load never overwrites a corrected city or voids a signed page); ZIP+4 looked up by first five digits; server format check skips questions hidden by visibleWhen.
7. Item 8 gap closed (5796cbcf): no patient/clinic signature footer on registration, ID, insurance and other non-consent packet pages; packet producer v17.,Address line 2 in staff Add patient dialog (9a490593).,Consents (2c814a9b): editor answer boxes with formats and Add recipient fields; default consents seed as drafts in production (no DEV_SEED_ENABLED dependency), updates land as drafts, edited drafts need explicit replace confirm, names unchanged until publish.
8. PR 122 e59c4ffa (mirrored in umbrella 011fbea9): ConsentWording memoized to stop per-keystroke markdown re-parsing; default consent Update now offered when a seed question kept its id but has older settings (clinics on the first release version get zip/city/state formats).
9. PR 121 review feedback fixed (38ca541b, mirrored to umbrella be3d0baa): staff PDF grant masks SSN; emergency contact rule enforced in submit and patients.update; isSameAsPatient matches middle initial, reversed order and preferred name (not bare first initial); patient-list Edit saves address; First|Middle|Last in Edit dialog; SSN normalize-or-drop on save; no SSN answer without sensitive capability; dropdown re-pick rule limited to default fields. Pronouns kept in staff chart; Arabic stays outside top-5 languages.
10. PR 123 review feedback fixed (ba71a75e, mirrored to umbrella a21e3972): trailing 2-letter state code counts as the state; UnitedHealthcare/UHC and BlueCrossBlueShield aliases; separate group for insurer plans with no known state; clearer waiting copy. maxDuration kept (Vercel Pro); extract rate limiting left for a separate ticket.
11. PR 122 review feedback fixed (65b94c7c, mirrored to umbrella 5e3a2569): seed questions outdated only when matching a previous seed version (customized ones need replaceDraft); production renames stored as pendingName and applied at publish (additive optional schema field); ZIP autofill fills once per ZIP via lastFilledZip; environment-specific update copy; recipient-* answers print under their own PDF heading.
12. Follow-up PR 125 (branch fix/sdev-368-legacy-consent-signers, c5c8a4d8): consent editor failed to save templates stored before 01add254 with signers.provider = "none"; toCurrentDigitalDefinition drops the inert key when the edit page loads. PRs 121, 122, 123 merged into dev on 2026-10-08.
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
- 2026-10-08T15:33:12.8961504+05:00 — Split umbrella PR 118 into three independent PRs to dev: 121 registration (items 1-6, ~2.25k lines), 122 consents and packet (items 7-9 + editor + draft defaults + item 8 footer, ~2.8k), 123 insurance (items 10-11, ~1.6k). All 6 merge orders clean; union identical to umbrella 6bc9d052. Umbrella 118 stays open.
- 2026-10-08T16:00:11.3194563+05:00 — Split PRs trimmed: changesets removed from 121/122/123 and umbrella, tests reduced to key cases, duplication removed (121 c533c685, 122 c3a34757, 123 d415cbdc); umbrella 537eb6a1 equals their union; all six merge orders clean; each branch passes the full suite alone (7955, 7959, 7949).
- 2026-10-08T22:58:09.2515550+05:00 — PR 125 merged into dev and stage on 2026-10-08; staging consent editor save fix shipped. Umbrella PR 118 stays open per process. Open decisions for the user: full SSN vs last 4 on the packet, SSN access for read_only, fax optional, rate limiting /api/ai/extract as a separate ticket.
- 2026-10-08T23:17:09.8566759+05:00 — Task closed as completed: Split PRs 121, 122, 123 and fix PR 125 verified merged into dev on GitHub; umbrella PR 118 stays open per process.
- 2026-12-31T23:30:15.1882519+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Second round of Frisco clinic feedback (Patient Registration and Consent Corrections). This PR covers items 1–7 and 9–11.

Item 8 (consent signature placement) is not here. It was already handled in #113.

## Changes

### Registration fields (items 1–5)
`70628d76`, `40801d54`, `309b6fcb`
- **Languages:** patient language pickers list English, Spanish, Chinese, Tagalog and Vietnamese first. Staff translation pickers are unchanged. The packet prints the language name, not the code.
- **Default registration form:**
  - Middle name or initial between first and last name.
  - A Gender dropdown replaces free-text gender identity.
  - Separate Race and Ethnicity dropdowns.
  - An SSN field.
  - Optional Employer name/phone and Primary care physician name/phone.
  - Profile picture and Pronouns removed.
- **Patient record:** each answer is saved as its own field. Staff can view and edit the new fields and Address line 2 in the chart.
- **Middle name everywhere a patient is created:** the staff Add patient dialog and `patients.create` accept it. It is also sent in the EPD ADT payload and copied into the insurance subscriber when the patient is the policy holder.
- Kiosk, QR and booking sign-ups are unchanged. The intake form that follows them asks for the middle name.

### SSN handling
- The full SSN never reaches a client.
  - `patients.get` returns only a server-computed `ssnMasked`.
  - Intake answers are masked in `get`, `list`, `getByToken` and the PDF-by-token queries.
  - Follow-up prefill strips it.
- A mask echoed back on save is restored to the stored value on the server.
- It is kept out of every AI path: Patient Pulse, chat tools and the encounter briefing.
- The packet PDF prints the last four digits only.
- Reads and writes are gated by `patient.sensitive-identifiers.read`.

### Emergency contact (item 6)
`229b3a20`
- Continue is blocked with a clear message when the emergency contact's **name** matches the patient.
- **Names only, not phone numbers.** Families often share a phone, so a phone match would block real contacts.
- Name matching handles non-Latin scripts.
- The check also applies by field name, so clinic copies that never ran Update are covered.
- A stored self contact is never prefilled, and a completed intake never saves one.
- Relationship is a dropdown with no "Self" option. Older free-text values map to an option, or the patient must choose one.
- The staff edit dialog runs the same check and opens the section that holds the error.

### Medical records release (item 7)
`db45609b`, `094426ef`, `a5561b35`
- The default release consent becomes a dedicated "Medical records release". It holds the authorization wording, the recipient fields, and the patient's signature and date in one form. It is added to the New Patient packet.
- **Required recipient fields:**
  - clinic or physician name
  - phone and fax (digits-only input, valid 10-digit US numbers)
  - street address
  - ZIP, city and state (state is a dropdown)
- **Validation and layout:**
  - One shared rule set runs on screen and on the server, with maximum lengths.
  - Errors show when the patient leaves a field.
  - A complete ZIP fills in city and state, using the same lookup as the intake address form.
  - The recipient fields sit in a boxed grid with single-line inputs.
- In the PDF, the recipient prints under its own heading, separate from the patient block.
- The consent editor keeps these questions when staff edit the wording.

### Mobile consents (item 9)
`fe5b8f4b`
- The action bar stays in the page flow, so it never covers the last signature.
- Long words wrap instead of widening the page.
- Headings use a consistent scale.
- Each signature names its consent.

### Insurance card reading (item 10)
`3a3cc0fc`
- A processing screen shows while the card is read, for up to two minutes. Skip and manual entry are hidden while it runs.
- On success, the review opens as soon as the data arrives.
- On failure or after 120 seconds, the patient sees which card couldn't be read and can enter it manually.
- Back during reading can't leave the patient stuck on the loading screen.
- The extract route uses `maxDuration = 120` (Vercel Pro) and stops the model call after 110 seconds. Retries come from one layer only.

### Insurance search (item 11)
`bee46d2b`
- Stedi results are re-ranked using each payer's `operatingStates`. When a payer has none, its state is read from the name, with guards against false matches such as Kansas City, Washington DC and VA.
- Results are grouped as **Best match** (the named insurer in the target state, then its national plans), **Same insurer, other states**, then **Other results**. Each row shows a state badge.
- The target state is the one in the query. Otherwise it is the patient's address state, in intake and on staff screens.
- Card-scan auto-pick only chooses a single in-state plan.
- "Use '…'" manual entry stays available.

## Rollout notes
- **Existing clinics** get the new Demographics, Contact information and Emergency contact forms when an admin presses **Update** in the template library. There is no migration, so clinics' own edits to default forms are not overwritten.
- **Item 7 in production:** seeded consent templates only exist where `DEV_SEED_ENABLED` is set (ZQA-008), so production clinics such as Frisco use their own release template, which this PR does not change. A follow-up should let staff add text and phone questions in the consent editor.
- `getSessionDataForPdfByToken` is a public query that nothing calls. It is masked now and can be removed separately.

## Open questions
- Should the packet show the full SSN, or only the last four digits (current)?
- Should the `read_only` role lose SSN access? Today every standard role holds the sensitive-identifiers capability.
- Should the recipient fax be optional?

## Checks
- `bun run typecheck`: clean.
- Biome: clean on all changed files.
- Full test suite: 8024 pass, 0 fail, including after merging the latest `dev`.
- Every pushed commit passed CI.
- Not verified in a browser beyond local manual checks.

<!-- engineering-memory:change-description:end -->
