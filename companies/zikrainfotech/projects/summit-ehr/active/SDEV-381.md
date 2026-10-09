<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-381",
  "title": "Team Member can be on Schedule",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-381-pending-invite-schedule",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-381-pending-invite-schedule",
  "claimId": "19cccbc2-12c0-404f-b4c6-8ae81331cd6d",
  "startedAt": "2026-10-09T17:33:11.2432109+05:00",
  "updatedAt": "2026-10-09T18:09:52.6403335+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Gates scheduling on invite status. #280 (SDEV-379) restyles the same settings provider row but does not change who can be scheduled; #271 is notifications; SDEV-373 is the appointment card UI.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-381: Team Member can be on Schedule

## Summary
<!-- engineering-memory:summary:start -->
Admins can no longer schedule, and nobody can book, a team member who has not accepted their invite; seeded and staging test accounts stop showing a false Invite pending.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A team member whose invite is still pending can be given availability in Scheduling settings and shows as Available, so staff and patients can book a provider who never joined.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Scheduling decides eligibility from role and person type only (member + provider). It never checks invite status, which only the Team page looks up (management/service.ts invitationStatuses).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- User chose block until accepted: a pending member gets no availability and an existing schedule takes no bookings until they accept; admins can still turn it off.,Reuse the Team page invite check (UserSecurityRequest used flag) so Team and Scheduling always agree.,Seed and staging-auth scripts mark their own invite requests used, because Medplum creates one for every new invited user even with a password.
- Pending refusals in save-provider are 409, because the web client rewrites any 403 to a generic no-permission message.
- Patients on the public page get the neutral 409 Provider is no longer eligible for booking; only staff see the invite reason.
- Settings flags each provider invitePending for every reader (reception too); the booking dialog drops them, the calendar filter keeps them so existing appointments stay visible.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. API: invitationPending helper beside the Team page invite check (management/service.ts).
2. API: save-provider refuses to turn on or change a pending member; an unchanged turn-off is still allowed.
3. API: providerMembership throws 409 for a pending provider, so booking refuses them and the catalogs drop them.
4. Web: Scheduling settings shows Invite pending, hides Set availability, and offers only Turn off for an earlier schedule.
5. Seed and staging-auth: acceptSyntheticInvitation marks the synthetic accounts invite requests used.
6. Review round 1: 409 for pending saves, neutral public wording, invitePending on settings providers, booking dialog filter, seed forbidden fallback, docs moved, staging test now exercises the call.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- API: management/service.ts; scheduling/actions/save-provider.ts; scheduling/booking-shared.ts; scheduling/settings.ts.
- Web: scheduling/settings/settings-workspace.tsx; scheduling/contracts.ts. Core: scheduling/messages.ts.
- Scripts and docs: seed-medplum.mjs; setup-staging-auth.mjs; docs/roles-and-administration.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test apps/api tests/scheduling and tests/management: 236 pass.
- bun test apps/web scheduling __tests__: 66 pass; tests/stack seed-medplum and staging-auth: 18 pass.
- biome lint and format on edited files clean; tsc --build clean.
- Live local check: the helper with the super-admin client marked the 5 seeded invites used; the real demo@demo.com invite was untouched.
- After review fixes: API scheduling+management 240 pass; web scheduling 66 + provider-row fixture 8 pass; seed+staging 19 pass; biome lint/format clean; tsc --build clean.
- Live local check: Medplum accepts ProjectMembership search by a comma list of profiles.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-09T17:33:11.2432109+05:00 — Task claimed.
- 2026-10-09T17:33:57.2190546+05:00 — Before screenshot (Team page): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before.png,Before screenshot (Scheduling providers): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before-2.png,Seeded test accounts are created via the Medplum invite endpoint with a password, so each keeps an unused invite request and shows Invite pending although it can log in.
- 2026-10-09T18:09:52.6403335+05:00 — Committed 00222ce34 on fix/sdev-381-pending-invite-schedule (amended after review round 1); second review round running.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
