<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-393",
  "title": "Frisco UI Bug",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-393-frisco-ui-bug",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-393-frisco-ui-bug",
  "claimId": "3fc26b93-a6e2-4cc8-9d7c-fb1047fe1988",
  "startedAt": "2026-10-15T14:26:02.9474785+05:00",
  "updatedAt": "2026-10-15T12:15:08Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New Frisco ticket SDEV-393: DOB auto-format on ID review, Race/Ethnicity overlap in Edit Patient, and retest item 7. SDEV-389 is merged; earlier records are history.",
  "changeRequest": {
    "provider": "github",
    "id": "137",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/137",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-393-frisco-ui-bug",
    "title": "fix(ui): date picker and auto-slash for ID dates; stop Race/Ethnicity overlap (SDEV-393)",
    "updatedAt": "2026-10-15T12:15:08Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-393: Frisco UI Bug

## Summary
<!-- engineering-memory:summary:start -->
Patients typing a date of birth on the Photo ID review now get slashes added automatically, and long Race values no longer overlap Ethnicity in Edit Patient.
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
- 2026-10-15T14:26:02.9474785+05:00 — Task claimed.
- 2026-10-15T14:36:06.1947194+05:00 — Fix 1: formatTypedDate and applyTypedDateFormat in src/lib/date-input-value.ts, applied to dateOfBirth and expirationDate in extraction-review.tsx.,Fix 2: Race and Ethnicity grid uses minmax(0,1fr) columns; trigger is w-full min-w-0 with truncate, because the shared SelectTrigger is w-fit and nowrap.,Item 7: consent-roi release form is done in code, but Frisco was created before that seed and has no default consents; no clinic-side add path exists, so it needs a super-admin re-seed or a new feature.,Checks: date-input-value and race-ethnicity source tests pass, insurance-coverage-state test passes, typecheck and biome clean.
- 2026-10-15T14:36:20.1895126+05:00 — Before screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-393-before.jpg (DOB) and SDEV-393-before-2.jpg (Race and Ethnicity overlap)
- 2026-10-15T16:47:03.5946847+05:00 — Fix 2b: Race/Ethnicity trigger also needs min-w-0, because FormItem is a one-column grid that grows to fit nowrap text; verified in browser at 1280, 640 and 390px.,Fix 3: shared src/components/ui/date-input.tsx (ShadCN date picker with input: Input + Button + Popover + Calendar) for ID review DOB and Expiration; RHF validate rejects impossible dates and future DOB; 44px tap area.,Review fix: middle-of-field edits are no longer reflowed (07/15/19 could become 03/7/1519); parseTypedDate requires year 1900 or later.,Checks: date helper, DateInput happy-dom and race-ethnicity tests pass; typecheck 0 errors; biome clean; Sonnet browser checks passed for overlap, auto-slash, calendar, validation and mobile.
- 2026-10-15T17:15:24.6931070+05:00 — PR 137 opened to dev; CI Checks pass; lead review requested from abdullahz360. Waiting for after screenshots and item 7 decision (re-seed Frisco or add-missing-defaults PR).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Claude's wording:

Fixes two UI bugs from the Frisco ER retest (SDEV-393).

## Summary of changes

| # | Area | What changed | Why |
|---|---|---|---|
| 1 | Patient ID review ("Check your details") | Date of birth and Expiration date add `MM/DD/YYYY` slashes while the patient types: `07151984` → `07/15/1984`. | Frisco: "The date of birth should automatically have slash (/)". These were plain text boxes with no formatting. |
| 2 | Patient ID review | Both date fields have a calendar button (month and year dropdowns). Future days are disabled for date of birth. | Asked for during testing. Typing stays available, because typing a birth date is faster than picking it. |
| 3 | Patient ID review | Continue is blocked with "Enter a real date as MM/DD/YYYY" for impossible dates (`32/32/3232`, `02/30/2020`, years before 1900), and with "Date of Birth can't be in the future". | Testing showed `32/32/3232` was accepted. |
| 4 | Edit patient → Demographics | Race and Ethnicity stay in their own columns; a long value ends with "…". | Frisco: "the Race & Ethnicity's fields overlaps each other". |

## Details

### 1–3. Date fields (`src/components/ui/date-input.tsx`, `src/components/documents/extraction-review.tsx`, `src/lib/date-input-value.ts`)
- New shared `DateInput`: ShadCN's "date picker with input" pattern, built from `Input`, `Button`, `Popover` and `Calendar` (react-day-picker). Works with react-hook-form `register`.
- `ExtractionReview` is shared, so this covers the intake Photo ID step, QR ID entry and booking ID upload.
- Slashes are added only while typing at the end of the field. An edit in the middle stays as typed: reflowing it would shift digits between month, day and year (`07/15/19` → `03/7/1519`, a wrong but valid date). Validation then catches anything that is not a real date.
- Dates are still saved as `MM/DD/YYYY` strings, so the data shape sent on Continue is unchanged.
- The calendar button has a 44px tap area for phones.

### 4. Race and Ethnicity (`edit-patient-dialog.tsx`)
- Cause: the shared ShadCN `SelectTrigger` is `w-fit` and never wraps, and `FormItem` is a one-column grid that grows to fit it. So the long Race value pushed past its column.
- Fix, local to this dialog: `FormItem` and the trigger get `min-w-0`, the trigger gets `w-full` (the repo's usual pattern), and the value truncates. The shared `SelectTrigger` is unchanged, because other screens rely on `w-fit`.

## Testing
- Unit tests for the date helpers: formatting, middle-edit behaviour, real-date parsing.
- happy-dom component test for `DateInput`: typing, calendar button label, picking a day, `maxDate`.
- Source test for the Race/Ethnicity classes.
- `bun run lint` and `bun run typecheck` pass.
- Browser checks on a local dev server:
  - Race/Ethnicity: a 12px gap between the two boxes at 1280px and 640px; stacked at 390px.
  - Date of birth: `07151984` → `07/15/1984`; Backspace works; the calendar fills the field; `32/32/3232` and a 2099 birth date block Continue with the right message; the calendar fits at 390px.
- One independent code review; its one real finding (middle-edit reflow) is fixed in this PR.

## Not in this PR
- Retest item #7 (separate records-release form). The form is already built, but Frisco was set up before it existed, so they have no default consents. It needs a super-admin re-seed of Frisco (checked read-only: safe; it would also add Demographics back to two default packets) or a new "Add missing defaults" action. Tracked separately.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/137?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794657880&installation_model_id=432349&pr_number=137&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F137&signature=bcf17637769516b722371709995e0dd9bf4c3dc95e39491c447ef17804c1c03e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
