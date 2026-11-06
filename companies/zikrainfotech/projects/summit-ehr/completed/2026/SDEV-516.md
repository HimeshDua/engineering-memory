<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-516",
  "title": "Simplify how the New appointment popup opens",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-516-appointment-popup-open",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-516",
  "claimId": "777bc4c2-f30c-44dc-8822-ed569fa71d41",
  "startedAt": "2026-11-06T17:41:58.5316193+05:00",
  "updatedAt": "2026-11-06T14:08:19Z",
  "completedAt": "2026-11-06T14:08:19Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Only PR 608 (SDEV-481) touches booking UI files, in unrelated hunks; this task changes the dialog open animation and height under the calendar",
  "changeRequest": {
    "provider": "github",
    "id": "618",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/618",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-516-appointment-popup-open",
    "title": "SDEV-516: Simplify how the New appointment popup opens",
    "updatedAt": "2026-11-06T14:08:23Z",
    "mergedAt": "2026-11-06T14:08:19Z",
    "closedAt": "2026-11-06T14:08:19Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-516: Simplify how the New appointment popup opens

## Summary
<!-- engineering-memory:summary:start -->
The New appointment popup now opens with the quick shared fade, keeps its height while dates load, and closes without asking until a time is chosen.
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
- Astra xhigh review found one medium issue: an empty month still grows the popup; kept the one-line reservation because more would leave a blank band in the common case.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. BookerFrame skips its own opening in a dialog and BookerDialog keeps the shared fade.
2. AvailableDatePicker uses a flex gap so the hidden loading status adds no margin, and reserveLine keeps the message line free.
3. BookingForm asks before closing only for a chosen time, a picked patient, a new-patient form or typed reason text.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/scheduling/booking: booker-frame, booker-dialog, available-date-picker, booking-form.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted bun tests, ui-policy test, biome lint and apps/web typecheck passed; no browser check, so the open speed, height and Chrome flicker are not confirmed on screen.
- Chromium 156 browser check at 1280 and 1600: popup opens at final size with the shared fade, frame has no filter, step width still animates, height held from choose-a-visit through loading to the no-open-times note, focus returns to New appointment.
- Browser check on the running stack: date only closes without asking; a chosen time asks; targeted tests, lint and typecheck passed after the change.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T17:41:58.5316193+05:00 — Task claimed.
- 2026-11-06T17:45:17.1059440+05:00 — Committed e5640430b on fix/sdev-516-appointment-popup-open; not pushed, awaiting review and a browser check.
- 2026-11-06T18:02:57.5370106+05:00 — PR 618 updated with 32d1925ae; local stack moved to this branch; summit_app backup before db-fix is in the main checkout .tmp/db-backups.
- 2026-11-06T18:33:18.6249275+05:00 — Ready for review: PR 618 open at 32d1925ae, CI check and validate passed; open items are the Chrome flicker check on the user's machine and no independent review of the close prompt commit.
- 2026-11-06T19:06:35.9521966+05:00 — Live check: PR 618 open at 32d1925ae, check and validate green, mergeable, no review yet. The week folder has no before or after shots for this task; two images the user shared are archived under it.
- 2026-11-06T14:08:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The New appointment popup now opens with the same quick fade as our other dialogs, instead of a half-second stretch and blur. It also keeps its height while the available dates load, and it closes without asking until a time is chosen.

## What changed

- `BookerDialog` no longer switches off the shared dialog animation, so the popup uses the 100ms fade every dialog has.
- `BookerFrame` skips its own opening when it sits in a dialog. Width changes between steps stay as they were.
- `AvailableDatePicker` uses a flex gap, so the hidden "Loading available dates" status no longer adds 12px while it is mounted.
- In a dialog, the calendar keeps one line free under the month. A message that arrives with the dates, such as "No open times on…", fills that line and doesn't resize the popup.
- `BookingForm` asks before closing only for a chosen time, a patient someone picked, a new-patient form or typed reason text. A visit, date, location or provider choice alone closes straight away, and so does a popup opened with a patient already filled in.

## Review notes

- **Scope:** the public `/book` page shares `BookerFrame` and keeps its opening animation. Patient portal popups share `BookerDialog`, so they get the new fade and the reserved line too.
- **Trade-off:** the popup is about 32px taller when no message shows. The note can only appear after the dates load, so the space has to be held ahead of time.
- **Height limit:** "No open times this month" with its button, error messages and wrapped text are taller than the reserved line, so the popup can still grow in those rarer cases. Reserving room for them would leave a large blank band in the common case.
- **Back after a time:** picking a time, typing a reason and going Back still asks, because closing would lose the typed text.
- **Width at 1280px:** the three columns don't quite fit there, so the calendar shrinks and the popup loses about 8px on the times step. This was already the case; at 1600px the height holds across every step.
- **Chrome flicker:** cause still unknown, and this change may not fix it. The popup no longer carries the blur, the `will-change` hint or the per-frame resize, and `filter: blur(0px)` no longer stays on it after opening.

<!-- engineering-memory:change-description:end -->
