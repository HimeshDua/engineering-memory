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
  "updatedAt": "2026-11-12T20:56:54.5726765+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Separate change in the shared SDEV-539 worktree; follows #760 feedback on the old booking form's confirmation",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-539-RESCHEDULE: Reschedule and staff booking confirmation on the shared visit card

## Summary
<!-- engineering-memory:summary:start -->
Staff, portal and reschedule bookings end on one clean confirmation: the shared visit card, the old time struck in red, and no repeated summary; the patient booked page drops its check icon to match.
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
- User picked no icon beside confirmation headings (over a solid check); applied to the booked page too, since #760 had merged.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. BookingConfirmation rebuilt on the shared VisitSummary with an inline success check and a formatted Moved from line.
2. Former-time fallback formats by the 12/24-hour setting; BookedVisit keeps only the patient review's props.
3. Old time on the confirmation and the form's Former appointment row gets a red strike line (decoration-destructive), text stays muted.
4. Booked page heading drops the outline check; merged origin/dev into the branch to carry #760's booked page.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- scheduling/booking booking-confirmation.tsx, booking-form.tsx, booker-step.ts; refresh.dom fixture.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- web tsc, biome on 4 files; fixtures refresh 23, patient-appointments 10, new-patient 2; booker-frame/step tests 14: all pass.
- After the icon and strike changes: web tsc, biome, ui-policy; fixtures public-booking 36, refresh 23, patient-appointments 10, new-patient 2: all pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T20:45:47.8627588+05:00 — Task claimed.
- 2026-11-12T20:52:15.8950983+05:00 — Committed on fix/sdev-539-reschedule-confirmation; copied into :3000 for review; not pushed, no PR.
- 2026-11-12T20:56:47.7489372+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-RESCHEDULE-before.png
- 2026-11-12T20:56:51.2489419+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-RESCHEDULE-after.png
- 2026-11-12T20:56:54.5726765+05:00 — After screenshot (phone): C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-RESCHEDULE-after-2.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
