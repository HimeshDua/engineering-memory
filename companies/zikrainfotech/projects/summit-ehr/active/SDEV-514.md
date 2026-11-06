<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-514",
  "title": "Clinic Settings and Organization Logos: show staff photos",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-514-staff-photos",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-514-staff-photos",
  "claimId": "f6bc99f0-1df4-4411-8b8e-95b0841b6cf1",
  "startedAt": "2026-11-06T19:06:13.1341763+05:00",
  "updatedAt": "2026-11-06T20:14:24.9223650+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR adds staff photos; matches are keyword hits on provider and logo. PR 579 touches team-table only for staff profiles.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-514: Clinic Settings and Organization Logos: show staff photos

## Summary
<!-- engineering-memory:summary:start -->
Staff now see colleagues' real photos instead of initials across the staff app, and staff with no phone can save their account again.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff photos showed as initials almost everywhere in the staff app, even when the person had uploaded one.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Most staff access policies can read only their own Practitioner, so the browser could not read a colleague's photo. Most avatar components also had no photo input at all.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Photos come from a new clinic-checked API route, not wider access policies, so staff gain no other read access to colleagues' Practitioner records.
- The route uses the scheduling clinic check so a verified platform admin acting in a clinic sees that clinic's photos.
- The reader lives only in the staff shell, so public and patient pages read nothing and keep initials; patient-side photos need their own safe route in a later PR.
- The work is split in three: staff photos here, patient-side pages next, then the Public links move.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added a batched staff photo route and reader, then passed practitioner references through schedule, calendar, team, clinic info, messages and video.
2. Fixed account saving for staff with no phone: the field's fixed +1 prefix was read as a number and failed validation.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- New route /v1/staff-photos; hooks use-staff-photo and use-stored-image (renamed from use-organization-logo); avatars in scheduling, team, messages and video call.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T19:06:13.1341763+05:00 — Task claimed.
- 2026-11-06T20:13:40.0134454+05:00 — Local side stack on port 3002 shows photos in a normal browser through a test-only proxy; the proxy is not part of the product change.
- 2026-11-06T20:13:45.5541128+05:00 — A test portrait stays on the seeded provider account in local Medplum at the user's request.
- 2026-11-06T20:14:20.5786166+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-514-after.png
- 2026-11-06T20:14:24.9223650+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-514-after-2.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
