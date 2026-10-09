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
  "updatedAt": "2026-10-09T17:37:24.1620822+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Gates scheduling on invite status. #280 (SDEV-379) restyles the same settings provider row but does not change who can be scheduled; #271 is notifications; SDEV-373 is the appointment card UI.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-381: Team Member can be on Schedule

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- 2026-10-09T17:33:11.2432109+05:00 — Task claimed.
- 2026-10-09T17:33:57.2190546+05:00 — Before screenshot (Team page): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before.png,Before screenshot (Scheduling providers): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before-2.png,Seeded test accounts are created via the Medplum invite endpoint with a password, so each keeps an unused invite request and shows Invite pending although it can log in.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
