<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-ADD-PATIENT-NUMERIC-MEASUREMENTS-20260831",
  "title": "Restrict add-patient height and weight to numeric values",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/add-patient-numeric-measurements",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix\\add-patient-numeric-measurements",
  "claimId": "10f1877a-3e4b-479f-b65c-31809c72e5ef",
  "startedAt": "2026-08-31T18:42:57.6614542+05:00",
  "updatedAt": "2026-08-31T19:02:41.7939854+05:00",
  "completedAt": "2026-08-31T19:02:41.7939854+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct focused add-patient measurement validation fix; searched active and closed records and found no matching patient height or weight task.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-ADD-PATIENT-NUMERIC-MEASUREMENTS-20260831: Restrict add-patient height and weight to numeric values

## Summary
<!-- engineering-memory:summary:start -->
Implemented numeric-only height and weight handling for the Add Patient dialog with strict decimal validation and focused regression coverage.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Add Patient height and weight controls used inputMode decimal on text inputs, so desktop users could enter letters. Shared validation used Number(value), which also accepted exponent and hexadecimal formats.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
inputMode is only a keyboard hint and does not constrain input type; Number coercion is broader than the product requirement for plain decimal measurements.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Use native number inputs for immediate frontend restriction and retain unit-aware range validation with a strict plain-decimal parser as defense in depth.
- Per user instruction, do not add or edit any file under .changeset for this task.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Set Add Patient height and weight inputs to type number with decimal steps; restricted shared patient measurement parsing to whole-number or decimal strings; added regression tests for valid decimals, letters, unit suffixes, exponent notation, and hexadecimal notation; added a patch changeset.
2. Correction: the temporary changeset file was removed immediately; final work contains no .changeset modification. Strict decimal syntax is applied only by the Add Patient schema, leaving edit-patient and public-booking validation behavior unchanged.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/components/universal/add-patient-dialog.tsx; src/lib/patient-measurements.ts; src/lib/patient-measurements.test.ts; .changeset/calm-patient-measurements.md. Plain decimal measurement validation is shared with edit-patient and public-booking callers.
- Final affected files only: src/components/universal/add-patient-dialog.tsx, src/lib/patient-measurements.ts, and src/lib/patient-measurements.test.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test src/lib/patient-measurements.test.ts src/components/universal/__tests__/patient-identity-schema.test.ts: 14 passed, 0 failed, 22 assertions. bunx biome check on the three touched TypeScript files: passed. git diff --check: passed. Typecheck, build, browser validation, commit, and push were not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-31T18:42:57.6614542+05:00 — Task claimed.
- 2026-08-31T18:50:35.3832935+05:00 — Implementation and focused verification complete in the isolated worktree; changes remain uncommitted for user review.
- 2026-08-31T18:57:34.0062620+05:00 — Task rebound: Branch renamed at user request and worktree temporarily moved for Git-aware record rebinding.
- 2026-08-31T18:58:00.7754877+05:00 — Task rebound: Restored the renamed branch worktree to its requested final path.
- 2026-08-31T19:02:29.8445085+05:00 — Committed as 3f395777 using Himesh with the Himeshz360 noreply email and pushed to origin/fix/add-patient-numeric-measurements; local and remote commit hashes match. No pull request was created; a manual compare link against dev was requested.
- 2026-08-31T19:02:41.7939854+05:00 — Task closed as completed: Implementation verified, committed, and pushed; manual PR creation remains with the user.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
