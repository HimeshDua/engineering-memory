<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-389",
  "title": "Frisco ReTest",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-389-frisco-retest",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-389-frisco-retest",
  "claimId": "90a528e4-d4e8-4ac8-b7a7-b9459c40b42a",
  "startedAt": "2026-10-13T16:42:37.3632513+05:00",
  "updatedAt": "2026-10-13T13:50:30Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 118 is the merged-and-kept SDEV-368 umbrella; this is the new retest follow-up (labels, seedSlug on form versions). PR 99 is unrelated eligibility settings.",
  "changeRequest": {
    "provider": "github",
    "id": "134",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/134",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-389-frisco-retest",
    "title": "SDEV-389: Frisco ReTest – keep edited default forms linked, confirm Update, optional patient labels",
    "updatedAt": "2026-10-13T13:50:30Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-389: Frisco ReTest

## Summary
<!-- engineering-memory:summary:start -->
Edited default forms keep their System default link and Update action, Update now asks before replacing clinic edits, and four Edit patient fields are marked optional.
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
- 2026-10-13T16:42:37.3632513+05:00 — Task claimed.
- 2026-10-13T16:52:32.9965933+05:00 — Root cause: forms.publish dropped seedSlug when a new version replaced the parent, so edited defaults became Custom.,Fix: move seedSlug from archived parent to new active version at publish; not copied at draft creation, so seeding .first() lookups see one row.,Added confirm dialog for form Update system fields in actions menu and forms list, since Update replaces the whole schema.,Edit patient: Employer name, Employer phone, Primary care physician, PCP phone labelled optional.,Checks: targeted bun tests (forms, template-library, labels) pass; biome clean; typecheck exit 0. Opus review running.
- 2026-10-13T16:59:09.0259460+05:00 — Opus review: moving seedSlug off the archived parent would break pinned intake sessions (patient sync, prefill, PDF). Switched to copying the slug.,Seeding now picks newest non-archived row per slug; legalSex cleanup guards missing pages/elements.,Replaced regex source test with behaviour tests in templateReferenceLifecycle.test.ts (fails on old oldest-row lookup).,Known gap: existing edited defaults (e.g. Frisco Demographics) stay Custom without a backfill; deleteRetiredSeededForms still deletes one row per run (older behaviour).,Committed 2cddd57d on fix/sdev-389-frisco-retest. Not pushed; awaiting user approval for push and PR to dev.
- 2026-10-13T17:36:58.7402590+05:00 — Pushed branch and opened PR 134 to dev.
- 2026-10-13T18:35:11.9736903+05:00 — User test: clearing optional PCP phone showed a validation error; PhoneInput reports bare +1 when cleared. optionalPhoneSchema now treats +1 as empty and saves empty string. Pushed 8910af97.
- 2026-10-13T18:44:19.5686218+05:00 — Patient record facesheet now formats all five phone rows with shared formatPhone; tel links stay E.164. Pushed 669ac4e2.
- 2026-10-13T18:45:49.1109881+05:00 — Handed off for lead review: requested abdullahz360 on PR 134.
- 2026-10-13T18:50:34.1598686+05:00 — User asked for simple validation: Employer name and PCP name now reject number-only values (shared optionalNameSchema in src/lib/utils.ts). Pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Claude's wording:

Fixes from the Frisco ER retest (SDEV-389).

### What changed
1. **Edited default forms stay "System default".** Publishing a new version of a default form used to drop its `seedSlug`. The form then showed as "Custom" and never offered **Update system fields**. The new version now gets the slug.
   - The archived parent keeps its slug too. Intake sessions stay pinned to the form version they started with, and patient sync, contact/consent prefill and the PDF legacy-demographics fallback read `seedSlug` from that row.
2. **Seeding picks the live version.** Versions now share a slug, so `seedForms` takes the newest non-archived row instead of the oldest row (`.first()`).
3. **Update asks first.** **Update system fields** replaces the whole form schema in place. Both entry points (actions menu and forms list) now show a confirm dialog, so a clinic's edits are not wiped by one click.
4. **Edit patient labels.** Employer name, Employer phone, Primary care physician and PCP phone now say "(optional)" (retest item #5).
   - Employer name and Primary care physician must contain a letter when filled ("Enter a name, not a number"), so a phone number can't be typed into a name box. Blank stays valid.
5. **Clearing an optional phone works.** The phone box cannot be fully emptied; a cleared field reports "+1", which failed validation ("Enter a valid 10-digit US phone number"). `optionalPhoneSchema` now treats a bare "+1" as empty and saves "". This covers every optional phone using the shared schema (Edit/Add patient, guardian, booking, locations, workspace profile).
6. **Phones are readable on the patient record.** The facesheet showed stored E.164 numbers raw (`+14534664565`). Patient, employer, PCP, emergency contact and pharmacy phones now show as `(453) 466-4565`, using the shared `formatPhone`. Tap-to-call still dials E.164.
7. Small hardening: the legacy `legalSex` cleanup no longer throws on schemas without `pages`/`elements`; the list Update dialog stays open on error, like the menu dialog.

### Tests
- Behaviour tests in `convex/templateReferenceLifecycle.test.ts`: publishing keeps `seedSlug` on both rows and seeding picks the live one (fails on the old lookup); custom forms stay without a slug.
- `src/lib/optional-phone-schema.test.ts` for the cleared-phone case; `src/lib/optional-name-schema.test.ts` for the name check.
- Source test that every facesheet phone row goes through the formatter.
- happy-dom test for the confirm flow; source tests for the forms-list dialog and the four labels.
- Ran locally: targeted `bun test` (forms, seeding, lifecycle, template library, dev seed, labels), Biome, typecheck. All pass.

### Known gaps / open questions
- **Existing data is not repaired.** Forms already edited before this fix (e.g. Frisco's Demographics) stay "Custom". They need a separate backfill.
- If someone restores an old version while a newer one is live, both can show "System default". Nothing breaks.
- Fax on consent recipient fields is still required. Should it be optional?

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/134?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794487007&installation_model_id=432349&pr_number=134&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F134&signature=b1af2363790fa763563d36fbc6b8ea493b0c877d7c05064c79c99394a2267b60"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
