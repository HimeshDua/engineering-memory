<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-392",
  "title": "Invite pending",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-392-hide-pending-providers",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/fix-sdev-392-hide-pending-providers",
  "claimId": "ccd91c90-58e0-4820-a108-36947279a2cb",
  "startedAt": "2026-10-20T15:30:11.5253002+05:00",
  "updatedAt": "2026-10-20T15:41:53.0344606+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-392 records a requested scheduling-settings visibility change. Related SDEV-381 work already blocks pending invitees from availability setup and booking but deliberately displays their rows. Live staging confirmed the synthetic provider invite is accepted; this is not a seed repair. No product implementation or PR changes are requested in this memory update.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-392: Invite pending

## Summary
<!-- engineering-memory:summary:start -->
SDEV-392 requests hiding pending invitees from organization scheduling settings; investigation is complete and implementation is pending.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Organization scheduling settings display providers with an Invite pending badge. The ticket requests excluding these rows until the invitation is accepted.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The settings UI maps all active provider members, including pending invitees. Existing code intentionally shows the pending badge and blocks availability setup. Booking already excludes pending providers.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Do not wipe organizations or reseed staging. The current staging synthetic provider invitation is accepted; the earlier seed concern was not confirmed as a current defect.
- Hashir Edhi is a separate active provider whose live staging invitation remains pending. The predefined test-persona repair does not accept manually invited users.
- Commit 68061c19f is already included in the staging branch. Synthetic invite cleanup runs through staging auth setup with test accounts, not automatically from merging source.
- For implementation, check how hiding pending providers affects administrators who need to turn off an existing schedule. Preserve authorization and pending-invite booking guards.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/scheduling/settings/settings-workspace.tsx; scheduling DOM fixtures and tests.
- Existing behavior verified in apps/api/src/scheduling/settings.ts, booking-shared.ts, actions/save-provider.ts, and apps/web/src/components/scheduling/reui-calendar-adapter.ts.
- Seed behavior inspected in scripts/seed-medplum.mjs and scripts/setup-staging-auth.mjs. No seed change is indicated.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read-only live staging clinic-scoped membership queries on 2026-10-20 confirmed Member (Provider) Staging Tester is accepted in both fixture clinics; Hashir Edhi is pending in his clinic. Other returned fixture personas were also accepted.
- Confirmed the GitHub staging branch revision matched the local origin/staging reference used to inspect the provider-list rendering.
- 46 focused tests passed across scheduling booking access, settings, calendar adapter, staging auth, and seed behavior. Three additional focused tests passed for invitation status and pending-provider scheduling mutations.
- Scheduling DOM wrapper could not run because @happy-dom/global-registrator is missing. No browser checks, builds, typechecks, or full test suite ran.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-20T15:30:11.5253002+05:00 — Task claimed.
- 2026-10-20T15:30:44.7059262+05:00 — User supplied ticket SDEV-392, title Invite pending, and a before screenshot showing an accepted test provider as Not configured and Hashir Edhi as Invite pending.
- 2026-10-20T15:30:45.5009649+05:00 — Investigation and memory update only. No branch or worktree created, no implementation started, no PR opened, and no staging data changed. Branch and worktree in the task record are planned locations.
- 2026-10-20T15:41:53.0344606+05:00 — Task resumed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned change: hide pending invitees from the scheduling settings provider list while preserving server-side scheduling and booking guards. No code or staging data changed during this investigation.
<!-- engineering-memory:change-description:end -->
