<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-482",
  "title": "Create a clinic and its first admin in one step, then guide setup with a checklist and a cleaner Settings menu",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-482-admin-console",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-482-admin",
  "claimId": "ba660c35-f54a-4302-8b07-872be60a00f1",
  "startedAt": "2026-11-02T17:20:16.0392688+05:00",
  "updatedAt": "2026-11-06T14:46:46Z",
  "completedAt": "2026-11-06T14:46:46Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs match only on broad words (settings, clinic); none touch the admin console, createClinic or the settings nav grouping",
  "changeRequest": {
    "provider": "github",
    "id": "599",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/599",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-482-admin-11-resend",
    "title": "[11/11] SDEV-482: resend a pending invite",
    "updatedAt": "2026-11-06T14:46:49Z",
    "mergedAt": "2026-11-06T14:46:46Z",
    "closedAt": "2026-11-06T14:46:46Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-482: Create a clinic and its first admin in one step, then guide setup with a checklist and a cleaner Settings menu

## Summary
<!-- engineering-memory:summary:start -->
Summit admins can create a clinic with its first admin in one step, and clinic admins get a Get started checklist; both are merged. The admin console backend is in review as PRs 589 to 599, and its screens wait on a four-PR frontend split.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Create clinic asked for a name only, with no location, timezone or admin. A template failure left a half made clinic and a 502. Organizations sat in the clinic menu, and the Settings order did not match setup. Summit admins had no one place to see every clinic's setup, use and staff.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Create had no ordered, repeatable steps, so a later failure left a half made clinic. The Get started and public link rules lived only in the web app, so the API could not judge a clinic's setup. The API had no reads across clinics for a console.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Create runs as a server-side ordered step list (clinic, location, templates, invite); every step after clinic is idempotent; POST /v1/organizations/:id/setup reruns it for Retry.
- Platform admin console (menu, landing, clinic page, banner, delete) dropped from SDEV-482 at Himesh request; two PRs remain: create flow, then checklist plus settings nav.
- Himesh rejected hash-link menu items; every Settings item now opens its own page (/settings/hours, visit-types, provider-schedules, insurance) by showing chosen sections of the existing workspaces; /settings/scheduling redirects by hash.
- Admin booking chart shows Online, Booked by staff and Walk-in (tag staff bookings and walk-ins from now on); kiosk check-ins are a separate count, since the kiosk never books
- New patients per month come from a new patient+clinic first-check-in table written at check-in from now on (no backfill); built in the visit-stats PR
- Platform admin console and its backend API are back in SDEV-482 scope (supersedes the earlier drop); stays SDEV-482 until Himesh gives a new ticket ID
- Admin patient flow shows 2 stages (Waiting, With provider) plus total visit time; rooming and checkout need new staff actions, a later UI task
- No per-step setup dates; show last setup change from setup-related AuditEvents, which also drives the 7-day stalled rule
- Admin activity shows stored events plus live alerts only; no alert history job
- Clinic is live when all 6 setup steps are done; Live since = first finished visit
- Delete clinic only for incomplete clinics with no patients; archive covers the rest
- Built an isolated side stack (web :3010, api :4319, own database with migrations through 0043) because the shared stack is on dev and is used by other sessions.
- Rejected the agent's staff-tab change: no lines saved and a nested ternary. Kept per-clinic failure behaviour in bookings and overview pending a product decision.
- PR 575 review: a resend keeps its requestId; a new id after a lost answer would make a second clinic. The form compares the returned clinic after an unanswered send and says the first version was kept.
- PR 575 review: phone type had no home in the clinic profile, so it is a urn:summit:clinic:phone-type extension on the first phone ContactPoint, with DoseSpot's five values; FHIR use has no Primary or Fax. Slug not added: Summit derives and persists it.
- Current scope on 2026-11-06: clinic create and the checklist are merged (575, 576). The console backend is 11 split PRs (589 to 599) with no umbrella. The console frontend follows as four linear PRs. Umbrella 574 stays open for review only.
- Frontend split plan: [1/4] console shell and shared code, about +1,770/-810, 37 files; [2/4] Dashboard, about +2,930/-7; [3/4] Clinics list, create and edit, about +2,790/-650; [4/4] clinic detail, about +2,240/-0. Each needs the one before. No branches built yet, and sizes are hand-sorted estimates.
- Seed names commit bfafca497 stays out of the four frontend PRs and on the admin branch only, so demo data keeps its names and split branches use the old names throughout. Seed data is not removed.
- Evil Charts was trimmed from 4,217 to 1,021 lines in 4 files by dropping parts the console never uses (36d1f2b6d).
- A first admin is found by the email they sign in with, in one lookup. Medplum refuses a second membership for one email in a project, and staff can change a contact email. Someone at another clinic gets this clinic too and keeps the other.
- PR 592 uses the first finished visit, not a saved date, so a clinic at 6 of 6 with no patients can drop back to Setting up. PR 598 treats a failed history read as no claim and flags the list as possibly short.
- PRs 592 and 598 use helper bases feat/sdev-482-admin-base-1-2 and feat/sdev-482-admin-base-4-9, so their diffs show only their own work. Retarget both to dev once their parents merge.
- Frontend split by page into 4 stacked PRs: #620 shell, #621 dashboard, #622 clinics, #623 detail. Base feat/sdev-482-admin-fe-base holds dev plus open backend PRs so each diff is frontend only.
- Seed names commit bfafca497 and the blur trial stay out of the split. Seed data stays on the admin branch for the demo.
- PR 1 keeps nav.ts whole and adds a tiny /admin redirect to Clinics; PR 2 replaces it with the Dashboard.
- Console sign-in and Exit to Summit admin moved from a dropdown onto dev ClinicPicker, which gained optional title and exit props. Tinted clinic mark kept, with dev lazy logo reads.
- Migrations renumbered to 0045 and 0046 after dev 0043 and 0044; dev now carries the same names.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Visits chart collapsed to zero height: the chart container's flex-1 and min-h-0 beat h-56 inside a column flex parent; fixed with flex-none.
2. Codex deep review found six real UI state bugs, all fixed: resumed create hid admin fields, failed health read said Off, short filtered lists lost controls, overview failure loaded forever, template update stayed stale, empty platform loaded forever.
3. Failed setup read left Locations loading forever; two quick submits sent two clinic saves. Both tests shown failing on the old code.
4. First admin lookup moved to the exact sign-in email in one lookup, on PR 591 and the admin branch, so someone who changed their contact email is no longer refused.
5. Three Codex findings fixed: a failed booking read could show a clinic as live (592), overlapping retries could save a stale first admin (594), and a failed history read claimed a stall (598).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Merged with PRs 575 and 576: Create clinic dialog and API, Get started checklist, Settings menu order and its own pages.
- Backend PRs 589 to 599: /v1/admin reads for clinics, overview, staff, activity, bookings, health and attention, the resend-invite route, booking source tags, and two console migrations.
- PR 590 moves Get started and public link rules into packages/core and points the web app at them, so it is the one backend PR that touches the frontend.
- Admin branch feat/sdev-482-admin-console only, in no PR yet: Dashboard, Clinics list, Create and Edit dialogs, clinic page, and the app sidebar for Summit admins.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted checks on the commit tree: biome check on 39 edited files, web and API typecheck, stylelint, 11 test files passing, each run alone. No full suite or build.
- Browser passes on real and synthetic data on the side stack; failure states forced with route mocks. Second opinion: gpt-6-astra high found 6 real issues; fixes rechecked by tests and browser, no second full review.
- Edit dialog: biome check, web typecheck, 6 new hook tests and related test files pass. Codex focused review found one real issue, short-screen overflow, fixed in both dialogs.
- Correction: the earlier edit-dialog entry claimed web typecheck passed, but it failed at db6f038f8 on a late phone-label edit; fixed in c08f0bb65 and the typecheck passed from there.
- Dedupe audit: biome check on 19 files, web and API typecheck, 19 test files each run alone; admin-routes pin passes on old and new app.ts. No browser, build or full suite.
- PR #576 CI follow-up: reproduced the to-fix missing-NPI failure locally. The test added on dev still expected Settings > Clinic while the branch correctly directs users to Insurance. Updated that one expectation and pushed 66157213b. All 20 to-fix tests, targeted Biome, and diff whitespace checks passed. Full CI rerun pending; no full local suite or typecheck run.
- PR #576 validation at 6f3da682d exposed a conversation-rail test flake: fixtures use separate current timestamps, but selected-row assertions assumed input order despite recency sorting. Reproduced deterministically with a newer unselected thread; changed assertions to locate rows by content and verify aria-current plus selected styling. Pushed 1cb0e9cce. All 15 thread-list tests and targeted Biome/whitespace checks passed. No production changes. CI pending.
- PR #576 at 1cb0e9cce: GitHub check passed in 40s and validate passed in 4m55s. Conversation-rail CI fix is green. Monitoring stopped at handoff; no merge performed.
- Review check on 2026-11-06: all 37 of Abdullah's threads read against the code on each PR. 36 are done, and PR 599 comment 1 waits on #578. This was a code read, not a test rerun.
- CI live check: PRs 589 to 597 and 599 pass check and validate. PR 598 validate was cancelled at its Test step after 20 minutes on 7e65737e3, so PR 598 has no full pass on its head.
- Correction: dev was merged into PRs 589 and 592 to 599 at 19:12, so the CI live check above is out of date. Those new heads pass check, and validate is still running on them.
- Frontend split: per-branch typecheck, lint errors and changed test files passed (80, 29, 66, 21 tests); 4/4 tip differs from admin source only in seed files. After the final backend merge only the tip typecheck was rerun. Astra xhigh review running.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-02T17:20:16.0392688+05:00 — Task claimed.
- 2026-11-02T17:21:35.3217914+05:00 — Plan written in .tmp/sdev-482/plan.md; proposed 3 split PRs (console, create API, checklist + settings nav); waiting for go and before screenshots.
- 2026-11-02T17:58:10.1199742+05:00 — Built on the umbrella branch feat/sdev-482-clinic-setup in two commits (create flow, then checklist plus settings nav), split branches feat/sdev-482-1-create and feat/sdev-482-2-checklist.
- 2026-11-02T17:58:12.6223346+05:00 — Codex deep review found 5 issues; fixed 4 (Location missing clinic compartment stamp, retry skipped a failed invite email, checklist used schedules not provider members, failed setup load read as complete); rejected concurrent-retry duplicate Location as low risk behind the dialog guard.
- 2026-11-02T17:58:15.1371858+05:00 — Checks run: API management tests 81 pass, checklist/nav/index/create dialog tests pass, tsc --build clean, biome lint errors-only clean on edited folders. Stack rebuild started on the umbrella worktree.
- 2026-11-02T18:01:10.4208596+05:00 — Stack rebuilt from .worktrees/sdev-482; all containers healthy; new API file and Get started route present in containers; browser flow not yet checked.
- 2026-11-02T18:11:47.1077207+05:00 — Umbrella branch feat/sdev-482-clinic-setup pushed to origin at 87c29dbb2; no PR yet; split branches local only.
- 2026-11-02T18:12:23.3965826+05:00 — Split branches pushed: feat/sdev-482-1-create at 3813ca30e and feat/sdev-482-2-checklist at 26b66cb79; no PRs yet.
- 2026-11-02T18:22:38.7661912+05:00 — Commit 0be83874b on umbrella (3de21a71a on split 2): own pages per menu item; typecheck clean, biome errors-only clean, affected tests pass, all five routes return 200 on the running stack; not pushed yet.
- 2026-11-02T18:33:44.0832656+05:00 — Get started redesigned (layout B): per-item icons tinted by status, open row says exactly what is missing with a named fix button, done rows show what was set; checked live as clinic-admin, sign-in lands on Get started.
- 2026-11-02T21:27:56.5898171+05:00 — Admin console committed on umbrella (9f1e73d9b): Clinics list with setup status, clinic page, in-clinic banner with Exit, platform admins land on Clinics; Codex review found 3 real issues, all fixed; not pushed
- 2026-11-02T22:00:38.4873230+05:00 — Sol 6.1 high agent + read-only reviews: 7 findings, 6 fixed, 1 kept by design (403d7f238); high: first-admin matched by editable profile email, now by account email; not pushed
- 2026-11-02T22:08:01.4754389+05:00 — Umbrella pushed at 403d7f238 (admin console + review fixes); no PR yet
- 2026-11-02T22:58:01.0617065+05:00 — Summit admin Overview at /admin: Live clinics, Setting up, Patients seen last 7 days vs week before, a 4-week patients-seen chart (EvilCharts area), Needs attention and Busiest lists; counts only from new platform-admin GET /v1/clinic-activity (no patient fields); sign-in lands on /admin
- 2026-11-02T23:24:05.0655829+05:00 — Overview committed cbad3b8da (not pushed). Codex Sol review found 3 real issues, all fixed: 1000-visit page cap, UTC vs clinic-local day window, unreadable setups shown as all live
- 2026-11-03T18:45:23.6594299+05:00 — Task resumed.
- 2026-11-03T18:48:34.8283913+05:00 — Planned the platform admin backend API (plan only, no code): /v1/admin read endpoints by page, one cached Encounter scan per clinic, no daily rollups at pilot scale; rooming/checkout needs new staff actions, asked Himesh
- 2026-11-03T19:13:52.6816629+05:00 — Re-verified the admin API plan against code: kiosk never books (check-in only), clinic created date already in the organization-create AuditEvent, new-patients-per-month has no source, intake sent time is Task.authoredOn, SMS settings already audited in notification_audit; rooming/checkout gap confirmed
- 2026-11-03T19:23:31.3731260+05:00 — Admin API plan settled; full plan in .tmp/sdev-482/admin-api-plan.md; next is PR 1 (server setup model + admin/clinics)
- 2026-11-03T20:23:31.7298691+05:00 — Task rebound: Admin console backend umbrella branch feat/sdev-482-admin-console, at Himesh request
- 2026-11-03T20:35:04.8093317+05:00 — Umbrella feat/sdev-482-admin-console (from feat/sdev-482-clinic-setup, old sdev-482 worktree removed after backup to .tmp/from-sdev-482). Slice 1 committed 580a1f036: setup model in core, GET /v1/admin/clinics, create notes first admin + failed step; checks: tsc clean, biome errors-only clean, api management/scheduling/app tests 398 pass, web settings/admin tests 163 pass; not pushed
- 2026-11-03T21:07:42.4429417+05:00 — Slice 2 committed d761ef5d9: /v1/admin/overview (26-week Encounter scan, 2-min cache, telehealth split, medians, live since), first-visit tag on Encounter at open (instead of a Postgres table: same count, no extra plumbing), /v1/clinic-activity removed; checks: tsc clean, biome errors-only clean, management+scheduling+app tests pass
- 2026-11-03T21:23:28.9184115+05:00 — Umbrella commits: 6e7af8bdd staff (staff_sign_ins 0043, /v1/admin/clinics/:id/staff, resend-invite, activeThisWeek, templatesUpdatedAt); 21c88f8e1 health+attention by Sonnet helper (0042 indexes, per-clinic tenant queries, 19 tests) reviewed and cherry-picked; 60086c0f4 routes /v1/admin/health and /attention; f3269b5f1 /v1/admin/clinics/:id/activity + kiosk/portal settings audits
- 2026-11-03T21:23:37.5404788+05:00 — Telehealth toggle not built: derive telehealth on from an active virtual visit type instead (a toggle with no behaviour would mislead); Delete clinic not built yet: open question how to undo the first admin's membership safely
- 2026-11-03T21:32:54.3928042+05:00 — Codex deep review found 3 real medium issues (health timed by created_at, stale setup run could overwrite a retry's note, platform totals dropped unread); all fixed with tests
- 2026-11-03T21:32:59.0261387+05:00 — Booking source tags (staff, walk-in, public-page), kiosk check-in tag, and /v1/admin/bookings (booking mix + intake funnel) merged from helper
- 2026-11-03T21:33:02.6156145+05:00 — Checks: tsc build clean; biome errors-only on edited files; bun test --isolate management, scheduling, kiosk, db manifest: 426 pass, 6 skip, 0 fail
- 2026-11-03T21:36:38.3808744+05:00 — Codex focused review of booking commits: 1 real issue (channels counted by visit date) fixed by stamping Appointment.created and counting by it; 1 rejected (0042 edit is safe, migration is new on this unpushed branch)
- 2026-11-03T22:27:08.5950016+05:00 — Live check on local Medplum via a side API on a copy of summit_app: all 7 admin GET endpoints 200 for platform admin, 403 for clinic admin, no patient fields; staff booking tagged staff with created and counted in this week; warm times 0.2-1 s; walk-in/kiosk/resend not exercised
- 2026-11-03T22:45:45.4836418+05:00 — Efficiency audit (Medplum + Postgres): clinics list read all project members per clinic and unused kiosk catalog/org reads; health and clinics could ask for ~16 DB connections from a pool of 5; attention recomputed clinics+health; session wrote a transaction every call. Fixed in one commit: one member read, one DB connection at a time, 30 s shared reads guarded per route, hourly in-memory sign-in skip
- 2026-11-03T22:51:25.5237104+05:00 — Codex deep review of the efficiency commit found 3 real medium issues (one broken member hid every clinic's staff, slow shared reads expired mid-flight, sign-in throttle used the attempted not kept time); all fixed with tests; sign-in SQL verified on a throwaway Postgres with all migrations
- 2026-11-04T01:21:54.5826416+05:00 — Seed data renamed to realistic fictional names (bfafca497, pushed); local Medplum re-seeded, PR-check leftovers erased with JSON backups in main checkout .tmp/cleanup-backup-20261104-0109
- 2026-11-04T15:38:23.6206843+05:00 — Platform admin console UI built on feat/sdev-482-admin-console (a8485ea35, not pushed): Dashboard, Clinics list, Create clinic dialog, clinic page with five tabs, faxes read.
- 2026-11-04T15:59:31.1857460+05:00 — Added Edit details dialog so a platform admin edits a clinic's basic details from the console; committed locally, web-only, reuses the profile route. Not browser-checked: side stack stopped by request.
- 2026-11-04T16:19:52.9790792+05:00 — Dedupe pass: Sol 6.1 xhigh on web and Sonnet high on API in separate worktrees, Opus audited every diff; 12 commits accepted on the feature branch, not pushed; production code 56 lines smaller.
- 2026-11-04T16:36:58.5371592+05:00 — PR 575 review fixes pushed on feat/sdev-482-1-create at 173d0260a: invite retry with corrected admin, POC phone, type and office email, kept-first-version notice, failureMessage, shared locationResource with the 120 limit; ZIP hook left as the form is not on react-hook-form. Code was in worktree sdev-482-create; record stays bound to sdev-482-admin because the engine refuses a rebind while that worktree exists.
- 2026-11-04T16:37:01.3871614+05:00 — Checks for 173d0260a: tsc core, api, web clean; biome errors-only clean except 3 import-order errors already on the base; bun tests API management, app and scheduling, web clinic create, status update, clinic profile, summit-api, core contracts, stack ui-policy and mira all pass; Medplum validator accepts the phone extension. No browser check and no e2e or integration run.
- 2026-11-04T17:12:43.7381382+05:00 — Console Edit details and Create clinic now build fields from Settings clinic sections and check each field on blur by the save rules; Edit gained ZIP fill (b4eae4cc0, not pushed).
- 2026-11-04T17:12:54.1748676+05:00 — Codex focused review found one real bug (a ZIP answer matching typed values let the next lookup replace them) and one stale-lookup gap for the same ZIP; both fixed with failing-first tests. Close-time invalidation rejected: start clears the form.
- 2026-11-04T17:13:01.0692545+05:00 — Checks run: biome check on edited files, web typecheck, nine targeted test files, all pass. No browser check of the validation.
- 2026-11-04T17:20:24.4082951+05:00 — Split PRs opened: umbrella #574, [1/2] #575 feat/sdev-482-1-create, [2/2] #576 feat/sdev-482-2-checklist; video link added to all three descriptions under My wording.
- 2026-11-04T17:20:43.3131389+05:00 — PR 575 follow-ups at 967cf319d and 331235417: Codex review found a corrected email on Retry added a second admin while the first kept access, and clearing the first phone moved its type to the next phone. Both fixed; Retry now refuses a second first admin and points to Team.
- 2026-11-04T17:21:00.0166483+05:00 — PR 576 review fixes pushed at 8d6d3578e: Patient pages step uses publicBookingStatus with the catalog count through shared use-booking-catalog; only booking finishes setup, kiosk and portal are optional; per-clinic last-seen-complete flag sends Settings links straight to the page and /settings reads nothing; docs updated.
- 2026-11-04T17:21:17.3231541+05:00 — CI: 575 and 576 check and validate pass, both merge cleanly. 575 failed once on the vendor-name rule from a fake error string (reworded) and once on a flaky conversation rail test (passed 5 of 5 locally and on rerun).
- 2026-11-04T17:21:33.2519607+05:00 — Open: replies to Abdullah not posted; umbrella 574 lacks the 575 and 576 review fixes; neither pass checked in a browser; Settings phone type picker waits until 575 merges; one Codex finding on 576 left by decision (refresh runs once per Settings visit, since per-page refresh brings back the reads the reviewer removed).
- 2026-11-04T17:33:48.7919964+05:00 — Merged PR 575 and PR 576 heads into the console branch (28e41465d, 6f1c1daed, 666338127), not pushed. Create keeps the console result screen and gains phone, phone type and office email. One checklist stays in core with PR 576 rules; Summit admins still land on Overview.
- 2026-11-04T17:33:55.8194508+05:00 — Codex focused review of the merge found two real issues, both fixed with failing-first tests: a refused second admin replaced the setup note, and the clinic list could say live with no bookable clinician. Targeted biome, three typechecks and tests pass; no e2e or browser check.
- 2026-11-04T17:44:47.0716878+05:00 — Create no longer shows Phone type; the clinic phone is saved as Primary (5645435dd, not pushed). DoseSpot work should add it to Settings > Clinic and store it in standard FHIR fields. PR 575 still has the picker.
- 2026-11-04T17:48:36.8641316+05:00 — In the console the clinic switcher reads Sign in to clinic and opens the chosen clinic on Schedule, as the console action does; elsewhere it still switches and stays on the page. Targeted checks pass; no browser check, no independent review (small change).
- 2026-11-04T17:50:36.2262255+05:00 — Create progress shows one spinning step with the rest waiting, no status words, and no Retrying button on a first create. Targeted checks pass; no browser check.
- 2026-11-04T18:02:04.1216520+05:00 — Reset password link: the page no longer wipes the link hash on load, so the screen stays up; the address is cleared only after the password is set (953dc1dac). Codex Sol medium review found no issues.
- 2026-11-04T18:02:10.5692100+05:00 — Invite refusal: a Medplum 409 on invite now reads "That email is already in use in Summit. Enter a different email." for Create, Retry and Team (89f20a112). Words name no record, because Team invites must not reveal patient status. Targeted check only, no independent review.
- 2026-11-04T18:29:56.8796123+05:00 — Admin UI feedback: removed the slide-up on load and tab change across the console, static tab underline, removed the All clinics link, header reads Clinic on a clinic page, clinic page skeleton now matches the header, tabs and Overview sections. Checks: biome, web tsc, 5 admin and header test files, ui-policy, lint:css. Not seen in a browser; no independent review (small UI change).
- 2026-11-04T18:49:23.8328629+05:00 — Admin console pages capped at 116rem and centred; clinic tab focus ring drawn inside the tab. Checks: biome, web tsc, ui-policy (first run timed out at 5 s, passed with a longer limit). Not seen in a browser.
- 2026-11-04T18:50:45.3958420+05:00 — Audited every console route: width cap, no slide and skeletons hold on all of them. Dashboard chart skeletons now carry real notes and heights. Checks: biome, web tsc. Not seen in a browser.
- 2026-11-04T18:51:49.4174136+05:00 — Clinic Activity tab tiles: info by default, success for created, warning for archived, small size to match the chart log. Checks: biome, web tsc. Not seen in a browser.
- 2026-11-04T18:52:47.8785368+05:00 — Pushed the four admin UI commits to the branch, head d98ef77cb. Local containers stopped at the user request.
- 2026-11-04T19:06:51.4643594+05:00 — Merged origin/dev (116 commits) into the admin branch as efc39f8d1, nine conflicts resolved; dev eligibility form behaviour ported to the one save bar (service types sent only when changed, order ignored, default hint). Stack started and rebuilt on the merge. Not pushed. Seed not rerun: dev adds a Binary rule for raw eligibility replies.
- 2026-11-04T19:12:21.7233397+05:00 — Simplified admin stat typography: removed dashboard title icons, enlarged figures, and removed duplicate staff percentage and bar. Four targeted tests passed. Browser not checked.
- 2026-11-04T19:17:08.4703351+05:00 — PR feedback pass: #575 pushed 1ad0db320 with invalid peer membership tolerance and Settings phone-type picker; #576 pushed 7cdfbd245 merging current dev with five conflicts resolved while preserving MFA offers and eligibility defaults. Addressed all 12 review threads with replies; extra POC fields deferred with rationale because current admin-console backend has no matching contract. Targeted checks: #575 82 tests plus 12 UI policy tests passed; #576 51 tests passed, eligibility 9 rechecked after fixing optional defaults. Biome passed on edited TS files; no typecheck, full build or browser checks. Sonnet independent review found optional form defaults access; fixed before push. CI still being checked.
- 2026-11-04T19:28:07.5373828+05:00 — PR #575 merged into dev. Resolved resulting #576 test conflict by retaining both section-visibility and phone-type tests; phone-type control merged automatically into the split settings form. Pushed merge 6f3da682d. All 13 focused profile and eligibility tests passed, targeted Biome and whitespace checks passed. CI pending on the new head.
- 2026-11-04T19:55:48.4507316+05:00 — Polished console skeletons, static metric counts, 200ms chart updates, reduced-motion skeleton treatment, responsive tabs and readable setup text. Corrected premature empty and unknown usage states. Codex Astra xhigh audit and independent review completed; findings resolved. Verified 53 admin tests, 12 UI policy tests, targeted Biome and CSS lint, diff check, and browser widths 320/390/1280/1440 including delayed reads, refresh and keyboard chart tabs. App reduced-motion override stopped all 72 skeletons; OS motion preference not emulated. No builds or typecheck. Changes synced into local web container and left uncommitted for visual review.
- 2026-11-04T20:17:33.1107965+05:00 — Merged origin/dev 4b7802b2a into admin console as 3a28feca0. Resolved two conflicts preserving first-admin holder errors plus invalid-peer tolerance, and both profile form tests. Targeted Biome, 99 tests and diff checks passed. Independent Codex review found no issues. make rebuild succeeded; readiness passed for web, API, Medplum, Mailpit and agent runtime. Merge is local and not pushed; working tree clean.
- 2026-11-04T20:35:23.2295447+05:00 — Clinic detail navigation now uses the approved flat row, shorter Services and Setup labels, a blue selected underline, 150 ms color transitions with reduced-motion support, and horizontal overflow on narrow screens. The change is confined to the clinic page. Targeted Biome and 19 existing primitive and UI-policy tests passed; browser appearance was not verified.
- 2026-11-04T20:49:29.0645992+05:00 — Admin sidebar now has a narrower expanded layout, Platform admin identity, quieter search and clearer selected navigation. Home links stay on the admin dashboard in expanded and collapsed states. Staff dimensions remain unchanged. Added a regression test that failed before the routing fix. All 25 targeted sidebar, search, hover and UI-policy tests passed. Independent GPT review found a search focus-ring override; fixed it, then Biome, Stylelint and all 12 UI-policy checks passed. Browser appearance remains unverified. Existing clinic-tab edits were preserved.
- 2026-11-04T21:27:18.2217906+05:00 — Merged dev (#576) into the admin branch. Dev had added the same eligibility behaviour as our earlier port, so the three conflicted settings files now match dev and sameServiceTypes is gone. Biome, web and API typecheck, and eligibility-form, thread-list and to-fix tests passed. Backend split agreed: 11 PRs by product area, parallel from dev, no umbrella PR. Merge not pushed.
- 2026-11-04T21:40:37.4990194+05:00 — Backend split group 1 built locally from dev d366cb49d, one commit each, not pushed: read base (contracts, helpers, answer wrapper, activity route), setup rules copied into core from dev current web rules, first admin fix. First admin tests failed on dev and pass with the fix. Biome lint and format, tsc for core, api and web, and targeted tests passed on each branch. One deep Codex review found no bypass and no lost lines; its medium finding (a member whose contact email differs from their sign-in email is refused) predates the split and is left for the #578 lookup.
- 2026-11-04T21:50:49.7565984+05:00 — Opened backend split PRs 589 (read base), 590 (setup rules) and 591 (first admin) against dev, parallel, no umbrella PR. Group 2 opens from dev once 589 and 590 merge.
- 2026-11-04T22:30:01.6839325+05:00 — Backend split group 2 opened: PRs 592 Clinics, 593 Team, 594 History, 595 Visits, 596 Bookings, 597 Health, 598 Needs attention, 599 Resend. PR 589 gained both console migrations and ADMIN_SHARED_MS.
- 2026-11-04T22:30:08.8151565+05:00 — Codex deep review of group 2 found real issues: stalled audits holding saves, resend sign-in link, retry overwriting the first admin, attention audit search. All fixed with failing tests first. Two findings accepted and stated in PR 592.
- 2026-11-04T22:30:15.5186358+05:00 — Checks: per-branch lint, format, core and API types, targeted tests; web types on Visits only. All eleven branches merged with dev ee7337e68 passed types, lint and 571 tests with 26 skipped. CI pending at handoff. Review fixes are not yet on the admin branch.
- 2026-11-04T22:57:05.5449699+05:00 — Live check 2026-11-04 23:00: clinic setup PRs 575 and 576 merged into dev today; umbrella 574 stays open for review only. Admin backend PRs 589-599 open, 589 and 599 checked green, no review yet; admin frontend stays on feat/sdev-482-admin-console with no PR.
- 2026-11-04T22:57:50.0818631+05:00 — Change-request branch mismatch accepted: Admin backend ships as split PRs 589-599 with no umbrella PR; 599 is the last split, so the task is not treated as merged early; admin branch stays the source.
- 2026-11-04T23:05:12.5753301+05:00 — Astra xhigh audit of PRs 589 to 599 found 13 issues, no high severity. Ten fixed on their PRs with failing tests first where behaviour changed: logo write on a lost race, resend search, overview date axis and shared read, held follow-ups stamped only when confirmed, arrival patient match, guessed attention alerts. Three declined with reasons in the PRs.
- 2026-11-04T23:05:16.1343637+05:00 — Checks after the audit: per-branch lint, format, types and targeted tests, then all eleven branches merged with dev 8fdaaeaa3 passed types, lint and 599 tests with 26 skipped. Astra rechecks found one gap, fixed, and then no findings. CI pending on the new heads. Audit fixes are not yet on the admin branch.
- 2026-11-05T14:16:10.4999257+05:00 — Admin console source branch synced: merged dev 8fdaaeaa3, renumbered its migrations to 0043 and 0044, and brought over the review and audit fixes from PRs 589 to 599; kept its console-only test persona names.
- 2026-11-05T15:28:40.4400100+05:00 — Admin Dashboard redesign in progress on the console branch, uncommitted: tinted canvas, raised panels with a shared panel shadow token, one-sentence brief, key figure ribbon, 8+4 grid, Evil Charts donut and bar; motion held until the user approves.
- 2026-11-05T16:22:08.4819867+05:00 — Admin Dashboard redesign committed and pushed as 742d53e82: raised panels, key figures, takeaway headlines, Evil Charts bar and area visuals, raised sidebar pill.
- 2026-11-05T16:22:13.7005473+05:00 — Codex second opinion on the dashboard found three real issues, all fixed: Brief claimed success on a failed attention read, change direction was silent for screen readers, hidden intake chart took keyboard focus.
- 2026-11-05T18:33:51.7538018+05:00 — Clinics list matched to the artifact and a new dark floating admin sidebar built with Clinics views and a Needs attention count; uncommitted, awaiting review.
- 2026-11-05T18:33:54.4751732+05:00 — Two Astra design review loops with screenshots: real fixes made for table fit, collapsed active state, mobile sheet close, zero-visit wording and a mislabelled usage column; three items rejected with reasons.
- 2026-11-05T19:23:04.0760221+05:00 — Admin sidebar rebuilt as a soft raised panel on one console canvas; clinic detail page rebuilt from the Frisco ER design with a fixed identity card and raised panels. Uncommitted.
- 2026-11-05T20:02:47.2138025+05:00 — Replaced the admin sidebar and header with one floating top bar (direction A); removed sidebar code and signsIn from ClinicSwitcher; clinic page sign-in moved to the bar
- 2026-11-05T20:38:13.1234181+05:00 — Console moved to the clinic app sidebar, always collapsed; clinic page joined into one surface with tinted body; review fixes for phone table, NPI, setup bar, activity grouping, services quiet state
- 2026-11-05T23:00:34.4189392+05:00 — Live check 2026-11-05 23:00: backend split PRs 589-599 all open, green and mergeable, no review yet; umbrella 574 stays open.
- 2026-11-05T23:05:41.4735399+05:00 — Clinic pages and navigation refined, commit db6eafdb5, dev merged at 747ccaf6c and pushed. Astra review found 3 real defects (comma filters, unread services shown as quiet, empty column choice), all fixed.
- 2026-11-06T14:56:49.7266372+05:00 — Merged dev again (invite refusal conflict kept dev wording and exact match), rebuilt web on :3000, clinic switcher now shows a building icon; pushed 6532c8b53.
- 2026-11-06T15:00:23.3878110+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-482-activity-after.png, SDEV-482-edit-details-after.png, SDEV-482-overview-after.png (before shots beside them).
- 2026-11-06T15:04:17.6530914+05:00 — Before and after screenshots from :3003 (old console) and :3000: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-482-clinics-before.png, SDEV-482-clinics-after.png, SDEV-482-edit-before-old-console.png, SDEV-482-edit-details-after.png, SDEV-482-activity-after.png, SDEV-482-overview-after.png. clinics-after shows real names and emails, so keep it out of PRs.
- 2026-11-06T15:16:53.2170574+05:00 — Added admin console before and after screenshots to PR 574 description, First admin names hidden.
- 2026-11-06T15:19:19.5199198+05:00 — Frontend dedupe of the admin console: shared visit goal, day constant and column list, unused exports dropped; pushed.
- 2026-11-06T15:21:47.8494099+05:00 — Merged dev (team deactivation and portal fixes) keeping account email lookup and dev return rules; pushed.
- 2026-11-06T15:34:20.3788798+05:00 — Backend stack 589-599 brought up to date with dev; first admin name added to 592, invite conflict resolved in 591, HealthService dropped in 597; per-branch typecheck and management tests pass; CI pending at push.
- 2026-11-06T18:21:38.7852719+05:00 — Backend PRs #589 to #599: all review comments fixed in code and pushed, every PR green, mergeable and holding dev. Threads not replied to or resolved.
- 2026-11-06T18:21:41.2754114+05:00 — All 11 PRs merged together on dev pass api and core typecheck and 247 targeted tests. Only known conflicts: app.ts, index.ts, admin-routes.test.ts, keep both sides.
- 2026-11-06T18:21:43.8079889+05:00 — Fixes ported to feat/sdev-482-admin-console as one local commit; migration numbers there stay 0043 and 0044 because the local database has them applied.
- 2026-11-06T18:21:46.1534985+05:00 — #599 still emails the same link: calling #578's resendInvitation waits on #578 merging.
- 2026-11-06T18:36:49.4815686+05:00 — Independent Codex review of the backend PR fixes found three real medium issues: a failed booking read could show a clinic as live, a failed history read claimed a stall, and a lost invite race saved a stale first admin. All fixed on #592, #594 and #598; a focused Codex recheck found nothing.
- 2026-11-06T18:36:53.3378641+05:00 — Admin branch feat/sdev-482-admin-console holds the same fixes as local commit 813f9de77, not pushed. Sibling PRs off the read base overlap in app.ts, index.ts and admin-routes.test.ts, so later ones need a small update as earlier ones merge.
- 2026-11-06T18:39:23.1690104+05:00 — Admin branch feat/sdev-482-admin-console pushed at 813f9de77 with the backend review fixes. The progressive blur trial stays uncommitted until the user decides.
- 2026-11-06T19:09:25.7095125+05:00 — Live check: backend PRs 589 to 599 are open and mergeable, nothing is merged and nobody has approved. All 37 review threads still show unresolved because no replies were posted. PR 593 has no review. Umbrella 574 has one open thread about a header chip that is already gone.
- 2026-11-06T19:09:31.3484479+05:00 — PR 598 needs a CI rerun before merge: its validate run was cancelled, and GitHub shows it as failed. PR 599 waits on #578 for resendInvitation.
- 2026-11-06T19:09:38.8759968+05:00 — PRs: umbrella https://github.com/Summit-EHR/summit-ehr/pull/574; merged https://github.com/Summit-EHR/summit-ehr/pull/575 and https://github.com/Summit-EHR/summit-ehr/pull/576; backend https://github.com/Summit-EHR/summit-ehr/pull/589 through https://github.com/Summit-EHR/summit-ehr/pull/599, one number per part from [1/11] to [11/11].
- 2026-11-06T19:09:49.1679009+05:00 — Videos: clinic setup https://docs.google.com/videos/d/12hjcYo5wWkjlu37ThSNtw50qEN8m-QeoKTb9V0hgnS8/play ; parts 1 to 3 https://docs.google.com/videos/d/1HWgwVgw-34JkdmgZ5E739wBL77YD1J9bnCRML1fxMC8/play ; parts 4 to 6 https://docs.google.com/videos/d/165NCmbbVbeM1Ll0DpbnWWuqmIT0ViCd9ihIkuXZn5P8/play ; parts 7 to 11 https://docs.google.com/videos/d/1eLfvJGi9xTpKFY8iic9IdgPztBk3WiLYfWGFfn3AOyc/play
- 2026-11-06T19:09:58.4252261+05:00 — Artifacts in use: backend PR comic, public, https://claude.ai/artifact/9cWXjNt2h2HUvVqjfPvCpD ; chosen A3 Triage https://claude.ai/artifact/G6CGv4uceLKW6fcm5DA4GC ; Admin Dashboard https://claude.ai/artifact/ArMhT9cFSGoGjaPwKNYXha ; Clinics list https://claude.ai/artifact/TaJcSZrN8ETEL2Jm1UH8pV ; Frisco ER clinic page https://claude.ai/artifact/QNSQAxKQaogC6yN7iyggzS and https://claude.ai/artifact/83iV5rx6oFmAxPQexnDhkG
- 2026-11-06T19:10:06.7308226+05:00 — Artifacts explored: clinic header options https://claude.ai/artifact/Tj3oh1mMimfq2eGGBio1XS ; clinic detail directions https://claude.ai/artifact/WXeWX8ufpg5frBYQRHQRXu ; clinic page directions https://claude.ai/artifact/XEyHmATudnts7eArc4pkjD ; Mesa Verde clinic record https://claude.ai/artifact/EmGyL1o6iLuUv8zE5bfQsX ; Juniper Hill clinic chart https://claude.ai/artifact/FSVJu2QYyuGoZJGQai4yuw ; Summit Clinic Detail https://claude.ai/artifact/V4hwKrDtaqxWGKVkxBXELQ
- 2026-11-06T19:10:15.6601762+05:00 — Artifacts for navigation and early rounds: sidebar directions https://claude.ai/artifact/Lps23zf9wFQ983UU67qZMt ; top bar directions https://claude.ai/artifact/QjodzQVn5VYt83Vezdif17 ; left sidebar directions https://claude.ai/artifact/Ga9a34nT7njXbfnzrMeNSy ; Summit Platform Admin https://claude.ai/artifact/Ayuwq41gfXdpGuvRkH7L72 ; Summit Admin Console https://claude.ai/artifact/SL8Dy2JpqMgSZfHfjVKF45 and https://claude.ai/artifact/WDENjRYRU84EkpqXdkFTnc ; Horizon, dropped, https://claude.ai/artifact/6VkkM6iSUXLnA1bMebKbki
- 2026-11-06T19:12:08.1171710+05:00 — Merged dev into the split stack (#589, #592-#599): admin migrations renumbered to 0045 and 0046 after dev took 0044; #596 book.ts keeps dev visit reasons and the booking source tags.
- 2026-11-06T19:13:54.9294297+05:00 — Archive: 48 files now sit under this task in the work-file archive, including both plans, the latest comic, all console prototypes and the week's screenshots. All new entries stay unknown sensitivity.
- 2026-11-06T19:15:11.6889448+05:00 — CI update: the dev merge gave PRs 589 and 592 to 599 new heads, with check green and validate running. PRs 590 and 591 keep their green heads. The PR 598 rerun note above no longer applies, because the new push runs CI again.
- 2026-11-06T19:28:21.4938435+05:00 — Merge update: PRs 589, 590, 591, 593 and 594 merged to dev on 6 Nov. PRs 595, 596, 597 and 599 now conflict with dev. PRs 592 and 598 stay open on stack branches. PR 578 is still open.
- 2026-11-06T19:30:38.9703457+05:00 — #589, #590, #591, #593, #594 merged to dev on 2026-11-06; merged dev into #595-#597, #599 and through base-4-9 into #598, keeping every route on both sides. #592 still targets base-1-2 and conflicts with dev.
- 2026-11-06T19:35:54.7150404+05:00 — Frontend split built locally on feat/sdev-482-admin-fe-1-shell to 4-detail over fe-base; not pushed. Admin branch merged with dev at 39c425933, demo runs from .worktrees/sdev-482-demo.
- 2026-11-06T19:39:10.3937586+05:00 — Frontend split PRs opened: #620 shell, #621 dashboard, #622 clinics, #623 detail, stacked on feat/sdev-482-admin-fe-base. #589, #590, #591, #593, #594 merged to dev by Abdullah.
- 2026-11-06T19:39:59.5259889+05:00 — Chained the remaining split PRs #592 > #595 > #596 > #597 > #598 > #599 so in-order merges cannot conflict; #592 retargeted to dev, Merge order sections updated; simulated in-order merge into dev is clean.
- 2026-11-06T19:46:11.1929919+05:00 — Admin branch merged with dev at 39c425933, local only. Demo mode serves it on :3000 from .worktrees/sdev-482-demo. Backups: .tmp/backups/before-admin-demo-20261106-1919-*. Dropped 2 leftover duplicate indexes so migrations could run.
- 2026-11-06T19:46:17.2703294+05:00 — PR descriptions for #620 to #623 rewritten with context; reused #574 screenshots (synthetic, First admin names hidden). No Dashboard screenshot exists yet, so #621 has none.
- 2026-11-06T19:52:25.0275527+05:00 — CI test failures fixed on #620 to #623: stale initials checks and raw colours in the chart test. Astra xhigh review of the stack finished: 7 medium findings, not yet checked against code or fixed; none in sidebar, picker, access or shared table.
- 2026-11-06T14:46:46Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
- [Watch the walkthrough video for parts 7 to 11](https://docs.google.com/videos/d/1eLfvJGi9xTpKFY8iic9IdgPztBk3WiLYfWGFfn3AOyc/play?usp=sharing)
- [See all 11 PRs in the admin console comic](https://claude.ai/artifact/9cWXjNt2h2HUvVqjfPvCpD)

Part 11 of 11 of the Summit admin console backend, split by product area. No frontend is in this PR.

This adds `POST /v1/admin/clinics/:id/staff/:membershipId/resend-invite`. A Summit admin can email a clinic member their invitation again.

- Only someone still invited to this clinic, who hasn't set a password, is emailed. Anyone else is refused in plain words, including a deactivated member and a member of an archived clinic.
- Each resend is audited as `member-invite-resend`, the code #578 writes, and shows in the clinic's Activity.
- Staging sends no email, so it hands the link back, as the existing invite does.
- `invitationFor` now reads the invite the way Team does: the newest invite, and none if any request was used. Before, a later unused password reset hid the invite, and the person was sent a sign-in link with no password to use.

## Review notes

- `invitationFor` also serves ordinary team invites, so that change is the part most worth reading. It and `invitationStatuses` now share one search, `securityRequests`, so they can't disagree.
- #578 adds its own `resendInvitation` and `POST /v1/invitations/:membershipId/resend` in the same file, so these collide. #578 is open and doesn't merge cleanly yet.
- This resend still emails the same link. Calling #578's `resendInvitation` waits on #578 merging. Once it's in, this PR should become a thin route over that function. Its guard refuses a member of two clinics when one clinic is selected, so that case needs a look then.
- If this merges first, #578 takes the rename and the conflict.

## Merge order

Merge after [10/11]. The six remaining PRs form a chain: [4/11] → [7/11] → [8/11] → [9/11] → [10/11] → [11/11]. This PR's base is the [10/11] branch, so the diff shows only this work, and GitHub moves it to `dev` when that branch is deleted. Merge in this order, with a merge commit, not squash.





<!-- engineering-memory:change-description:end -->
