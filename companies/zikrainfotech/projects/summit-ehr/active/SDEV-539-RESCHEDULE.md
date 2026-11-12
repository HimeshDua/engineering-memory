<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-RESCHEDULE",
  "title": "Reschedule and staff booking confirmation on the shared visit card",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-reschedule-confirmation",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-reschedule-planned",
  "claimId": "67d18243-563f-4153-9082-57ca4ef8c867",
  "startedAt": "2026-11-12T20:45:47.8627588+05:00",
  "updatedAt": "2026-11-12T20:52:15.8950983+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Separate change in the shared SDEV-539 worktree; follows #760 feedback on the old booking form's confirmation",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-539-RESCHEDULE: Reschedule and staff booking confirmation on the shared visit card

## Summary
<!-- engineering-memory:summary:start -->
Staff, portal and reschedule bookings now end on one clean confirmation: the visit card the patient booker uses, a check beside the heading, and the old time written plainly.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The booking form's done step repeated every detail beside the form summary, used the old What/When/Who/Where grid, and printed a reschedule's old start raw (Nov 16, 2026, 6:35:00 PM GMT+5).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
BookingConfirmation used BookedVisit with displayInstant for the former start, and the frame kept the meta column on the done step.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Done step drops the form's meta column (one column, 440/480/520px); the old time stays as a Moved from line since phones fold the form.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. BookingConfirmation rebuilt on the shared VisitSummary with an inline success check and a formatted Moved from line.
2. Former-time fallback formats by the 12/24-hour setting; BookedVisit keeps only the patient review's props.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- scheduling/booking booking-confirmation.tsx, booking-form.tsx, booker-step.ts; refresh.dom fixture.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- web tsc, biome on 4 files; fixtures refresh 23, patient-appointments 10, new-patient 2; booker-frame/step tests 14: all pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T20:45:47.8627588+05:00 — Task claimed.
- 2026-11-12T20:52:15.8950983+05:00 — Committed on fix/sdev-539-reschedule-confirmation; copied into :3000 for review; not pushed, no PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
