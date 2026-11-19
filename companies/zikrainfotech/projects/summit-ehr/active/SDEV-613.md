<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-613",
  "title": "Upload patient profile picture",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "dev",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "bc3d1086-3c7e-4690-8af8-acd4fb79eea4",
  "startedAt": "2026-11-19T15:33:37.7268699+05:00",
  "updatedAt": "2026-11-19T17:30:53.0021956+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or branch sets Patient.photo; matches are keyword hits (inbox, booking, release notes) and the merged ID/card photo work, which files DocumentReferences, not the patient's own photo.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-613: Upload patient profile picture

## Summary
<!-- engineering-memory:summary:start -->
Staff will be able to add, replace and remove a patient's photo, and see it where initials show today.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff cannot add a patient's photo anywhere: nothing sets Patient.photo. The chart banner shows one only if it is already on file; lists and the visit header show initials.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Artifact prototype first (user, 2026-11-19); code only when asked.
- Front desk will see and set patient photos (user, 2026-11-19): lift the photo hide/readonly from the front-desk Patient rule from PR 40.
- File upload only; desktop webcam capture is a follow-up (user, 2026-11-19).
- Upload goes through the Summit API: staff roles may create Binary only for their own Practitioner, so the API stores the image with the patient as securityContext, like the clinic logo.
- Medplum 5.1.36 rewrites signed attachment links back to Binary/<id> on update, so Edit patient saves keep the photo intact.
- Planned API: PUT and DELETE /v1/patients/:id/photo; checks clinic and patient as the staff member, raw createBinary with Patient securityContext, then Patient update with If-Match plus an AuditEvent in one transaction; patient expunge must also remove photo Binaries.
- Direction A only (user, 2026-11-19): the chart banner avatar is the photo control; no photo row in Edit patient.
- Patient-side upload kept out of SDEV-613: paperwork selfie recommended as a follow-up reusing the same API save; portal upload deferred (patients' own Patient is read only today).
- Scope (user, 2026-11-19): SDEV-613 is the single ticket for staff upload (A), patient upload in paperwork, and patient upload in the portal. Supersedes the earlier follow-up/deferral split.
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
- 2026-11-19T15:33:37.7268699+05:00 — Task claimed.
- 2026-11-19T15:41:15.8709187+05:00 — Design canvas prototype for review: https://claude.ai/artifact/GpGRiEjVmwd4Lh4Rajsphs (A chart banner avatar, recommended; B Edit patient photo row; shared crop dialog; where photos show). Source in .tmp/sdev-613-canvas.
- 2026-11-19T15:41:20.7726591+05:00 — Before screenshot not taken: starting the local stack was refused by the permission check; the chart banner is unchanged until code lands.
- 2026-11-19T16:13:32.2811531+05:00 — Canvas row 3 added: paperwork photo on the Photo ID step (phone, with crop) and portal Account sheet (self and guardian); staff photo menu shows who added the photo.
- 2026-11-19T17:30:53.0021956+05:00 — Task rebound: Code phase starts in the planned worktree after the prototype phase in the main checkout
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
