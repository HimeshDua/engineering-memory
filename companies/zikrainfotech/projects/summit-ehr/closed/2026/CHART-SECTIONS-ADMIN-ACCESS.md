<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "CHART-SECTIONS-ADMIN-ACCESS",
  "title": "Chart sections load for a platform admin in any clinic",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/chart-sections-platform-admin",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/chart-sections-admin-access",
  "claimId": "4f88ebbe-c048-4363-913d-b67650146b71",
  "startedAt": "2026-11-11T22:15:09.2132125+05:00",
  "updatedAt": "2026-11-11T23:05:03.1553250+05:00",
  "completedAt": "2026-11-11T23:05:03.1553250+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Route-guard fix for /v1/clinic-features only; PRs 697/700-704 refactor app.ts mounts but keep the current members-only check for it",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# CHART-SECTIONS-ADMIN-ACCESS: Chart sections load for a platform admin in any clinic

## Summary
<!-- engineering-memory:summary:start -->
A platform admin can now open Chart sections in any clinic; it said the page could not load.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
/v1/clinic-features used the members-only validateActingClinic; other Settings routes use validateManagementClinic.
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
- New app.test case (403 before, 200 after); app + features tests 50 pass; browser 200 for Platform admin; biome/tsc errors in app.ts imports and clinic-setup.ts already on dev.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-11T22:15:09.2132125+05:00 — Task claimed.
- 2026-11-11T22:20:47.9126940+05:00 — Commit bc82e8027 on fix/chart-sections-platform-admin, cherry-picked to the settings umbrella; not pushed. Knock-on: PR 697 route table lists clinic-features as assigned, becomes management.
- 2026-11-11T23:00:13.7155301+05:00 — Shipped inside PR 710 ([1/4] Settings split) with the Chart sections page UI; branch fix/chart-sections-platform-admin kept local, not pushed.
- 2026-11-11T23:05:03.1553250+05:00 — Task closed as superseded: Shipped inside SETTINGS-SPLIT-1, PR 710
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
