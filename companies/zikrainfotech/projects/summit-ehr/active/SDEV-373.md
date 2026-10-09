<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-373",
  "title": "Schedule appointment card in place of the sheet",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-373-appointment-card",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-373-appointment-card",
  "claimId": "84f821a5-e277-45cd-91f0-85e19dc95a73",
  "startedAt": "2026-10-09T17:17:26.0624004+05:00",
  "updatedAt": "2026-10-09T21:54:33.8640042+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Encounter stack #261-#267 and #276 (shahzebumerzkr) add rows and actions inside the appointment sheet; SDEV-373 only replaces the sheet surface with an anchored card and compacts its layout. Based on dev; expect textual conflicts and agree merge order before merging.",
  "changeRequest": null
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
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Card footer groups ending and forward actions so Check in never wraps under Cancel appointment.,Chip anchor keeps the click-time position when the chip leaves the page (month view overflow list).,Schedule keeps the visit selected during a reschedule, so the card reopens focused on Reschedule (pre-existing refocus bug).,Card returns focus to the current visit on close unless focus already moved on; keeps the last visit while it fades; Close disabled while confirming.,Status announced in the card description; Patient messages heading demoted to h3; long titles wrap.
2. Card text trimmed: no year in this year, am/pm once, clinic zone only for a viewer in another zone, place without in-person mode or country, empty messages line without repeating messages.
3. Schedule booking dialog closes on an outside click through the same unsaved-choices guard as Escape (closeOnOutsideClick prop, off for /book).
4. Card polish from live review: borderless status chips, step forward spans the footer, message tabs sized like buttons, card closes mid-question through the guard, open chip keeps its card, message rows trimmed and aligned, resend reason opens under its message.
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
AppointmentDetails gains a card surface (anchored Base UI Popover) used by the schedule; the patient booking page keeps the unchanged sheet. Card: patient name title, visit type description, icon rows with sr-only labels, destructive actions left, patient messages folded, modal only while a change is confirmed.
<!-- engineering-memory:change-description:end -->
