<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-373",
  "title": "Schedule appointment card in place of the sheet",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-373-appointment-card",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-373-appointment-card",
  "claimId": "84f821a5-e277-45cd-91f0-85e19dc95a73",
  "startedAt": "2026-10-09T17:17:26.0624004+05:00",
  "updatedAt": "2026-10-09T21:57:16.3191599+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Encounter stack #261-#267 and #276 (shahzebumerzkr) add rows and actions inside the appointment sheet; SDEV-373 only replaces the sheet surface with an anchored card and compacts its layout. Based on dev; expect textual conflicts and agree merge order before merging.",
  "changeRequest": {
    "provider": "github",
    "id": "293",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/293",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-373-appointment-card",
    "title": "Open schedule appointments in a card beside the visit (SDEV-373)",
    "updatedAt": "2026-10-09T16:57:07Z",
    "mergedAt": null,
    "closedAt": null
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
- 2026-10-09T21:57:16.3191599+05:00 — Opened PR #293 to dev; CI pending; merge order with encounter stack to agree; after screenshot still owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording:


Claude's Wording:

## Blueprint milestone

SDEV-373: on the staff schedule, clicking an appointment opens a card beside it instead of a full-height sheet that blurred the calendar. The patient's booking page (`/book`) keeps its sheet, layout and wording unchanged.

**The card**
- Opens beside the clicked visit (a Base UI popover anchored to its chip). The calendar stays sharp and clickable. With no room beside the chip it flips or drops below; on a phone it fits the screen.
- The patient's name leads, with the visit type beneath. A status other than booked shows as a borderless chip and is announced in the card's description.
- When, Provider and Where are icon rows with screen-reader labels. Each thing is said once: no year in the current year, am or pm once, the clinic's zone only for a viewer in another zone, the place without its mode or country.
- The step forward (Check in, Begin visit, Complete visit) spans the footer; the other actions share the row above.
- Patient messages start folded, and polling counts from when they open. Rows line up with the card's icons; a message a newer update replaced reads "Replaced"; reasons leave out the channel their row names; the resend reason opens under its message.

**Confirming a change in the card**
- Cancelling asks for a Reason, beside Back and Cancel appointment; one-line confirmations name the action once and confirm with Confirm.
- A click outside, Escape or Close closes the card through the question's own guard: at once with nothing typed, after "Leave without saving?" with a reason typed, and never while a request is pending. While a question is open, that click never acts on the calendar behind.

**Other behaviour**
- Clicking the open visit keeps its card open; clicking another moves the card there.
- A chip that leaves the page (the month view's overflow list) leaves the card where it was; a visit opened from a link opens near the top of the screen.
- Closing returns focus to the visit unless focus has already moved on, and the card keeps its content while it fades.
- Back from a reschedule left unbooked, the card reopens on Reschedule. The schedule now keeps the visit selected during a reschedule, which fixes an older refocus bug.
- The schedule's booking dialog closes on a click outside, through the same unsaved-choices guard as Escape.

**Shared code** (all new props default to today's behaviour)
- `ui/popover.tsx`: content passes `anchor` and `collisionPadding` to its positioner and `PopoverClose` is exported; header and PROVENANCE row updated.
- `AppointmentDetails` takes `surface="card"` and `anchor`; `AppointmentAction` takes `surface` and `leave`; `BookerDialog` takes `closeOnOutsideClick`.
- `format.ts` gains `streetAddress` and `weekdayDate`; `time-format.ts` gains `shortTimeRange`.

## Verification

- [x] Tests were added first: `apps/web/src/components/scheduling/__tests__/appointment-card.dom.test.tsx` (14 cases: layout and wording, each way to close, the typed-reason guard, reschedule refocus, a detached chip, a linked visit, the announced status, `/book` keeping its sheet) and a booking-dialog outside-click case in `refresh.dom.tsx`. Each behaviour test was run against the code without its fix and failed.
- [x] Narrow tests pass: `bun test` for the appointment-card, public-booking, refresh and schedule-load DOM suites, `tests/stack/ui-policy.test.ts` and `apps/web/src/components/notifications/__tests__/notifications.test.tsx`.
- [x] `bun run typecheck`, root Biome lint on the edited files with `--diagnostic-level=error`, and `bun run lint:css` pass.
- [ ] Fresh `make check` was not run locally; CI runs it.
- [x] Two Opus reviews (behaviour; UI policy and accessibility) of the first version; every real finding was fixed. Later fixes from live testing were checked with the tests above, not re-reviewed.
- [x] No secrets, PHI or production identifiers.
- [x] The popover change has its header and ledger row updated.

## Architecture and security impact

Web only: no API, data or permission changes. The card offers exactly the actions `allowedActions` already permits, and authorization stays on the server.

## Merge order

The open encounter stack #261–#267 and #276 edits `appointment-details.tsx`, `schedule-calendar.tsx`, `appointment-actions.tsx` and `delivery-history.tsx`. Its new rows and buttons (Insurance, Paperwork, Open visit, Mark entered in error, the video link) need to go into the card, or they will show only on `/book`'s sheet. Whichever lands second resolves the conflicts; agree the order before merging.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/293?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794157026&installation_model_id=432349&pr_number=293&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F293&signature=c579be8791abab509054f554f5178a10559dbb2e620da673fc26b0ca18790f58"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
