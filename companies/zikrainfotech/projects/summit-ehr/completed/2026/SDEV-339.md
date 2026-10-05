<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-339",
  "title": "Public Booking Flow Frontend",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "sdev-339-public-booking-flow-frontend",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\sdev-339-public-booking-flow-frontend",
  "claimId": "09c0ac47-7c7f-4e95-9040-138ccf5ec74f",
  "startedAt": "2026-10-01T19:01:36.2138172+05:00",
  "updatedAt": "2026-10-05T19:51:05.7236802+05:00",
  "completedAt": "2026-10-05T19:51:05.7236802+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct ticket that builds on SDEV-314: branched from origin/sdev-314-scheduling-ui; PRs 186-192 are the SDEV-314 split, not this task; other matches (SDEV-285, PRs 50, 82, 149) are unrelated keyword hits.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-339: Public Booking Flow Frontend

## Summary
<!-- engineering-memory:summary:start -->
Clinic-wide public booking at /book/[orgSlug] (full-page booker: clinician, visit type, date, time, then a summary with Continue disabled until the patient lookup step), anonymous read-only org booking API, a Settings Public links page, and removal of the per-patient tokenised booking link.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Patients need a public booking page per clinic at /book/[orgSlug] where they choose a clinician offering an online-bookable visit type, the visit type, then an open date and time; patient details come in a later step. Staff need one place to find and share the clinic booking and kiosk links. The per-patient tokenised /book link is no longer wanted.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Base is the local sdev-314-scheduling-ui (759a842b), not origin/sdev-314-scheduling-ui (c0540b2b): the local branch is 93 commits ahead and carries migrations 0004-0016 already applied to the local database, so the origin base fails with migration history differs.
- No upstream is set on the new branch so a push cannot land on sdev-314-scheduling-ui; set one when the branch is first pushed.
- Merged origin/dev (477739f2, includes PR 184 patient intake follow-ups with the existing-patient verify step) into the branch; the one conflict kept the branch deletion of the unused useDuplicateTemplate hook, which nothing on dev calls.
- No public slug API existed, so add unauthenticated GET /public/booking/org/:slug/catalog and POST /public/booking/org/:slug/availability/search reusing patientBookingCatalog and searchAvailability, behind the booking rate limiter keyed by slug and IP; booking, calendar, reschedule and cancel stay token-only.
- Online booking is a per-visit-type flag, so a provider is shown when they offer at least one active online-bookable visit type. Scope is steps 1-2 only; patient details and confirmation are a later step. Reuse the existing booker components.
- User decided the per-patient private booking link is not needed now or soon, so it was removed in this task (superseding the problem statement that it stays). Follow-up: a forward migration to drop public.booking_links (and its 0013 index), after which the expunge cleanup and the deletion tests that seed that table go too.
- Page layout changed after review: no clinician cards and no modal; the booker opens full page on /book/[orgSlug] with a required Clinician select at the top of the meta column, the visit list narrowed to what that clinician offers, then date and time. Timezone defaults to the device zone via Intl, with a picker fallback.
- Settings Public links sits first under Overview in the settings nav (scheduling permission). Booking status derives from GET /v1/scheduling/settings (active online-bookable visit type plus an active clinician offering one) and kiosk status from GET /v1/kiosk; no new endpoints.
- Next step after Continue is patient lookup, reusing the PR 160 intake identity logic scoped by org slug: the code is always sent to the typed contact and match status (matched, new, ambiguous) is revealed only after the code verifies, so existence never leaks. New patients are asked whether to register; registration details stay client-side and nothing is written to Medplum until the booking step. Verify issues a hashed 30-minute booking session for the next step.
- Public booking reuses bookAppointment and the intake patient creation (extracted as registerClinicPatient). bookingOperation allows a public context only the book action, only for the patient bound by its verified session, own clinic only. Bookings are tagged booking-source public-page; a session books once and same-key retries return the same appointment.
- After booking the patient sees all their upcoming visits at the clinic (staff-booked included) with book another, reschedule and cancel, restored from the retired link view. The verified session works 30 minutes for that patient; at most 3 upcoming public-page bookings, reschedule and cancel allowed at the cap. Public rule widened to book, reschedule, cancel of own appointments only.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Booking rate limiter hashed every key with bookingTokenHash, which rejects anything but a 43-char token, so the live org route threw Booking link unavailable for every slug; the limiter now sha256-hashes any key (token hashes unchanged) and a unit test covers an org key. Unit tests had passed because they stub the limiter.
2. Removal left four stray closing JSX lines in booking-form.tsx after deleting the patient summary block, breaking the web build; removed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- API: scheduling/public-org-routes.ts (new), patient-booking.ts (resolvePublicBooking only), booking-shared/availability/calendar/booking-transaction/lifecycle/actions/book.ts (publicBooking context, read-only), booking-rate-limit.ts, app.ts, index.ts, routes.ts; deleted patient-routes.ts, booking-tokens.ts, booking-cap.ts; patient deletion actions.
- Web: app/(booking)/book/[orgSlug] and layout metadata (title, description, favicons), scheduling/patient/org-booker.tsx, org-booking-entry.tsx, org-booking.ts, transport.ts orgBookingApi; components/public-links and settings/public-links route; nav.ts; booking-form.tsx patient mode removed; old /book page, link dialog, patient workspace and calendar deleted. Core: patient-booking-contracts keeps only patientAvailabilitySearchSchema.
- Lookup step: apps/api/src/lib/identity-verification.ts (shared with intake), scheduling/booking-identity.ts, booking-session.ts, public-org-routes.ts identity routes, errors.ts RetryLaterError; web booking-identity.tsx, booking-identity-step.ts, visit-summary.tsx, universal/patient/patient-lookup-fields.tsx and patient-gender-field.tsx (shared with intake and registration).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- make rebuild from the new worktree passed: Medplum, Mailpit, API, Web and Agent Runtime all READY; app containers now run from the sdev-339 worktree.
- bun run typecheck clean; biome lint 0 errors (no warnings in changed files); lint:css clean; bun run test:unit 2112 pass, 0 fail, 29 skip. tests/integration not run (needs live Medplum/Postgres).
- Browser (headless Chromium, local stack): /book/northstar-family-medicine desktop and mobile, clinician then visit then date then slot then summary with Continue disabled, clinician switch, unknown and malformed slugs show the unavailable message, no console errors; timezone defaults to device zone for New York, London and Tokyo; Settings Public links shows both links Live, Copy writes the booking URL. Live API: org catalog 200, /public/booking/catalog 404.
- Lookup step: intake identity integration tests 9/9 pass against local Medplum and Postgres after the shared refactor; live browser run with Mailpit codes covers matched (Welcome back), new (register then You are registering as) and code delivery; bun run test:unit 2196 pass, 0 fail; typecheck and lint clean. tests/integration files importing @medplum/core fail to resolve in the integration container on this worktree (pre-existing, also untouched scheduling-settings).
- Booking step: test:unit 2216 pass, 0 fail; typecheck and lint clean. Live: matched patient booked end to end (appointment, slots, audit, retry returned same id, second booking refused). New-patient creation not verified live: the local management client membership pointed at an old AccessPolicy without Patient create; make seed was re-run, then the stack was switched to the sdev-314 worktree by another session before the retest.
- New-patient booking verified live after make rebuild and make seed from sdev-339: lookup, code from Mailpit, registration, Book appointment, You are booked; Medplum has exactly one new Patient d99f5407 and one booked Appointment e5f1fd5e at the chosen time.
- Appointments view: test:unit 2235 pass, 0 fail. Live: with patient A session, cancelling patient B appointment 7bbcab23 returned 404 and it stayed booked; calendar listed only patient A (14 October appointments, matching the database). Browser: book, Your appointments with Just booked highlight, open visit, Cancel with reason, status cancelled in Medplum. Fixed Just booked staying on a cancelled visit.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-01T19:01:36.2138172+05:00 — Task claimed.
- 2026-10-01T19:06:30.2576266+05:00 — Worktree created at .worktrees/sdev-339-public-booking-flow-frontend; aegra submodule initialised; local env and Medplum config files copied from the sdev-314 worktree; sdev-314 compose watch stopped.
- 2026-10-01T19:29:56.3872788+05:00 — Handoff: no code written yet. Agents in the previous session were blocked by the desktop app worktree isolation, so implementation continues in a new session opened on the sdev-339 worktree. Remaining: public slug booking API, /book/[orgSlug] provider and visit-time steps, Settings Public links page.
- 2026-10-01T19:34:39.6378111+05:00 — Task resumed.
- 2026-10-01T20:12:17.2558529+05:00 — Removed the per-patient tokenised booking link (web /book page, link dialog and entry points, patient workspace and calendar, patientApi; API token routes, token store, cap, staff issue/revoke endpoints, patientBooking context; link-only core contracts and tests). Org page /book/[orgSlug] kept; isPatientFacing now means publicBooking. booking_links table left in place (no drop migration); expunge still deletes leftover rows. Typecheck, biome lint, stylelint, API/core/stack (973 pass) and web scheduling/public-links (96 pass) tests green; live API org catalog 200 with 2 providers, /public/booking/catalog 404.
- 2026-10-01T20:21:43.9193993+05:00 — Committed the public booking page, org API, Public links settings and token-link removal as one commit. origin/dev has nothing new beyond 477739f2, so the patient lookup code is not on dev yet; next step is wiring Continue to the lookup once it lands. Follow-up: forward migration dropping public.booking_links.
- 2026-10-01T20:42:54.0354479+05:00 — Merged origin/dev 012a0c90 (PR 164 care checklist) cleanly; typecheck and 832 targeted tests pass. Started the lookup step: API (identity and verify routes under /public/booking/org/:slug, booking session) and web (details, code, matched or register or ambiguous states) in parallel against a fixed contract.
- 2026-10-01T21:23:25.5994442+05:00 — Committed the lookup step as fdc29ab9. Local stack was split after a Docker restart (core services exited 127, three services started from sdev-314); brought it back up with make up from sdev-339. Next: public Book appointment endpoint consuming the booking session (create patient for new, slot claim, rate limits).
- 2026-10-01T22:21:02.8345846+05:00 — Committed 783d54f7 (public Book appointment, direct registration with Gender, blur validation for email and phone, lowercase slug redirect, clinic name in title and previews, Public links live check against the public catalog). Owed: live new-patient booking test once the stack runs from sdev-339; clean up test appointment 2a2439a8 and its 3 slots; forward migration dropping booking_links; decision on open PRs 186 and 192.
- 2026-10-01T22:36:33.9140853+05:00 — Stack rebuilt from sdev-339 (sdev-314 watch stopped, all 10 containers recreated here). Public booking flow complete end to end for existing and new patients. Test data to clean: appointments 2a2439a8 and e5f1fd5e with their slots, Patient d99f5407.
- 2026-10-01T22:57:50.1085019+05:00 — Merged sdev-314-scheduling-ui (6d3475fc: collapsed patient messages on the appointment sheet; 1387519d: its own link removal) as 2984d2db. 31 conflicts resolved: sdev-314 staff/sheet files taken verbatim; kept files the public flow needs that sdev-314 deleted ((booking) layout, booking skeleton, patient-booking-contracts and core export, Failure, rate limiter and its local Redis env). test:unit 2217 pass 0 fail; live: staff sheet shows collapsed Patient messages, new-patient public booking a4102def booked. API needed a restart because compose watch synced mid-merge conflict files. origin/dev unchanged at 012a0c90, already merged.
- 2026-10-01T22:59:21.7432183+05:00 — Pushed sdev-339-public-booking-flow-frontend to origin at 2984d2db with upstream set to origin/sdev-339-public-booking-flow-frontend; no PR opened yet.
- 2026-10-01T23:37:46.2984932+05:00 — Committed 1977c727 (not yet pushed). Test data: booked 25d7ab82 (agent cap test) and a4102def, plus cancelled d5f63f42, 268175c4, 2f2547cb, and earlier 2a2439a8, e5f1fd5e; test patients d99f5407 and later Nadia registrations.
- 2026-10-02T15:20:00.4602403+05:00 — Committed a440e56b: mobile pass for the stacked layout only (full-width booker dialog incl. staff reschedule, readable former time, slot grid with 44px buttons and scroll to times, compact meta from review on, step headings scrolled into view without focus ring on phone, 40px touch areas). Desktop kept identical per user (heading focus ring restored on desktop). test:unit 2236 pass 0 fail. Branch 2 commits ahead of origin, not pushed. Test appointments 7f30e3a5 and 77375c0e added by the browser runs.
- 2026-10-02T15:20:56.2767525+05:00 — Pushed 1977c727 and a440e56b; origin/sdev-339-public-booking-flow-frontend is at a440e56b, in sync. No PR opened yet.
- 2026-10-02T16:08:17.0219197+05:00 — Committed and pushed 00cacf7b: dedupe and test trim scoped to the public booking flow (isOrgSlug in core, single error path and session lookup in API, shared booker pieces and harness in web). 53 files, -944 net lines. test:unit 2214 pass 0 fail; DOM snapshot of 50 states identical to previous code. Browser after-shots not taken: the stack was switched to sdev-314 by another session at 15:44.
- 2026-10-02T18:28:34.5689514+05:00 — Merged origin/dev 0a7a07b1 (SDEV-314 split 186-192, chart visits, kiosk intake 227) as 30e4cd47 and pushed; 82 conflicts resolved with dev as base plus SDEV-339 hunks; kept public-flow files dev deleted; restored regressions (template publish guard, core export, booking Redis env). Security fix: public rate limit now keys on the server-verified client address instead of client X-Forwarded-For. test:unit 2295 pass 0 fail. Also committed earlier: phone redesign pieces (centred clinician list, smooth height), straight-to-appointments after booking, session resume and Your appointments button.
- 2026-10-02T20:09:05.9166434+05:00 — Split into a 6-PR stack from 7621cedc, all CI green: 232 core+shared identity/registration (+TZ test fix), 233 public read API + write guards, 234 identity/session API, 235 booking API, 236 booking page desktop+phone, 237 Settings public links. Branches feat/public-booking-1..6, worktree .worktrees/sdev-339-stack. Next: per-PR redundancy and test trim starting with 232, sharing each with the user when merge-ready.
- 2026-10-02T23:18:41.9137787+05:00 — Resolved all review feedback (abdullahz360) on 232-237, all threads resolved, CI green: registration lock moved into the shared module and Retry-After on intake/kiosk and the registration limit; catalog omits non-bookable providers, 60 s per-clinic cache, photos served from cache via their own route, address-only rate limit, exactly-one-schedule rule; per-address code limit (10/h); public reschedule keeps the visit type and refuses started visits, new-patient booking prechecks before registering; web: sign out, Welcome back only for existing patients, real Retry-After wait; Public links status decided by the public catalog. PR 236 rebuilt on the staff BookingForm (+3625/-243).
- 2026-10-05T19:51:01.6661123+05:00 — Review feedback resolved on PRs 233 (16 KB public body limit), 234 (US-only SMS codes) and 235 (new patient saved in the booking transaction); all six split PRs 232-237 merged into dev on 2026-10-05.
- 2026-10-05T19:51:05.7236802+05:00 — Task closed as completed: All split PRs 232-237 merged into dev
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
