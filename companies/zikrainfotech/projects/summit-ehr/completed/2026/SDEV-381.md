<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-381",
  "title": "Team Member can be on Schedule",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-381-pending-invite-schedule",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-381-pending-invite-schedule",
  "claimId": "19cccbc2-12c0-404f-b4c6-8ae81331cd6d",
  "startedAt": "2026-10-09T17:33:11.2432109+05:00",
  "updatedAt": "2026-10-14T23:05:04.2137381+05:00",
  "completedAt": "2026-10-14T23:05:04.2137381+05:00",
  "fixCount": 12,
  "relatedTaskIds": [],
  "overlapDecision": "Gates scheduling on invite status. #280 (SDEV-379) restyles the same settings provider row but does not change who can be scheduled; #271 is notifications; SDEV-373 is the appointment card UI.",
  "changeRequest": {
    "provider": "github",
    "id": "299",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/299",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "fix/sdev-381-pending-invite-schedule",
    "title": "SDEV-381 umbrella: pending invites off the schedule and /schedule hardening (review only, do not merge)",
    "updatedAt": "2026-10-13T15:39:52Z",
    "mergedAt": null,
    "closedAt": "2026-10-13T15:39:52Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-381: Team Member can be on Schedule

## Summary
<!-- engineering-memory:summary:start -->
Admins can no longer schedule, and nobody can book, a team member who has not accepted their invite; seeded and staging test accounts stop showing a false Invite pending.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A team member whose invite is still pending can be given availability in Scheduling settings and shows as Available, so staff and patients can book a provider who never joined.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Scheduling decides eligibility from role and person type only (member + provider). It never checks invite status, which only the Team page looks up (management/service.ts invitationStatuses).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- User chose block until accepted: a pending member gets no availability and an existing schedule takes no bookings until they accept; admins can still turn it off.,Reuse the Team page invite check (UserSecurityRequest used flag) so Team and Scheduling always agree.,Seed and staging-auth scripts mark their own invite requests used, because Medplum creates one for every new invited user even with a password.
- Pending refusals in save-provider are 409, because the web client rewrites any 403 to a generic no-permission message.
- Patients on the public page get the neutral 409 Provider is no longer eligible for booking; only staff see the invite reason.
- Settings flags each provider invitePending for every reader (reception too); the booking dialog drops them, the calendar filter keeps them so existing appointments stay visible.
- One bookable-provider rule on the web (scheduleCatalog): active, invite accepted, hours set, offering an active type; scheduleSetup reuses it.
- View calendar dismiss only for type/provider gaps, because Team keeps a removed provider future appointments and staff must still move or cancel them.
- User: fix all 9 /schedule gaps on this SDEV-381 branch, one commit per gap; gaps 3, 4 and 8 fixed in shared booking code (also /book, kiosk, patient reschedule) with patient-path tests.
- Known limit kept: a visit in the extra hour of a 25-hour DST day can still fall past the grid 24-hour cap.
- User chose: block role change/deactivation while visits are booked (warn otherwise); keep the centered setup card but fix it; do all fixes on the umbrella branch and split later.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. API: invitationPending helper beside the Team page invite check (management/service.ts).
2. API: save-provider refuses to turn on or change a pending member; an unchanged turn-off is still allowed.
3. API: providerMembership throws 409 for a pending provider, so booking refuses them and the catalogs drop them.
4. Web: Scheduling settings shows Invite pending, hides Set availability, and offers only Turn off for an earlier schedule.
5. Seed and staging-auth: acceptSyntheticInvitation marks the synthetic accounts invite requests used.
6. Review round 1: 409 for pending saves, neutral public wording, invitePending on settings providers, booking dialog filter, seed forbidden fallback, docs moved, staging test now exercises the call.
7. Schedule page: Finish schedule setup overlay also lists an active appointment type and a provider with availability; booking stays off until both exist; View calendar dismisses it for type/provider gaps.
8. Gaps 1-9 fixed, one commit each: f30002544 grid hours, eb95a4eda patient names, 4a6a66ec7 deep-link dismiss, 05f678c8c read wording, 157b0a49e settings reload + unknown 409, 60780c930 past/empty days, 72ae7ceab deliverable types, 334ad028d any-provider limit, 2f8aaa833 reschedule shows former choices.
9. Review round on gaps: cached Intl formatters, DST-safe grid hours, names refresh on focus, honest quiet-reload error + quiet Retry, overlay dismissal reset, focus and always-mounted live region, past drag only when whole slot passed, read 409 wording, pastTime/tooManyOccupied wording, patient Reschedule only when deliverable, extra availability tests.
10. A provider with visits ahead keeps their role and stays active: API 409 in schedulingRevocations, team list carries upcomingVisits, member editor explains and holds Save and Deactivate (c8e7169a8).
11. Setup prompt names the missing parts accurately and links each to its settings section; settings scroll to a linked section after load (872a70979).
12. Schedule grid shades past time via an opt-in ReUI selectPast interaction so a past time cannot be picked; a drag pulled into the past gets a toast (441be6f54).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- API: management/service.ts; scheduling/actions/save-provider.ts; scheduling/booking-shared.ts; scheduling/settings.ts.
- Web: scheduling/settings/settings-workspace.tsx; scheduling/contracts.ts. Core: scheduling/messages.ts.
- Scripts and docs: seed-medplum.mjs; setup-staging-auth.mjs; docs/roles-and-administration.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test apps/api tests/scheduling and tests/management: 236 pass.
- bun test apps/web scheduling __tests__: 66 pass; tests/stack seed-medplum and staging-auth: 18 pass.
- biome lint and format on edited files clean; tsc --build clean.
- Live local check: the helper with the super-admin client marked the 5 seeded invites used; the real demo@demo.com invite was untouched.
- After review fixes: API scheduling+management 240 pass; web scheduling 66 + provider-row fixture 8 pass; seed+staging 19 pass; biome lint/format clean; tsc --build clean.
- Live local check: Medplum accepts ProjectMembership search by a comma list of profiles.
- Schedule fix: web scheduling tests 68 pass (new schedule-setup DOM test, adapter tests); biome lint/format clean; tsc --build clean.
- After rebase: API 240 pass; web scheduling+settings 123 pass with --isolate (as CI); DOM fixtures 10+3+2 pass; seed+staging 19 pass; biome lint/format clean; tsc --build clean.
- Combined branch: API scheduling+management+kiosk 241 pass; web scheduling+settings+kiosk+public-links 163 pass (--isolate); stack seed/staging/ui-policy 31 pass; biome clean; tsc clean; final tree identical to the tested tip after history rewrite.
- After review round: API 242 pass; web scheduling+settings+kiosk+public-links 172 pass (--isolate); stack 31 pass; biome lint+format clean; tsc clean; final history 11 commits on 036e87287, tree identical to tested tip b242aec6c (plus one format-only fixup).
- Final: 11 commits on origin/dev 036e87287, each typechecks alone; API 242, web 172 (--isolate), stack 31 pass; biome lint+format clean on 51 files; final Opus review found no material bugs (2 wording fixes applied).
- Opus review of the provider guard, setup prompt and past shade: no tenancy leak or guard bypass; fixed per-provider server counts, in-progress visits, direct Practitioner refs, inactive-member saves, opt-in counting, provider setup rule, row links, one grid clock and past drags (63b5b7bc9, e0f7b6172, 7ac1b5139). 269 API, 117 web scheduling, 7 team, 15 stack tests, typecheck and lint pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-09T17:33:11.2432109+05:00 — Task claimed.
- 2026-10-09T17:33:57.2190546+05:00 — Before screenshot (Team page): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before.png,Before screenshot (Scheduling providers): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before-2.png,Seeded test accounts are created via the Medplum invite endpoint with a password, so each keeps an unused invite request and shows Invite pending although it can log in.
- 2026-10-09T18:09:52.6403335+05:00 — Committed 00222ce34 on fix/sdev-381-pending-invite-schedule (amended after review round 1); second review round running.
- 2026-10-09T18:17:33.1993357+05:00 — Review round 2 found nothing material (minor: duplicate searches for managers on settings load, project-filter test gap, own-row Change availability for password-made pending users). Local stack rebuilt from this worktree for user testing.
- 2026-10-09T18:32:35.5551843+05:00 — Before screenshot (schedule booking dialog with no open times): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before-3.png
- 2026-10-09T18:32:38.2583064+05:00 — Before screenshot (settings with the only provider inactive): C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-381-before-4.png
- 2026-10-09T18:32:40.9183906+05:00 — User added scope: /schedule must show the Finish schedule setup overlay when nobody can be booked; audit /schedule for other weak states.
- 2026-10-09T18:37:17.8008446+05:00 — Committed a8ec63a7f (schedule setup overlay). /schedule audit agent running.
- 2026-10-09T18:41:27.4840778+05:00 — /schedule audit (not fixed yet): HIGH grid fixed to 09-18 hides earlier/later appointments; HIGH/MED any-provider search 400s past 20 roles (counts inactive/pending); MED types nobody can deliver dead-end at Choose a location; MED reschedule silently swaps provider/type/location; MED stale settings and generic 409s.
- 2026-10-09T18:41:31.8753443+05:00 — /schedule audit lows: patient names only for first 100 patients and silent lookup failure; past/closed drag drops day silently; read failures use booking-write wording; deep-link error not dismissable.
- 2026-10-09T18:41:36.1677645+05:00 — Overlay commit amended to 2465aff38: provider users see Your availability instead of clinic-wide wording.
- 2026-10-09T19:22:26.4648328+05:00 — Rebased onto origin/dev 036e87287 (includes #280 settings UI): commits now 68061c19f and c9abb4546; one conflict in ProviderRow status resolved so Invite pending always shows a StatusNote.
- 2026-10-09T19:24:03.2015704+05:00 — Re-checked the 9 /schedule gaps on latest dev: all still present (dev did not touch those files). Fixed the knock-on in this branch: booking dialog lists only types a bookable provider offers. Overlay commit now 2nd on branch.
- 2026-10-09T20:12:19.2476829+05:00 — Gap 2 API part committed 872ca573b (any-provider cap counts only active providers offering the type/location; shared narrowProvider message). Two Opus agents working in .worktrees/sdev-381-gaps-calendar (gaps 1, 5a, 6, 7a, 9) and .worktrees/sdev-381-gaps-booking (gaps 2 web, 3, 4, 5b, 7b/c, 8).
- 2026-10-09T20:43:25.4508396+05:00 — Integrated both agent branches; history rewritten to 11 commits on 036e87287 (backup tip c1370dd99 in reflog). Temporary worktrees .worktrees/sdev-381-gaps-{calendar,booking} and branches wip/sdev-381-gaps-* to delete after user approval. Final Opus review round running.
- 2026-10-09T21:24:49.0169044+05:00 — Handoff: branch fix/sdev-381-pending-invite-schedule at f59f10ff6, not pushed, no PR yet. Waiting on user browser test and after screenshots. Temp worktrees/branches wip/sdev-381-gaps-* and wip/sdev-381-review-* await delete approval. Staging needs setup-staging-auth --apply --test-accounts after deploy.
- 2026-10-09T22:43:10.0387264+05:00 — Pushed and opened: umbrella #299 (review only, do not merge) and stacked split PRs #295 A invite rule + setup overlay, #296 B schedule page, #297 C messages + fresh data, #298 D booking choices. Merge #295 to #298 in order, no squash. B-D titled SDEV-381 follow-up until tickets exist.
- 2026-10-12T15:32:38.4309114+05:00 — Merged origin/dev (with the SDEV-373 appointment card) into the umbrella locally (2e925f07f, not pushed): kept selectSlot and the patient name field, took the card wiring, moved the unreadable-name test to the card title; 116 scheduling tests, typecheck and lint pass. Stack rebuilt on the umbrella.
- 2026-10-12T15:40:03.5380414+05:00 — Synced the split stack with dev by merges (a 48f415202, b a028c82e0, c 8c4da10e3, d a40dfe961) and pushed the umbrella (2e925f07f); conflicts were the schedule card wiring and selectSlot, resolved as on the umbrella; d matches the umbrella tree exactly; each branch typechecks and passes the scheduling tests.
- 2026-10-12T15:55:46.8771978+05:00 — Task resumed.
- 2026-10-12T16:23:21.3098870+05:00 — Six local commits on the umbrella (c8e7169a8..7ac1b5139), not pushed; live on the local stack; settings hash scroll does not yet move focus (noted).
- 2026-10-12T17:07:38.6937400+05:00 — Umbrella PR 299 pushed at 546e837f0: provider role/deactivate blocked while visits are booked, schedule setup card is a non-skippable checklist over the blurred calendar, past time shaded on the grid, scheduling settings reload on tab focus; latest dev (PR 301) merged in. Split PRs 295-298 not yet synced with these.
- 2026-10-12T17:21:33.7562566+05:00 — Splits e, f, g built locally by cherry-pick, stacked on d: e fix/sdev-381-e-provider-guard (Team provider guard, API + Team page), f fix/sdev-381-f-past-time (past time shaded on the ReUI grid), g fix/sdev-381-g-setup-card (setup card checklist + settings reload on focus). Tip matches umbrella except dev PR 301 files. Each branch passed typecheck, lint on its files and its targeted tests. Not pushed; no PRs yet.
- 2026-10-12T17:23:59.6009319+05:00 — Splits pushed and opened as stacked PRs: 302 provider guard (base 298), 303 past time on the grid (base 302), 304 setup card + settings reload on focus (base 303). Bodies follow the 295-298 format; stack lines in 295-298 and umbrella 299 do not list them yet.
- 2026-10-12T17:32:33.2052535+05:00 — Started cleanup across the stack (user request): remove duplicated code and trim tests to the important ones, one PR at a time in stack order (295, 296, 297, 298, 302, 303, 304), each committed, pushed and merged forward. CI on 296+ fails on the ui-foundation vendor-name rule (fixture error text says Medplum); fix goes in 296.
- 2026-10-12T17:54:28.0094234+05:00 — Cleanup pushed on every PR, one commit each, merged forward and into umbrella 299 (2bd214cb9): 295 -92 lines, 296 -156, 297 -58, 298 -121 (dead appointmentSelection gone, typeSites shared, directory built once), 302 -71 (visitsAhead builds its actor list, shared VISIT_AHEAD_STATUSES), 303 (one grid clock), 304 (canLoadCalendar and dead footnote gone). CI vendor-name failure on 296+ fixed; CI green on 295-303. Four Opus bug reviews running (seeder, cleanup commits, API, web).
- 2026-10-12T18:11:56.7007427+05:00 — Bug review (4 Opus agents) done. Seeder/staging in 295: no bug. Fixed and pushed: 296 grid-hours test used defaults; 297 restored patient booking-cap message check; 302 Team counts batched via shared lib/in-batches with failed counts left out, refused save says why when no count, guard query checks restored; 304 failed quiet refresh no longer disables every settings change. Open for the user: setup card blocks a running clinic's calendar when a type or provider goes missing after visits are booked (conflicts with user's no-skip decision); low: guard counts proposed/pending visits Summit cannot cancel, grid jumps on hour change, patient conflict copy.
- 2026-10-12T18:53:58.7304704+05:00 — User decisions applied after review: setup card locks only when time zone or opening hours are missing (banner over a usable calendar otherwise); new API guard refuses turning off an appointment type with visits ahead (paged search, booked/arrived/checked-in); provider guard counts booked/arrived/checked-in only; grid keeps hours until new dates load; patient unnamed-conflict copy asks to try again. Second Opus review findings fixed. CI green on 295-304; PR bodies 296, 297, 302 (retitled), 304 and umbrella 299 updated below Claude's wording.
- 2026-10-12T19:01:53.7093494+05:00 — Handed off for lead review: split PRs 295 (4994bc126), 296 (eb81a741a), 297 (2d5107028), 298 (44ba2d8e8), 302 (7f90e658a), 303 (8d6906812), 304 (5ecf17d60) stacked on dev, each CI green (check, validate) and mergeable; merge in order with a merge commit or rebase-and-merge, not squash. Umbrella 299 (a64dfc5af) is review only. Status stays change_open until the splits merge. Before merging 295: check staging for real providers with an active schedule and an unaccepted invite; run setup-staging-auth --apply --test-accounts only from the deployed dev commit (it resets staging test-account roles).
- 2026-10-12T20:08:48.8046083+05:00 — Merged dev (front desk 261, encounters 262-268) through the stack: 295 66f454894, 296 f2de0ad82, 297 01d9eed42, 298 fd673a7ea, 302 9b2876e1b, 303 f0121d189, 304 45a5bb59f; conflicts resolved (canBookVisits plus setup check; readLinked keeps dropping a bad link; follow-up booking starts from formerVisit since appointmentSelection was removed; import unions). Each branch typechecked and tested. Umbrella also took dev 269 and 305 (video tools, migrations 0021-0024) at a250f3276; splits merge cleanly without them. Rebuilding local stack on the umbrella.
- 2026-10-12T20:14:32.9279265+05:00 — Handed off for lead review again after merging dev: 295 (66f454894), 296 (f2de0ad82), 297 (01d9eed42), 298 (fd673a7ea), 302 (9b2876e1b), 303 (f0121d189), 304 (45a5bb59f), all mergeable; CI green on all but 303's validate, still running. Umbrella 299 (a250f3276, review only) has latest dev incl. 269 and 305, CI green; local stack rebuilt on it. Status stays change_open until the splits merge.
- 2026-10-12T20:18:01.6983430+05:00 — Dev 269 and 305 merged into every split too (conflict-free, typecheck on each): 295 038018f06, 296 314936e37, 297 9d02025cf, 298 51fcfef8a, 302 d660a220a, 303 41d9e3100, 304 61bb6d9c2; umbrella now equals the stack tip. None behind dev.
- 2026-10-12T20:53:33.5341422+05:00 — 302 40fa8b3e5: visits-ahead note shows only on a role change away from provider or a Deactivate press (Deactivate no longer greyed). 304 88a92df99: late arrival limit (dev 261 field) laid out as a described settings row. Stack synced: every split 0 behind dev and its base, umbrella 41c31764c equals the tip, all mergeable; CI green on 295-298, running on 302-304 and 299.
- 2026-10-12T20:57:11.3106953+05:00 — Handed off for lead review again after the Team note and late-arrival changes: split PRs 295 (038018f06), 296 (314936e37), 297 (9d02025cf), 298 (51fcfef8a), 302 (40fa8b3e5), 303 (bb0a848f4), 304 (88a92df99) stacked on dev, each CI green and mergeable, 0 behind dev and base; merge in order with a merge commit or rebase-and-merge, not squash. Umbrella 299 (41c31764c) equals the stack tip, review only. Status stays change_open until the splits merge.
- 2026-10-13T15:24:32.0543102+05:00 — Review feedback on #295-#304 fixed, pushed and answered per thread; descriptions updated; #302 CI fix 68f72e480 replaced a stale list-count test. Open: #302 deactivation question for the lead.
- 2026-10-13T20:08:28.9375614+05:00 — Lead decision on #302: deactivation/role removal always allowed (409 removed); editor confirms with visits-ahead count; schedule marks visits needing a new provider (c4c2194bf), merged into #303/#304/#299.
- 2026-10-13T15:39:52Z — Change request closed without merge.
- 2026-10-14T23:05:04.2137381+05:00 — Task closed as completed: Split PRs 295, 296, 297, 298, 302, 303 and 304 verified merged into dev on GitHub (2026-10-13 and 2026-10-14); umbrella 299 was review-only.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording:

https://www.loom.com/share/6189d1ac66244df89349cd76b9bff608

<!-- Add your summary and Loom link here. -->

Claude's Wording:

## Blueprint milestone

**Umbrella for review only: do not merge.** This PR holds the whole SDEV-381 change in one diff, for reviewing in the browser. The split PRs below are the ones that merge, in order.

**SDEV-381** keeps a team member whose invite is still pending off the schedule. While testing it, an audit of the staff /schedule page found nine more gaps; they are fixed here too, one commit each.

| Split PR | What | Commits |
|---|---|---|
| #295 | Pending invites off the schedule; "Finish schedule setup" when nobody can be booked (the ticket) | 3 |
| #296 | /schedule: early/late hours on the grid, every patient named, dismissible link error | 6 |
| #297 | Clear load and conflict messages, fresh settings, past and empty days | 7 |
| #298 | Booking: deliverable types only, any-provider limit, honest reschedule (shared with /book, kiosk, patient reschedule) | 4 |
| #302 | A provider with booked visits can't have their role changed or be deactivated, and a type with booked visits can't be turned off (API rules + Team page) | 6 |
| #303 | /schedule: time already gone is shaded and can't be dragged | 3 |
| #304 | /schedule: setup checklist that locks only a new clinic, a banner otherwise; Scheduling settings reload on tab focus | 10 |

Merge #295 → #296 → #297 → #298 → #302 → #303 → #304 in order, with a merge commit or "rebase and merge", not squash. Each commit typechecks on its own, and each split branch was checked on its own (see each PR).

## Verification

Each split branch was checked on its own tip; see each split PR for its exact commands and counts. At this umbrella's tip (`f59f10ff6`): API 242, web 172 and stack 31 tests pass (`bun test --isolate`); biome lint and format are clean; `tsc --build` is clean on every commit. Not run locally: the full `bun run test:unit`, `bun run build` and `make check` (CI runs them). Browser check: still to do.

## Architecture and security impact

See each split PR. In short: new server-side scheduling gates on invite status (no new permissions); seed and staging scripts mark their own test accounts' invites used (super admin); shared booking code changes behaviour on /book, the kiosk and patient reschedule. **Staging follow-up after deploy:** `bun scripts/setup-staging-auth.mjs --apply --test-accounts`.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/299?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794159734&installation_model_id=432349&pr_number=299&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F299&signature=d4531467d250ffb4efac1055d3578055695ec8cb31c8edd9503cecabc0ce23fb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->





<!-- engineering-memory:change-description:end -->
