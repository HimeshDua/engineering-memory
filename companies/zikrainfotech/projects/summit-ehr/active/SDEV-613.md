<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-613",
  "title": "Upload patient profile picture",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-613-patient-photo",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-613-patient-photo",
  "claimId": "bc3d1086-3c7e-4690-8af8-acd4fb79eea4",
  "startedAt": "2026-11-19T15:33:37.7268699+05:00",
  "updatedAt": "2026-11-19T15:34:44.4304132+05:00",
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
