<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-373",
  "title": "Schedule appointment card in place of the sheet",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-373-appointment-card",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-373-appointment-card",
  "claimId": "84f821a5-e277-45cd-91f0-85e19dc95a73",
  "startedAt": "2026-10-09T17:17:26.0624004+05:00",
  "updatedAt": "2026-10-12T09:35:45Z",
  "completedAt": "2026-10-12T09:35:45Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Encounter stack #261-#267 and #276 (shahzebumerzkr) add rows and actions inside the appointment sheet; SDEV-373 only replaces the sheet surface with an anchored card and compacts its layout. Based on dev; expect textual conflicts and agree merge order before merging.",
  "changeRequest": {
    "provider": "github",
    "id": "293",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/293",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-373-appointment-card",
    "title": "Open schedule appointments in a card beside the visit (SDEV-373)",
    "updatedAt": "2026-10-12T09:35:48Z",
    "mergedAt": "2026-10-12T09:35:45Z",
    "closedAt": "2026-10-12T09:35:45Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-373: Schedule appointment card in place of the sheet

## Summary
<!-- engineering-memory:summary:start -->
Clicking an appointment on the schedule now opens a small card beside it instead of a sheet that blurred the whole calendar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The schedule's appointment sheet blurred the calendar and hid the clicked visit, led with the visit type instead of the patient, left most of its height empty, and put the actions far from the details.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Anchored popover card over a docked side panel: keeps the calendar visible without squeezing the 5-day grid; user approved the mockup (artifact Bb6v9bbuJGifRY4X58JPWz).,Patient booking page (/book) keeps its sheet and layout exactly as before, per the user; only the schedule uses the card.,Card is modal="trap-focus" (calendar clickable, keyboard stays in card) and switches to modal=true while a change is confirmed, so a typed cancel reason cannot be left behind by a calendar click.,Patient messages start closed in the card and the polling window restarts when they are opened.,Did not reformat popover.tsx, delivery-history.tsx or schedule-calendar.tsx: their biome format drift exists on dev and CI runs lint only.
- User rule: the same words in one view is bad UX. Card says each thing once: cancel reason field labelled Reason replaces the visible question (still announced), one-line confirmations use Confirm, Back is the safe choice; /book wording unchanged.
- Kept the trimmed patient-message wording (user choice) but fixed what the review showed lost meaning; kept outside-click close for new bookings (user asked) and added its test.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Card footer groups ending and forward actions so Check in never wraps under Cancel appointment.,Chip anchor keeps the click-time position when the chip leaves the page (month view overflow list).,Schedule keeps the visit selected during a reschedule, so the card reopens focused on Reschedule (pre-existing refocus bug).,Card returns focus to the current visit on close unless focus already moved on; keeps the last visit while it fades; Close disabled while confirming.,Status announced in the card description; Patient messages heading demoted to h3; long titles wrap.
2. Card text trimmed: no year in this year, am/pm once, clinic zone only for a viewer in another zone, place without in-person mode or country, empty messages line without repeating messages.
3. Schedule booking dialog closes on an outside click through the same unsaved-choices guard as Escape (closeOnOutsideClick prop, off for /book).
4. Card polish from live review: borderless status chips, step forward spans the footer, message tabs sized like buttons, card closes mid-question through the guard, open chip keeps its card, message rows trimmed and aligned, resend reason opens under its message.
5. Review round 1 (abdullahz360): shared provider/place lines and rows for sheet and card via MetaRow; one date/address/time helper each; TabsList size and StatusChip bordered options; card asks every form inside it (useUnsaved via UnsavedGuards context); chip found again by appointment id; sheet dead paths removed; Withdrawn and texting-service wording.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/scheduling/calendar/appointment-details.tsx,apps/web/src/components/scheduling/schedule-calendar.tsx,apps/web/src/components/ui/popover.tsx (anchor, collisionPadding, PopoverClose) and PROVENANCE.md,apps/web/src/components/notifications/delivery-history.tsx,Overlap: encounter stack #261-#267 and #276 (shahzebumerzkr) edit appointment-details.tsx and schedule-calendar.tsx; their new rows and buttons must move into the card on rebase.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New appointment-card DOM tests (3) failed before the change and pass after.,public-booking, refresh and schedule-load DOM tests pass; tests/stack/ui-policy.test.ts passes (12).,bun run typecheck passes; biome lint and check clean on edited files; lint:css passes.
- Two Opus reviews (behaviour; UI policy and accessibility): no blockers; all real findings fixed, card-blank fade nit included.,appointment-card DOM tests now 9 (outside press, confirmation guard, reschedule refocus, detached chip, link, status, /book sheet) and pass; related DOM tests, ui-policy, typecheck, biome and lint:css pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-09T17:17:26.0624004+05:00 — Task claimed.
- 2026-10-09T17:31:29.2931415+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-373-before.png,Implemented on feat/sdev-373-appointment-card (local commit, not pushed); Opus review running.
- 2026-10-09T17:50:46.3497155+05:00 — Review fixes amended into one local commit 084a9d074; not pushed; waiting for the after screenshot and the go-ahead to push and open a PR.
- 2026-10-09T18:15:01.8197805+05:00 — Pushed feat/sdev-373-appointment-card (084a9d074, 1 commit on dev); no PR yet; after screenshot still owed.
- 2026-10-09T20:15:29.5638219+05:00 — Merged origin/dev into the branch (7412d54c4) and committed wording plus outside-click fix (24fb761d8); web container runs the branch; push pending.
- 2026-10-09T20:17:14.3557540+05:00 — Pushed 24fb761d8 (wording, outside-click close, dev merge); no PR yet; after screenshot still owed.
- 2026-10-09T21:54:33.8640042+05:00 — Pushed 4fa7379c5 with six live-review fixes; no PR yet; after screenshot still owed.
- 2026-10-09T21:57:16.3191599+05:00 — Opened PR #293 to dev; CI pending; merge order with encounter stack to agree; after screenshot still owed.
- 2026-10-09T22:20:48.4520126+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-373-after.png
- 2026-10-09T22:20:51.1723110+05:00 — Unused-code sweep: nothing left unused by the PR; sheet path stays for /book; deliveryReason un-exported (6cac1a881, pushed to PR #293).
- 2026-10-09T22:33:07.0600704+05:00 — Handed off for lead review: PR #293 open, CI green (check, validate), reviewers requested; after screenshot filed.
- 2026-10-09T22:38:06.5614000+05:00 — Handed off for lead review: PR #293 against dev (head 6cac1a881), CI green (check, validate), merges cleanly. Status stays change_open until the PR merges.
- 2026-10-09T22:51:24.5608921+05:00 — Task resumed.
- 2026-10-09T23:00:20.8616472+05:00 — Review fixes pushed (79f9c28de); replied in all 12 threads; PR description updated below Claude wording; phone touch-scroll check still owed before merge.
- 2026-10-09T23:01:38.4077283+05:00 — Handed off for lead review again after the review fixes: PR #293 against dev (head 79f9c28de), CI green (check, validate), merges cleanly. Status stays change_open until the PR merges.
- 2026-10-12T09:35:45Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording: Removed Sheet of schedule and used modal for it, Now user can easily close the modal by clicking outside of it

<img width="1919" height="1033" alt="image" src="https://github.com/user-attachments/assets/f8f8ccd8-6d20-43ac-a594-2b0559074804" />




https://www.loom.com/share/4f64ed30f1c847b5ac674750df105b28

Claude's Wording:

## Blueprint milestone

SDEV-373: on the staff schedule, clicking an appointment opens a card beside it instead of a full-height sheet that blurred the calendar. The patient's booking page (`/book`) keeps its sheet, layout and wording unchanged.

**The card**
- Opens beside the clicked visit (a Base UI popover anchored to its chip). The calendar stays sharp and clickable. With no room beside the chip it flips or drops below; on a phone it fits the screen.
- The patient's name leads, with the visit type beneath. A status other than booked shows as a borderless chip and is announced in the card's description.
- When, Provider and Where are icon rows with screen-reader labels. Each thing is said once: no year in the current year, am or pm once, the clinic's zone only for a viewer in another zone, the place without its mode or country.
- The step forward (Check in, Begin visit, Complete visit) spans the footer; the other actions share the row above.
- Patient messages start folded, and polling counts from when they open. Rows line up with the card's icons; a message a newer update replaced reads "Replaced" and a withdrawn one "Withdrawn"; reasons leave out the channel their row names; the resend reason opens under its message.

**Confirming a change in the card**
- Cancelling asks for a Reason, beside Back and Cancel appointment; one-line confirmations name the action once and confirm with Confirm.
- A click outside, Escape or Close asks every form in the card first (the question and a resend): it closes at once with nothing typed, asks "Leave without saving?" with a reason typed, and stays open while a request is pending or unconfirmed. While a question is open, that click never acts on the calendar behind.

**Other behaviour**
- Clicking the open visit keeps its card open; clicking another moves the card there.
- A chip a refresh replaces is found again by its appointment id; a chip that leaves the page (the month view's overflow list) leaves the card where it was; a visit opened from a link opens near the top of the screen.
- Closing returns focus to the visit unless focus has already moved on, and the card keeps its content while it fades.
- Back from a reschedule left unbooked, the card reopens on Reschedule. The schedule now keeps the visit selected during a reschedule, which fixes an older refocus bug.
- The schedule's booking dialog, for a new booking or a reschedule, closes on a click outside, through the same unsaved-choices guard as Escape.

**Shared code** (all new props and options default to today's behaviour)
- `ui/popover.tsx`: content passes `anchor` and `collisionPadding` to its positioner and `PopoverClose` is exported. `ui/tabs.tsx`: `TabsList` takes `size="sm"`. Headers and PROVENANCE rows updated.
- `StatusChip` takes `bordered`; `MetaRow` takes `className`; `BookerDialog` takes `closeOnOutsideClick`.
- `AppointmentDetails` takes `surface="card"` and `anchor`; the sheet and the card share one provider line and one set of place lines. `AppointmentAction` takes `surface`.
- `useUnsaved` registers with an `UnsavedGuards` context when a surface provides one, so the card asks every form inside it before closing.
- `formatAddress` takes `{ short }`, `slotTimeRange` takes `{ shareHalf }`, and `weekdayDate(date, today)` adds the year only for another year; message times use intake's `dateTime()`.

<!-- engineering-memory:change-description:end -->
