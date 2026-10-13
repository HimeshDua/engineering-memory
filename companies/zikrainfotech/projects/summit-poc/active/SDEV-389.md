<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-389",
  "title": "Frisco ReTest",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-389-frisco-retest",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-389-frisco-retest",
  "claimId": "90a528e4-d4e8-4ac8-b7a7-b9459c40b42a",
  "startedAt": "2026-10-13T16:42:37.3632513+05:00",
  "updatedAt": "2026-10-13T16:59:09.0259460+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 118 is the merged-and-kept SDEV-368 umbrella; this is the new retest follow-up (labels, seedSlug on form versions). PR 99 is unrelated eligibility settings.",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
