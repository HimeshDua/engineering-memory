<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-468",
  "title": "Archived organization should not display in the clinic dropdown",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-468-archived-clinic-switcher",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-468-archived-clinic",
  "claimId": "4b4c9240-012e-4f8a-ba90-6ed4f4486e32",
  "startedAt": "2026-10-29T16:45:39.7517333+05:00",
  "updatedAt": "2026-10-29T16:48:07.1350239+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Listed PRs are unrelated umbrellas and dependency bumps; none touch the clinic switcher or archived clinics.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-468: Archived organization should not display in the clinic dropdown

## Summary
<!-- engineering-memory:summary:start -->
Archived clinics no longer appear in the clinic switcher, and a member acting in one is moved to an active clinic.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The switcher listed every assigned clinic, archived ones included, so an archived clinic could still be chosen and opened.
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
- 2026-10-29T16:45:39.7517333+05:00 — Task claimed.
- 2026-10-29T16:48:00.0495402+05:00 — Root cause: clinicOptionsForOrganizations never read Organization.active, and the admin archive action did not refresh the shell's clinic list.
- 2026-10-29T16:48:03.0474611+05:00 — Fix: drop archived clinics (keep all if every clinic is archived), replacementClinic moves the shell off a no-longer-offered clinic, archive announces clinics-changed. Server access to archived clinics unchanged (writes already blocked).
- 2026-10-29T16:48:07.1350239+05:00 — Checks: authenticated-caller test (8 pass, failing-first), typecheck, biome lint+format on edited files. No browser check (stack not started). Commit 18ed72047 on fix/sdev-468-archived-clinic-switcher, not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
