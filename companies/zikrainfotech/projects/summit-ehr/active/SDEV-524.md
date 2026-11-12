<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-524",
  "title": "Online booking the Healow and Zocdoc way",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-524-online-booking",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-524-online-booking",
  "claimId": "cc1f1a58-c755-4f68-beb3-bf1deb1fe203",
  "startedAt": "2026-11-11T18:55:43.0282743+05:00",
  "updatedAt": "2026-11-12T14:55:53.9725827+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Public /book patient flow redesign; open matches are other umbrellas (#441, #524) and staff intake review (#443), none edit the public booking page",
  "changeRequest": {
    "provider": "github",
    "id": "730",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/730",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-524-online-booking",
    "title": "SDEV-524: Patient online booking (umbrella, do not merge)",
    "updatedAt": "2026-11-12T09:55:34Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-524: Online booking the Healow and Zocdoc way

## Summary
<!-- engineering-memory:summary:start -->
Patients book from a new clinic page: pick a reason, see providers with their next times, choose a time, then verify and book; new patients also give gender and home address.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Public page now renders a new PatientBooker in place of the staff BookingForm selfBooking mode; dev identity, sessions, cap, appointments and VerifyAgain reused
- Times show only after a reason: availability needs serviceId and visit length; first-available booking dropped, every time belongs to a provider
- Lookup keeps dev's own guardian toggle; the who step asks only new vs returning, to avoid asking twice
- New patients send gender + home address; core publicBookingPatientSchema with all-or-nothing address; no role or permission change
- Portal Tray, Tile, DateTile moved to components/universal/layouts/tray.tsx; care-parts re-exports them
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Booking lock: Change time and Change reason hide while a booking is sending or uncertain
2. A time is used only while it matches the visit, mode and site
3. RegisterForm resubmit keeps the address given before the code
4. A reason nobody takes online lists no providers and shows the clinic phone
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- web: patient-booker model tests 7, details model 4, public-booking DOM fixture 23, nearby scheduling 11, portal care + transport 55, ui-policy 12 - all pass
- core booking-contracts 10 and API public-appointments --isolate 10 pass; tsc web/api/core clean; biome lint + format on edited web files clean; lint:css clean
- Codex gpt-6-astra high review found 4 real issues (lock during uncertain booking, stale slot after place change, address lost via Register, unsupported reason listed providers); all fixed with tests; DOM fixture now 25 pass
- After 0894137cc: public-booking DOM fixture 25/25, booking-details-model + patient-booker-model + org-booking-closed pass; biome on changed files clean; web tsc clean; browser walk desktop + phone booked end to end.
- After 7611a99d3: public-booking DOM fixture 27/27 (2 new), model + closed tests pass, biome and web tsc clean; Codex focused review found 1 real issue (back-paging kept an off-strip day), fixed with a test. Not browser-checked.
- After 214576152: 117 tests pass with bun test --isolate (booker fixtures, appointments, intake, wrapper); biome and web tsc clean; Codex deep review found 2 real issues (lookup inputs remounted on new-patient toggle; appointment dates hidden from screen readers), both fixed. Not browser-checked (user: no containers until asked).
- tsc, biome, ui-policy (12), lint:css, booker tests 39 incl. fixtures 28+9 and cache tests 3; Codex focused review no findings; no browser check
- Browser walk on :3002 side web at 320/375/414/640/1440: no sideways scroll, day tiles 38px at 320, paging inside the month sends only the new day's times search, back to clinic sends none, sticky Continue computed below 640, no console errors; 320px title clipping fixed in a follow-up commit
- tsc, biome, 90 tests incl. kiosk, care, packet start, touch targets, ui-policy; browser: returning patient code check verified (Welcome back, no reload); user's reset traced to side-web rebuild mid-flow
- Sheet/timezone/dialog pass: appointment-card (17), edit-visit, refresh, patient-appointments, public-booking, kiosk, schedule-calendar DOM suites pass; biome, web tsc, ui-policy, lint:css pass; not browser-checked (stack down)
- Browser on :3002 after merging origin/dev (40e09d81b): sheet shows tile, length, zone, provider, place; Esc and outside click close the sheet (also on the cancel step) and the reschedule dialog; timezone list opens in 268 ms with 50 drawn, search finds Asia/Tokyo; no console errors. Phone width not checked
- Phone walk on :3002 at 390 and 320px: no page or sheet overflow, sheet buttons 44px, Esc/outside tap close sheet (cancel step too) and reschedule dialog, timezone list 268-308 ms with 50 drawn; 320px time wrap and small cancel buttons fixed (commit after 40e09d81b); walk bookings cancelled after
- On :3000 at 390px: Northstar logo loads; ZIP 75201 fills Dallas/Texas; picker items 16px/40px, search 16px; both close buttons 44x44; provider menu 40px at 15px; no console errors. Tests: appointment-card, patient-appointments, refresh, public-booking, kiosk, admin clinic create/edit/list (43) pass; tsc, biome, ui-policy pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-11T18:55:43.0282743+05:00 — Task claimed.
- 2026-11-11T19:19:39.4778587+05:00 — Umbrella slice 1 built on feat/sdev-524-online-booking: clinic page, provider page, place, time strip, who step, booked page with paperwork and calendar links; Codex deep review running
- 2026-11-11T19:25:52.1250551+05:00 — Committed dfc31dbb5 on feat/sdev-524-online-booking (not pushed). Next: browser check, restyle identity forms and appointments view, clinic hours need a catalog field, remove BookingForm selfBooking code, then split PRs
- 2026-11-11T19:46:45.8714552+05:00 — Browser walk on a branch web (:3002, seeded Frisco ER): desktop 1440 and phone 390 each booked a new patient end to end with the emailed code; no console errors; taken time dropped from the list.
- 2026-11-11T19:46:52.8032829+05:00 — Commit 0894137cc fixes from the walk: hint above providers, 7-day strip (weekday on phones), short summary date, new patient email asked once and carried after the code, no phone-only card or subtitle.
- 2026-11-11T19:54:57.9481916+05:00 — Commit 7611a99d3: tray-shaped skeletons, catalog error card, nothing-bookable empty state, no false "No open times" after a failed search, 30-day lookahead with next-open-day jump, muted weekday day tiles, phone header Call button, smaller phone titles, "Your visit" bar on phones.
- 2026-11-11T20:15:50.4719771+05:00 — Commit 214576152: identity forms to the approved design (About you fieldsets, names before DOB, Welcome back lookup, Enter the code, On file tray, insurance Picker), appointments restyled to trays + DateTile, shared TimezoneRow, PATIENT_PAGE 44px fields as on intake. Two helpers built identity and appointments; staff BookingForm selfBooking is NOT dead code (patient portal uses it).
- 2026-11-11T21:33:11.2500979+05:00 — Booker speed and phone pass: one month strip search, 60 s availability cache cleared on a taken slot, arrows above the strip, sticky phone Continue, blur layer removed, today weekday off text-primary (ui-policy fix)
- 2026-11-11T22:31:39.7136471+05:00 — Visit type picker beside reason and specialty, More times as filled button, 44px step actions, merged lookup hint, toggle track fix in shared patient-lookup-fields (also intake), read-only timezone row restores kiosk zone; kiosk test updated to providers-first design
- 2026-11-11T22:44:22.8708438+05:00 — Shared field fixes: empty typeable date rests its label inside (data-empty + globals.css), input-group text aligned at 1rem; Summit badge footer on booking pages
- 2026-11-11T22:54:02.7970113+05:00 — 2026-11-11 handoff: the new booking flow is built locally on feat/sdev-524-online-booking (not pushed); it needs more testing tomorrow before any PR.
- 2026-11-11T23:00:01.9629894+05:00 — Calendar DateTile (shared, portal too), visit type icons via PickerCombobox itemIcon, PhoneInput for returning mobile, em dashes removed from patient copy and booking payment labels (commit 98353d287); browser check blocked: :3000 stack stopped 17:56 UTC and rebuilt branch API failed DB startup check
- 2026-11-11T23:09:40.5212528+05:00 — Patient visit sheet rebuilt as the booker summary (date tile, length, zone name, provider specialty, place, reason); timezone lists capped at 50 drawn with likely zones first; booker dialog and patient sheet close on Esc or outside click, guarded
- 2026-11-12T14:20:48.7682043+05:00 — Reschedule panel (shared booking form, staff too, approved): former visit as weekday date and time range, zone shown by name over IANA id, clinic name not repeated; checked on :3002 at 1440 and 390px; new-patient, patient-appointments, refresh, schedule-calendar suites pass
- 2026-11-12T14:42:55.3600724+05:00 — Stack on :3000 now runs this worktree (dev server, no demo mode); :3002 side containers stopped. Booking ZIP fills city and state via shared useZipFill; phone pass: pickers 16px/40px rows, date tile labels 11px, 44px close buttons, reschedule panel 15px with 40px choices
- 2026-11-12T14:47:11.0791362+05:00 — Umbrella branch feat/sdev-524-online-booking pushed to origin at 86f911ed6 (16 commits over dev); no PR yet
- 2026-11-12T14:55:53.9725827+05:00 — Umbrella PR 730 opened against dev (do not merge); split PRs to follow
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Patients can now book a visit from the clinic's public page in a booker built for them. Until now `/book` reused the staff booking form. This is the umbrella branch for reviewing the whole change in one diff. **Do not merge.** Smaller PRs split from it will merge.

Ticket: SDEV-524

## What changed for patients

- **Clinic page** (`/book/[orgSlug]` and provider pages): the patient picks a reason, a specialty and a visit type (in person or telehealth). Each provider then shows their soonest times, with "More times" and a soonest-visit row.
- **Time step:** a 7-day strip that pages by week, open times by day, a "look further ahead" link when a week is empty, and the patient's timezone (they can change it). On a phone, Continue stays pinned at the bottom.
- **Who step:** a new or returning patient. Returning patients use dev's lookup and email or SMS code, unchanged.
- **New patient form:** name, date of birth, gender, home address (a full ZIP fills city and state), email, a formatted mobile number, and insurance or "Add insurance later".
- **Confirmation and Your appointments:** date tiles, a visit sheet showing day, time, length, zone name, provider with specialty, place and reason, plus Reschedule and Cancel.
- **Loading, empty and error states**, a phone header, and "Powered by Summit" at the foot of the booking pages.

## What changed in shared code (staff see some of it)

- `Tray`, `Tile` and `DateTile` moved from the portal to `components/universal/layouts/tray.tsx`. The portal uses the same ones.
- `PickerCombobox` gained `itemIcon` and `limit`. Timezone lists draw 50 zones at a time, with the reader's zone and the US zones first. Search still reaches every zone. Opening the old list stalled the page.
- `BookerDialog` always closes on a click outside, still asking first about unsaved choices. The staff calendar and Today already worked this way, so the `closeOnOutsideClick` option is gone.
- The appointment sheet closes on Esc or a click outside during its cancel step too, through the same unsaved guards as the staff card.
- The reschedule panel writes the old visit as "Thu, Nov 12 · 11:50pm – 12:20am" (it used to show seconds and "GMT+5"). It shows the zone by name, and names the clinic once.
- **Phone sizes, below 640px only:** picker lists at 16px with 40px rows and a 16px search field (so iOS does not zoom), date tile labels at 11px, 44px close buttons, and the reschedule panel at 15px with 40px choices.
- The admin console's ZIP fill moved to `components/universal/forms/use-zip-fill.ts`, so booking and the admin clinic forms share it.
- A typed date field with nothing in it keeps its label inside, like a text box.
- Booking payment labels and a few other strings no longer use em dashes.

## API contract

- `publicBookingPatientSchema` in core lets a new patient send a home address, either all of it or none. The API saves it on the Patient through the existing registration mapping. There is no change to API source; a new API test covers saved, absent and partial (400).

## Review notes

- **Times appear only after a reason**, because availability depends on the service. The "first available" shortcut is dropped.
- **Returning-patient matching is dev's** (date of birth plus a contact on file). The session, the three-visit booking cap, retry idempotency and the guardian toggle are reused unchanged.
- **No slot hold:** a taken time clears the cached searches and asks again.
- **Gender, not sex at birth:** dev has no sex-at-birth field yet.
- **The staff `BookingForm` still has its `selfBooking` path**, because the portal's appointments page books through it.
- **Speed:** the booker keeps each open-time search for 60 seconds, so stepping back or revisiting a day costs no new request. A failed search is never kept.
- **Not in this branch:** clinic opening hours (needs a catalog field) and provider languages.

## Split plan

This splits into smaller PRs, each against dev. The order is still to be agreed: time step, new and returning patient with the form and the API contract, confirmation and appointments, then the clinic page and shared UI polish.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797069334&installation_model_id=432349&pr_number=730&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F730&signature=acb775933b3f6181741c1bb8b0ed5a9c89482f98d7e8fdcf1caba02e38f08112"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/730?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
