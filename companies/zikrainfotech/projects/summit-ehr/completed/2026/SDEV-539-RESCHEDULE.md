<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-RESCHEDULE",
  "title": "Reschedule and staff booking confirmation on the shared visit card",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-reschedule-confirmation",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-reschedule-planned",
  "claimId": "67d18243-563f-4153-9082-57ca4ef8c867",
  "startedAt": "2026-11-12T20:45:47.8627588+05:00",
  "updatedAt": "2026-11-12T16:26:40Z",
  "completedAt": "2026-11-12T16:26:40Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Separate change in the shared SDEV-539 worktree; follows #760 feedback on the old booking form's confirmation",
  "changeRequest": {
    "provider": "github",
    "id": "761",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/761",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-reschedule-confirmation",
    "title": "SDEV-539: End every booking on one clean confirmation",
    "updatedAt": "2026-11-12T16:26:43Z",
    "mergedAt": "2026-11-12T16:26:40Z",
    "closedAt": "2026-11-12T16:26:40Z"
  }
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
- CI on PR 761: check and validate both pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T20:45:47.8627588+05:00 — Task claimed.
- 2026-11-12T20:52:15.8950983+05:00 — Committed on fix/sdev-539-reschedule-confirmation; copied into :3000 for review; not pushed, no PR.
- 2026-11-12T20:56:47.7489372+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-RESCHEDULE-before.png
- 2026-11-12T20:56:51.2489419+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-RESCHEDULE-after.png
- 2026-11-12T20:56:54.5726765+05:00 — After screenshot (phone): C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-RESCHEDULE-after-2.png
- 2026-11-12T20:59:13.5447461+05:00 — PR 761 opened into dev; five commits plus one dev merge, not squashed.
- 2026-11-12T21:00:34.6159717+05:00 — CI on PR 761: check passed (1m11s); validate still running.
- 2026-11-12T21:19:06.4487464+05:00 — PR 761 green and waiting for review.
- 2026-11-12T16:26:40Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Booking and rescheduling from the Schedule, the portal and a patient's appointments now end on one clean confirmation, the same visit card the patient booker uses. Part of SDEV-539.

## Issue

Follow-up to #682 and #760. After a reschedule, the confirmation repeated every detail beside the form's own summary, used the old What, When, Who, Where grid, and printed the old start raw: "Nov 16, 2026, 6:35:00 PM GMT+5".

## Screenshots

Before: the form's summary beside a confirmation that repeats it, with the old start printed raw.

<img width="900" alt="Reschedule confirmation before: two panes repeating the visit, old time printed with seconds and GMT offset" src="https://github.com/user-attachments/assets/de5707f7-aa88-470f-b0f3-24772cd24bcb" />

After: one column, the old time struck in red, and the shared visit card.

<img width="900" alt="Reschedule confirmation after: one column, Moved from line with the old time struck in red, visit card" src="https://github.com/user-attachments/assets/8e288661-3269-44e8-a62e-27eba84fe56c" />

After, on a phone.

<img width="360" alt="Reschedule confirmation after on a phone" src="https://github.com/user-attachments/assets/431e15b9-cb22-4775-be1a-31cef5962bde" />

## What changed

- **One column once saved.** The booking form's done step drops the form's summary, which only repeated the confirmation. The Done button and Esc close the dialog, as before.
- **The shared visit card.** `BookingConfirmation` now shows the patient booker's `VisitSummary`: time, provider with photo and specialty, visit type and place. When staff book for a patient, the card reads "Visit for" that patient.
- **The old time, written plainly.** "Moved from" names the old day and times the way the booker writes them, struck in red. The form's Former appointment row gets the same red strike.
- **No icon beside the heading.** The heading says the visit was saved. The patient's "You're booked" page drops its check too, so every booking ends the same way.
- **12 or 24 hour, everywhere.** When the old visit has no stored local time, its time now follows the clinic's time format. It showed "09:00" beside "10:00am" before.

## Review notes

- The done step's width is one column in `booker-step.ts` (440, 480 or 520px by layout). Only the booking form uses the done step.
- The old time stays on the confirmation because on a phone the form above folds to one line without it.
- `BookedVisit` now serves only the patient's review before booking, so its reschedule-only props and `displayInstant` go.
- The branch merges `dev` once to carry #760's booked page, where the check is removed.
- The refresh fixture's reschedule test now checks the "Moved from" line and that no seconds or GMT offset show.
- Open PRs touching these files: the SDEV-524 umbrella #730 and the draft #524, neither of which merges as is.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797091138&installation_model_id=432349&pr_number=761&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F761&signature=a4ca0e13080e05a09603cc226626db2fe65366d9ecdbef5c943d8ad7a9edec30"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/761?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
