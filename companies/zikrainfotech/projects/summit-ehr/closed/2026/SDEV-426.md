<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-426",
  "title": "Add new filters on Patients page",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-426-patient-filters",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-426-patient-filters",
  "claimId": "87a38daf-f244-4688-8e79-bd2ddb041fd4",
  "startedAt": "2026-10-21T19:20:37.8892123+05:00",
  "updatedAt": "2026-10-21T19:43:16.5374761+05:00",
  "completedAt": "2026-10-21T19:43:16.5374761+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket extends the shared filter bar already merged into dev; earlier SDEV-399 review fixes are complete.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-426: Add new filters on Patients page

## Summary
<!-- engineering-memory:summary:start -->
Patients can be filtered by missing contact or birth-date information, inclusive age range, and location, with consistent server-side results for the list and bulk actions.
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
- Verified pinned Medplum 5.1.36 source and local synthetic query counts. Missing address uses a negated indexed address-presence expression because address:missing is interpreted as text by the lookup table. Patient list, export and bulk matching share the same server-side filter builder.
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
- Passed 64 focused regression tests across 13 files, 12 UI policy tests, changed-file Biome checks, CSS lint and diff whitespace validation. Passed 8 live local Medplum integration tests with synthetic fixtures and exact-created-record cleanup. No typecheck, build, browser checks, server startup or full suite was run.
- Independent Sonnet 5.5 review found two navigation regressions, now fixed with failing-then-passing tests: preserve rows during pagination and preserve restored page numbers during filter navigation. Consolidated location metadata and simplified error handling. Export finding rejected because the existing disabled state already prevents invalid-age export. Final affected regression run: 39 tests across 8 files passed; feature-wide targeted run: 45 passed. Reviewer did not inspect new tests; lead inspected and ran them.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-21T19:20:37.8892123+05:00 — Task claimed.
- 2026-10-21T19:39:54.7236109+05:00 — Implemented and committed locally as abff834ef on feat/sdev-426-patient-filters. Feature is ready for permission to push and open a PR against dev. UI after screenshot and browser validation are still outstanding.
- 2026-10-21T19:43:16.5374761+05:00 — Task closed as superseded: User corrected the ticket to SDEV-425 and expanded scope to URL-backed table state across Summit. Existing commit abff834ef is preserved and will be continued under SDEV-425.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Adds patient filters for missing phone, email, address or date of birth; inclusive age ranges; and city, state or ZIP code. Staff apply draft changes together and can remove individual filters or clear them all. A typed filter model and shared Medplum query builder keep list pagination, exports and selected-match actions consistent. Invalid age URLs block requests, and filter changes clear stale selections. Validation: 64 focused regression tests, 12 UI policy tests, 8 local Medplum integration tests, changed-file Biome and CSS lint passed. Typecheck, build and browser validation were not run under the requested execution limits.
<!-- engineering-memory:change-description:end -->
