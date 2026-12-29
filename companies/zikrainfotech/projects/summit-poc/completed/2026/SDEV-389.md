<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-389",
  "title": "Frisco ReTest",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-389-frisco-retest",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-389-frisco-retest",
  "claimId": "90a528e4-d4e8-4ac8-b7a7-b9459c40b42a",
  "startedAt": "2026-10-13T16:42:37.3632513+05:00",
  "updatedAt": "2026-12-29T22:26:54.0871163+05:00",
  "completedAt": "2026-10-14T23:05:10.0064720+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 118 is the merged-and-kept SDEV-368 umbrella; this is the new retest follow-up (labels, seedSlug on form versions). PR 99 is unrelated eligibility settings.",
  "changeRequest": {
    "provider": "github",
    "id": "134",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/134",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-389-frisco-retest",
    "title": "SDEV-389: Frisco ReTest – keep edited default forms linked, confirm Update, optional patient labels",
    "updatedAt": "2026-10-13T17:08:22Z",
    "mergedAt": "2026-10-13T17:06:49Z",
    "closedAt": "2026-10-13T17:06:49Z"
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
- 2026-10-13T20:53:07.2776765+05:00 — Lead review (abdullahz360): backfill needed in this PR; name check should not block unchanged stored values.,Added migrations/backfillFormVersionSeedSlugs (dry run/apply, paged by org) following form.archive superseded edges from slugged forms to all descendants incl. forks; reports liveSlugConflicts and truncatedOrgs. Runbook in deployment.md.,Name check moved to editedNumberOnlyNames (only edited values); object-level checks now continue so all errors show.,Opus review of fixes: fork bug, log cap, read cost, abort issue fixed. Checks: 216 tests pass, biome clean, typecheck ok. Pushed 3c1942c2, replied to both threads.,Follow-up: after deploy, run backfill dry run then apply on prod; completed intakes are not re-synced.
- 2026-10-13T20:54:36.8750663+05:00 — Re-requested lead review from abdullahz360 after review fixes.
- 2026-10-14T23:05:10.0064720+05:00 — Task closed as completed: PR 134 verified merged into dev on GitHub on 2026-10-13.
- 2026-12-29T22:26:54.0871163+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Claude's wording:

Fixes from the Frisco ER retest (SDEV-389), plus issues found while testing them.

## Summary of changes

| # | Area | What changed | Why |
|---|---|---|---|
| 1 | Template library → Forms | An edited default form stays **System default** and keeps **Update system fields**. | Publishing a new version dropped the form's default link (`seedSlug`), so it turned "Custom" and lost updates. This is the root cause of the Demographics retest items. |
| 2 | Seeding | Seeding picks the newest live version of a default form. | Versions now share the link. The old lookup took the oldest row, which is the archived one. |
| 3 | Template library → Forms | **Update system fields** asks for confirmation first, in the actions menu and the forms list. | Update replaces the whole form in place. With fix 1, edited forms show Update again, so one click could wipe a clinic's edits. |
| 4 | Edit patient | Employer name, Employer phone, Primary care physician and PCP phone say **"(optional)"**. | Retest item #5: staff could not tell these fields were optional. |
| 5 | Edit patient | Employer name and Primary care physician reject a number-only value ("Enter a name, not a number") when staff change it. | Testing showed a phone number could be typed into a name box. Only edited values are checked, so an old stored value never blocks an unrelated save (review feedback). Blank is still valid. |
| 6 | All optional phone fields | Clearing an optional phone now saves it as empty. | The phone box can't be fully emptied: a cleared field holds "+1", which failed the phone check. Fixed in the shared `optionalPhoneSchema`, so it also covers Add patient, guardian, booking, locations and workspace profile. |
| 7 | Patient record | Phones show as `(453) 466-4565`, not `+14534664565`. Tap-to-call still dials the full number. | Raw stored numbers were hard to read. Uses the shared `formatPhone`, so the format matches the rest of the app. |
| 8 | Existing data | New migration `backfillFormVersionSeedSlugs` restores `seedSlug` on every version of a default form edited before this fix. | Review feedback: without the slug, answers on those versions stopped syncing to the patient record, and prefill, review and the PDF fallback broke (retest #4). It also brings back **Update system fields**. |

## Details

### 1–2. Default form link on publish (`convex/forms.ts`, `convex/seedTemplatePacks.ts`)
- On publish, the new version gets `seedSlug: parentForm.seedSlug`.
- The archived parent **keeps** its slug. Intake sessions stay pinned to the form version they started with. Patient sync, contact/consent prefill and the PDF legacy-demographics fallback read `seedSlug` from that pinned row. Removing it would break intakes still open when a form is republished.
- `seedForms` reads all rows for a slug and prefers the newest non-archived one. If all are archived, it still treats the default as archived by an admin, as before.
- Hardening: the legacy `legalSex` cleanup no longer throws on a clinic-edited schema without `pages` or `elements`.

### 3. Confirm before Update (`intake-template-actions.tsx`, `forms-section.tsx`)
- Dialog: "Replace this form with the latest system default? Any changes your clinic made to it will be lost. The update is live right away."
- Consent updates are unchanged.
- The list dialog stays open if the update fails, like the menu dialog.

### 5–6. Validation
- `editedNumberOnlyNames` (`src/lib/patient-demographics.ts`): an Employer or PCP name changed to a value with no letter is rejected. Accented names (`José`) and names with digits (`Acme Corp 2`) pass. Unchanged stored values are never flagged.
- The dialog's earlier object-level checks now pass `continue: true`, so the name error shows in the same submit as the others.
- `optionalPhoneSchema` treats a bare "+1" as empty and outputs `""`, so the stored value is cleared, not saved as "+1". Partial numbers still fail.

### 8. Backfill (`convex/migrations/backfillFormVersionSeedSlugs.ts`)
- Follows `form.archive` audit entries (`reason: "superseded_by_new_version"`) from every slugged form to **all** later versions, including restored-and-re-edited branches. Sets the slug on each one that lacks it, archived in-between versions too, because sessions pinned to them read it.
- Stops at deleted rows, other orgs, or rows linked to a different default. Idempotent.
- `dryRunBatch` / `applyBatch`, paged by org. Reports `liveSlugConflicts` and `truncatedOrgs`.
- **After merge and deploy:** run the dry run, then apply, on production. Runbook: "Relinking edited default forms" in `docs/technical/developer-guide/deployment.md`.

## Tests
- `convex/templateReferenceLifecycle.test.ts`: publishing keeps `seedSlug` on both rows and seeding picks the live one. This test fails on the old lookup. Custom forms stay without a slug.
- `convex/migrations/backfillFormVersionSeedSlugs.test.ts`: chains, forks, a version that already kept its slug, conflicts, deleted rows, custom lineages, cross-org, paging, idempotency.
- `src/lib/optional-phone-schema.test.ts` and `src/lib/patient-demographics.test.ts`: phone and edited-name cases.
- happy-dom test for the Update confirm flow; source tests for the forms-list dialog, the four labels and the facesheet phone rows.
- Ran locally: targeted `bun test` for forms, seeding, lifecycle, template library, dev seed, patients and phone utils; Biome; typecheck. All pass. No full build or browser run from my side; manual checks were done on the local dev server.

## Known gaps / open questions
- **The backfill does not re-sync intakes already completed** while the slug was missing. Patient sync only runs at submit; a resync would be a separate migration.
- In the Forms **All** tab, an archived old version looks like a second form with the same name. A "Previous version" label could help; not in this PR.
- If someone restores an old version while a newer one is live, both show "System default". Nothing breaks.
- Fax on consent recipient fields is still required. Should it be optional?

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/134?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794487007&installation_model_id=432349&pr_number=134&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F134&signature=b1af2363790fa763563d36fbc6b8ea493b0c877d7c05064c79c99394a2267b60"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->






<!-- engineering-memory:change-description:end -->
