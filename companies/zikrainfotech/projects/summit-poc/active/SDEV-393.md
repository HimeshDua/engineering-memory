<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-393",
  "title": "Frisco UI Bug",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-393-frisco-ui-bug",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-393-frisco-ui-bug",
  "claimId": "3fc26b93-a6e2-4cc8-9d7c-fb1047fe1988",
  "startedAt": "2026-10-15T14:26:02.9474785+05:00",
  "updatedAt": "2026-10-15T16:47:03.5946847+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New Frisco ticket SDEV-393: DOB auto-format on ID review, Race/Ethnicity overlap in Edit Patient, and retest item 7. SDEV-389 is merged; earlier records are history.",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
