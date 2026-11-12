<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SETTINGS-CLINIC-SETUP",
  "title": "Settings clinic setup proposal (umbrella)",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/settings-clinic-setup",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/settings-clinic-setup",
  "claimId": "22577e1b-3eb7-46fc-821b-424e56e6f131",
  "startedAt": "2026-11-11T18:34:48.8938394+05:00",
  "updatedAt": "2026-11-12T20:30:56.3678697+05:00",
  "completedAt": "2026-11-12T20:30:56.3678697+05:00",
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "Only completed historical records overlap; this builds the new Settings proposal (Features page, notifications step, services, languages) that no active task covers.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SETTINGS-CLINIC-SETUP: Settings clinic setup proposal (umbrella)

## Summary
<!-- engineering-memory:summary:start -->
Settings got a clearer layout: Chart sections work for platform admins, Your account has a focused two-step dialog, providers see their next 7 days, and failed loads say why with Try again only when it helps.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Build the approved Settings proposal in code on one umbrella branch, then split into PRs later.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- In: Features page hides optional chart sections per clinic (Organization extension); clinic services list shown on booking page; Get started gains Patient notifications step and needs services; new clinics start with notifications on; Languages on Your account; My availability Next 7 days strip; when-sent line per notification; admin Create clinic lists US zones first.
- Out: team roles as checkboxes and NPI self-edit (user said keep roles and permissions); clinic switcher setup progress (needs per-clinic reads for every member); visit-type mode chip (dev already shows mode).
- Languages go through PUT /v1/profile like bio because the self policy keeps Practitioner.communication read-only; no policy change.
- Dropped the Create clinic zone relabel: dev already lists only 7 US zones and zoneName gave worse labels (Mountain Standard time).
- Panel note gives only visits booked; the open hours are already the headline above it.
- User 2026-11-11: no custom backend unless needed; features come from dev; inform and ask. Languages removed (team informed). Features page, clinic services, notifications setup step and notifications-on default taken out (kept on worker branches).
- Layouts on dev features only: Account split kept (identity and role chip kept); Public pages small row change kept; Notifications layout reverted (dev already groups Email and SMS per row; per-row labels repeat words); Visit types already match; Team stays a table pending user decision; floating labels kept (app-wide since fe81629a3).
- Team stays a table; specialty folded under roles (no column of dashes). Wide-gap fix skipped (page capped at max-w-6xl); invite-button labels skipped (repeat words).
- Settings pages turn floating labels off (data-field-labels=above on the Settings layout): labels above compact 28px fields, as the artifact; dialogs keep floating labels.
- Kept dev features the artifact omits: FieldInfo help icons, Team table, Notifications tabs, open-in-new-tab icon, editable packet chips, table pagers, no Published chip.
- User 2026-11-11: Features page stays out; no backend ticket for it.
- Dev merged its own Chart sections page (PR 652, 2026-11-11 19:24) after this branch was cut at 17:02; it replaces the artifact Features page, comes in by merging dev.
- User 2026-11-11: Settings fields back to dev's 40px floating labels; sidebar keeps only the grey fill (no blue icon, no bar); visit types show mode icons.
- Split plan (max 4, each from dev): 1 Chart sections (API access fix + page UI, ~120 lines); 2 Settings shell + Your account (sidebar list, setup card, Get started, two-step dialog, ~990); 3 Scheduling settings (My availability week, visit type icons, Clinic info, skeletons, ~1220, 436 test lines); 4 Settings page states and polish (audit, library, templates, note templates, patient messages, team, kiosk, public pages, notifications, clinic details, ~920).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Features page: urn:summit:chart-section-hidden on Organization, PUT /v1/organizations/:id/chart-sections, chart hides those modules for everyone.
2. Clinic services: urn:summit:clinic-service, PUT /v1/organizations/:id/services, editor on Public pages, list on /book/[orgSlug].
3. Get started: notifications step; public-links step needs a service once booking is live; readClinic reads notifications enabled.
4. New clinic setup step turns on notifications by email only, skipped when a settings row exists, 409 counts as done.
5. Languages on Your account through PUT /v1/profile into Practitioner.communication, kept entries the page does not list; shown on the public provider profile.
6. My availability Next 7 days panel and a when-sent line on each patient notification row.
7. Settings states: per-route scheduling skeletons; Try again on Clinic info, Note templates, Templates, Library, Patient messages, Audit; no false empty or endless loading; house load-error wording; skeletons for Account, Insurance, Kiosk; Team link on empty Provider schedules.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc --noEmit for packages/core, apps/api, apps/web on the merged branch: pass.
- biome lint on 81 changed files: clean; fixed import order only where this branch broke it.
- bun test --isolate on touched tests: core 27 pass, api 266 (1 skip, 0 fail after a merge fix), web 122 pass.
- No browser check; containers were not started.
- Codex deep review (gpt-6-astra high) found 2 real issues in the languages save: omitted field cleared languages, unchanged entries lost extra data; both fixed with failing-first tests.
- After layout merge: tsc apps/web pass, biome lint 22 files clean, 294 web/core tests pass. No second cross-family review for the small UI-only layout commits; the earlier Codex review covered the rest.
- States merge: tsc apps/web pass, biome lint 28 files clean, 409 tests pass across 78 files; each HIGH fix has a test that fails on old code; Codex focused review running.
- Browser check 2026-11-11 on :3000 (umbrella): all changed Settings pages render; 14 pages forced to fail load each say why, offer Try again and recover.
- 553 tests across restyled areas pass; tsc and biome lint clean on edited files.
- Per split branch: typecheck, root Biome on edited files, affected tests and tests/stack; CI green on 710-713; PR 710 merged 2026-11-12, 711-713 open and green at close
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-11T18:34:48.8938394+05:00 — Task claimed.
- 2026-11-11T18:57:50.2480680+05:00 — Three worker branches reviewed and merged into feat/settings-clinic-setup (22 commits, 83 files); Codex deep review running; nothing pushed.
- 2026-11-11T19:09:04.1255903+05:00 — Branch now differs from dev only in the Next 7 days panel and when-sent lines (18 files); tsc core/api/web pass, lint clean, 67 tests pass 1 skip.
- 2026-11-11T19:37:37.9851061+05:00 — Visit types rows now use a mode icon (video for Telehealth, stethoscope for In person, calendar for both); all UI-only artifact items are now built; remaining items need backend or a team decision.
- 2026-11-11T19:40:24.0746448+05:00 — Visit types settings copy renamed from appointment types (page, forms, errors, loading view); section heading screen-reader only since the page title says it; booking, kiosk and marketing copy untouched.
- 2026-11-11T21:17:01.2393895+05:00 — After screenshot (two-step dialog): C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SETTINGS-CLINIC-SETUP-after.png
- 2026-11-11T21:17:05.2935839+05:00 — After screenshot (paused notifications, setup card, brand Get started): C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SETTINGS-CLINIC-SETUP-after-2.png
- 2026-11-11T21:17:09.4417865+05:00 — After screenshot (setup card on Get started): C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SETTINGS-CLINIC-SETUP-after-3.png
- 2026-11-11T22:08:46.8693758+05:00 — Merged origin/dev (128 commits, Chart sections page included) into the umbrella as 571672717; setup card moved under the main menu after dev removed section-nav; web tsc, layout + UI policy tests (111 pass), biome and stylelint clean; migrations 0049-0051 applied on the running stack; not pushed.
- 2026-11-11T22:20:51.7932696+05:00 — Chart sections UI: load failure shows Try again not false rows, a panel per chart group, plain grey tags, short note; 9 page tests + UI policy pass; screenshots checked.
- 2026-11-11T22:39:14.0047047+05:00 — Pushed feat/settings-clinic-setup to origin at ba731ca86 (77 commits over dev); no PR yet.
- 2026-11-11T22:40:45.4069773+05:00 — Needs review: umbrella branch pushed at ba731ca86; waiting for review before the 4-PR split. No PR open yet, so the record stays in_progress until one is opened (then change_open).
- 2026-11-11T22:54:11.2082215+05:00 — 2026-11-11 handoff: user plans to share the clinic setup and Settings PRs today; umbrella is on GitHub at ba731ca86 with no PR yet.
- 2026-11-11T23:00:22.7654818+05:00 — Split PRs opened against dev: 710 [1/4] Chart sections, 711 [2/4] shell + Your account, 712 [3/4] scheduling, 713 [4/4] page polish; each typechecked, linted and tested alone; 13 screenshots in the PR bodies (audit shot left out: real name). Record linked to 713.
- 2026-11-12T14:32:28.9560083+05:00 — Dedupe: setup card uses nav Get started link; Next 7 days uses shared plural helper (PRs 711, 712)
- 2026-11-12T14:32:34.5055781+05:00 — Astra xhigh review found 4 real issues, fixed: two-step dialog closable mid-check, narrow code field (711); clinic-wide bookings read, overnight visits lost (712). Loading strip shows hours as open: deferred
- 2026-11-12T14:35:02.2995816+05:00 — Fixed deferred review item: Next 7 days shows neutral Hours until visits are read (712)
- 2026-11-12T15:46:00.5114938+05:00 — Review round 1 (abdullahz360, 17 threads on 711-713) all fixed and resolved: shared settings LoadError (fax moved to it), shared visit-mode icons, useNow moved to hooks/, Clinic closed vs Day off, no TwoStepSettings remount
- 2026-11-12T20:30:51.8297858+05:00 — CI fix on 713: Library empty state under a failed source, and referral alert from dev given whenSent null after merging dev
- 2026-11-12T20:30:56.3678697+05:00 — Task closed as completed: All 4 split PRs built, reviewed (Astra + abdullahz360 round 1, all threads resolved) and green; 710 merged, 711-713 await merge
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
