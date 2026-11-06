<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-516",
  "title": "Simplify how the New appointment popup opens",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-516-appointment-popup-open",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-516",
  "claimId": "777bc4c2-f30c-44dc-8822-ed569fa71d41",
  "startedAt": "2026-11-06T17:41:58.5316193+05:00",
  "updatedAt": "2026-11-06T17:45:17.1059440+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Only PR 608 (SDEV-481) touches booking UI files, in unrelated hunks; this task changes the dialog open animation and height under the calendar",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-516: Simplify how the New appointment popup opens

## Summary
<!-- engineering-memory:summary:start -->
The New appointment popup now opens with the same quick fade as other dialogs and no longer changes height when dates load.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The popup took about half a second to open because it stretched and blurred, its height jumped when dates loaded, and it flickered in Chrome.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
BookerDialog disabled the shared dialog fade while BookerFrame ran a 0.55s width and blur opening that left filter blur(0px) on the frame; the space under the calendar differed between missing-choice, loading, loaded and note states.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Scoped to surface dialog so the public /book page keeps its opening; patient portal popups share BookerDialog and get the same fade.
- Reserved one line under the calendar in dialogs only, which makes the resting popup about 32px taller, because the note can only appear after dates load.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. BookerFrame skips its own opening in a dialog and BookerDialog keeps the shared fade.
2. AvailableDatePicker uses a flex gap so the hidden loading status adds no margin, and reserveLine keeps the message line free.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/scheduling/booking: booker-frame, booker-dialog, available-date-picker, booking-form.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted bun tests, ui-policy test, biome lint and apps/web typecheck passed; no browser check, so the open speed, height and Chrome flicker are not confirmed on screen.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T17:41:58.5316193+05:00 — Task claimed.
- 2026-11-06T17:45:17.1059440+05:00 — Committed e5640430b on fix/sdev-516-appointment-popup-open; not pushed, awaiting review and a browser check.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
