<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-399",
  "title": "Filter UI improvements: shared FilterBar for Patients and Templates",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-399-filter-bar",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-399-filter-bar",
  "claimId": "108d0ec1-62c2-4d34-a72d-fbdaaaee84d9",
  "startedAt": "2026-10-20T17:58:39.4420102+05:00",
  "updatedAt": "2026-10-20T18:16:12.3845483+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword hits only. No open PR or active task changes the patient list or template library toolbars; #371 edits library item naming, not filtering.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-399: Filter UI improvements: shared FilterBar for Patients and Templates

## Summary
<!-- engineering-memory:summary:start -->
Patients and Templates now share one compact filter bar: tabs with counts, search, Filter chips (Gender on Patients) and a Display menu for layout, order and columns.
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
- Shared FilterBar in components/universal/data/filter-bar with two consumers (Patients, Templates); state stays with each page in the URL.
- Patients Filter ships Gender only, server-side (gender / gender:not); insurance and contact details left out (need joined or untested searches).
- Add Patient moved into the page heading; View, Sort and Columns folded into Display.
- Branch web runs beside the fax stack on :3004 via .tmp/filter-web (Caddy proxy :4314/:8107), :3000 untouched.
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
- 2026-10-20T17:58:39.4420102+05:00 — Task claimed.
- 2026-10-20T18:15:18.9836764+05:00 — Commit 37666c929 on feat/sdev-399-filter-bar: FilterBar, Patients and Templates migrated, e2e specs updated.
- 2026-10-20T18:15:27.5628516+05:00 — Checks: bun test --isolate patients, templates, filter-bar (132 pass); tsc web clean; biome clean on changed files; live browser check on :3004 incl. Medplum gender:not semantics (AND-ed, includes missing).
- 2026-10-20T18:15:36.7848415+05:00 — Codex deep review found 2 real issues (selection during filter load, stale search e2e step); both fixed.
- 2026-10-20T18:15:40.9039415+05:00 — E2E specs not run; CI runs them.
- 2026-10-20T18:16:12.3845483+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-399-before.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
