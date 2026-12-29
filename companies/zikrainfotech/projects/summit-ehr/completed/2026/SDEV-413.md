<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-413",
  "title": "Today page replaces schedule and encounters lists",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-413-today",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/feat-sdev-413-today",
  "claimId": "f02534aa-0f66-47a2-8f64-557afdf76337",
  "startedAt": "2026-10-22T16:33:23.9758642+05:00",
  "updatedAt": "2026-12-29T22:26:35.3543347+05:00",
  "completedAt": "2026-10-27T15:57:23.0122871+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical records overlap; SDEV-413 is the new /today page, no live work on it",
  "changeRequest": {
    "provider": "github",
    "id": "441",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/441",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "feat/sdev-413-today",
    "title": "SDEV-413: Today replaces Schedule and Encounters (umbrella, not for merge)",
    "updatedAt": "2026-11-18T14:33:29Z",
    "mergedAt": null,
    "closedAt": "2026-11-18T14:33:29Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-413: Today page replaces schedule and encounters lists

## Summary
<!-- engineering-memory:summary:start -->
Front desk and providers get one role-aware /today page (list and schedule) that shows each visit's next step, what is missing before arrival, and lets staff check in, resend or send paperwork, and see patient messages without leaving the page.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff had to move between /schedule and /encounters and the chart to see who is coming, what is missing, and to act on each visit.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Visit card ending steps (no-show, cancel) live behind a header More actions menu and only that menu is red; the shared dropdown stays unchanged for the other 7 menus.
- Video visits are never late (the desk does not call them) but read Didn't arrive with Mark no-show past the same cut-off as in-person visits, even after the link was sent.
- Times on the Today card (patient messages, coverage) are written in the clinic's zone; the Schedule card still uses the browser zone (follow-up).
- While a confirm step is asked, the Today card shows only the header, the When line and the question, with one short notice; Back restores the rest.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 2026-10-22 session: today-logic 41, delivery-history 12, today-list 16, today-sheet 9, appointment-card 1 pass; web typecheck and biome on edited files clean.
- Live on :3006 with a branch API container: paperwork Resend on demo patients recorded no_contact for email and text and Patient messages listed both paperwork link rows; red menu items, video Didn't arrive, clinic-zone times and the focused confirm step checked.
- Twelve exact-head scripted web scenarios passed after correcting recording selectors, dismissing the fixture setup notice, and adjusting one caption rounding error. All twelve live PR bodies contain an attachment and explicit coverage note, match the recorded commit, and preserve the original text. No product code, builds, lint or typecheck were run in this evidence-only task.
- Final CI verification: all 12 PRs, 444 through 455, have both PR-attached checks passing at their current heads, 24 successful checks total. Every PR is mergeable without conflicts. The stale Inbox follow-up expectation was corrected in PR 452 and propagated through PR 455; T3 monitoring ended after this fresh all-stack verification.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-22T16:33:23.9758642+05:00 — Task claimed.
- 2026-10-22T17:06:22.2809262+05:00 — Umbrella feat/sdev-413-today: pure logic, arrivedAt API field, list view, accuracy fixes committed; call log API dropped (client-only Called), Unconfirmed gap dropped (Summit books nothing pending)
- 2026-10-22T17:55:29.9069623+05:00 — Providers get Start visit (longest-waiting filled) and Open visit/Join call on rows and in the sheet; verified live on :3006 as Member (Provider): begin opened /encounters/<id>, row then read In visit + Open visit.
- 2026-10-22T17:55:32.2176738+05:00 — Sol review r1 fixes: sent join link is its own step and leaves Do now; empty-day search offers walk-in; expired paperwork links to chart ?module=paperwork instead of a failing Resend.
- 2026-10-22T17:55:34.4415780+05:00 — Phone rows line up under the name; / hint hidden on touch; patient names link to the chart (out of tab order).
- 2026-10-22T17:55:36.6248862+05:00 — Open decisions: Book follow-up needs a clinic-wide read of follow-up tasks (none exists); provider Review note queue for earlier unsigned visits not built.
- 2026-10-22T18:15:05.9986237+05:00 — Codex deep second opinion (Astra/high) on provider-flow commits found 2 real issues, both fixed: other-day visits lost provider steps; expired paperwork fell out of Needs me.
- 2026-10-22T18:41:05.4628858+05:00 — Added local Today demo seeder (scripts/seed-today-demo.mjs, Willow Creek, 20 fictional patients, every Today state); Call link now shows a formatted number
- 2026-10-22T19:11:41.7629015+05:00 — Task resumed.
- 2026-10-22T19:15:30.1945808+05:00 — Implementation sub-agent removed the static self-only provider label, zero stage-tab counts, and redundant all-on-track empty-state copy. Targeted lint and web typecheck passed; Today list, sheet, logic and view tests, provider-filter tests, schedule-calendar DOM test and UI policy passed. Five files remain uncommitted for lead review.
- 2026-10-22T19:18:12.6676037+05:00 — UI polish: list-only scroll to now, borderless soft Next buttons (white on lit rows), daily-tasks sidebar icon, removed Only me / zero counts / redundant empty-state line (Sol 6.1 audit)
- 2026-10-22T19:26:49.0657417+05:00 — Instant List/Schedule switch: schedule kept mounted (idle prewarm, mounted at once when shown), replaceState URL, quiet refresh on switch, neighbour-day prefetch, 200ms fade-rise enter. Codex review found switch-before-prewarm blank view; fixed with regression test.
- 2026-10-22T20:13:43.4428548+05:00 — Late visits use the clinic lateArrivalMinutes; past max(60, 2x limit) rows read Didn't arrive with Mark no-show (Codex Sol review: no issues)
- 2026-10-22T20:13:47.4946218+05:00 — Visit side sheet replaced by the schedule-style anchored card under its row; List/Schedule tab labels trimmed to cap height to centre on icons
- 2026-10-22T21:16:16.9290247+05:00 — Visit cards on Schedule and Today now match: ending steps sit behind a header menu, one footer row, Today shows coverage and patient messages; Codex focused review found a real issue (menu could replace an open confirmation), fixed
- 2026-10-22T21:59:24.9065133+05:00 — Send new and an expired Resend open the chart Send paperwork dialog on Today, preset to the visit; Codex focused review found a real race (late patient read replacing the open dialog), fixed with a latest-request guard and a test
- 2026-10-22T22:16:24.2401081+05:00 — Patient messages now list a visit paperwork link deliveries via new GET /v1/intake-assignments/deliveries (chart access, appointment patient only); Resend opens Send paperwork when the link is gone (404/410); Codex deep review found 3 real issues (wrong-patient tasks, silent paperwork errors, stale Sending), all fixed
- 2026-10-22T22:56:52.4426692+05:00 — Status check 2026-10-22: feat/sdev-413-today is 50 commits ahead and 74 behind origin/dev, no PR yet, worktree clean at d72a78506. Next: merge dev, then open the umbrella PR for review.
- 2026-10-22T23:03:09.2404079+05:00 — Paperwork polling test added; fix 2 (paperwork links in Patient messages) verified live through a side today-api container on :4316 (reverting: restore .tmp/today-web compose.yml.bak and Caddyfile.bak).
- 2026-10-22T23:03:13.6181764+05:00 — Video visits past the cut-off read Didn't arrive with Mark no-show; red scoped to the visit card menu (shared dropdown restored); Today card message and coverage times in clinic zone; doubled dialog backdrop was a capture artifact of the blur, no change.
- 2026-10-22T23:03:16.7679418+05:00 — Confirm step declutter: the card keeps to the question with one combined warning notice and a shorter coverage line; user found it decently better.
- 2026-10-22T23:03:20.0285686+05:00 — Branch pushed to origin/feat/sdev-413-today at d72a78506 (50 commits); upstream moved off origin/dev. No PR yet; after screenshots still owed. Open: Schedule card times in browser zone, session skeleton sidebar width, Book follow-up clinic-wide read.
- 2026-10-23T19:17:12.0576115+05:00 — Codex deep review of umbrella #441 found 3 real medium issues: stale Today phone numbers, no Open visit for done visits, attention overlay modal semantics with toolbar outside inert
- 2026-10-23T19:25:33.1097574+05:00 — Fixed all 3 Codex review findings on #441 (29eb796d5, 97b21a011, b7d7aa578), each with a test; Today and schedule tests pass per file
- 2026-10-23T19:42:47.3380453+05:00 — Split umbrella #441 into 12 stacked PRs #444-#455 (dev <- 01 api ... 12 demo seeder); built by .tmp/split/build.py, stack tip tree equals umbrella b6fecbf97
- 2026-10-23T19:42:49.3841563+05:00 — Split checks: tsc --build, bun run lint, and each PR's area tests with bun test --isolate passed on every branch; CI build not run locally
- 2026-10-23T19:42:51.5518175+05:00 — Found and fixed on umbrella: dev's inbox-nav test still expected Inbox after Schedule; now after Today (commit b6fecbf97, in PR 9 #452)
- 2026-10-23T19:42:53.7642567+05:00 — Open decision for #454: the schedule CSV export is not audited
- 2026-10-23T19:51:04.0176058+05:00 — Schedule CSV export now audited via /v1/patient-exports scope schedule; no file unless recorded (umbrella 1094f969f, PR #454 6ed72bf61, merged into #455)
- 2026-10-23T20:17:45.3855457+05:00 — CI fix: #444 failed (notifications.test link check split into #445); moved test to #444 (fb88e6c5b), merged into #445; both green
- 2026-10-23T20:44:07.0759918+05:00 — Removed unused code: old encounters list leftovers (clinic-visits.ts, visit-row-actions.tsx; CancelVisit moved to encounters/[id]/cancel-visit.tsx), dead visit-record panels, unused imports/prop, ReUI icon-stack; umbrella a99f4bcea, PR #452 and #454, merged forward
- 2026-10-23T21:56:42.9768177+05:00 — Today list moved to the universal FilterBar: Filter menu (location, provider, visit type, visit mode), client-side paging that opens on the page with now; provider filter kept as the schedule's stored choice after a Codex review found two sync bugs; committed locally 07a93b906, not pushed
- 2026-10-23T22:22:21.4077037+05:00 — Pushed umbrella feat/sdev-413-today to 359d083fb (FilterBar, chip-row Filter icon, Missing filter, Assistant back in sidebar, Inbox in Clinical, message grouping, Today button); split PRs not yet updated
- 2026-10-23T22:31:40.8418785+05:00 — Ready for review: umbrella #441 and split PRs #444-#455 pushed (tip equals umbrella d02845643); 9 PR descriptions updated for the Filter menu, paging, Missing filter, Today button, message grouping and sidebar; per-branch checks were still running at push time (PRs 1-2 green)
- 2026-10-23T23:30:51.8086083+05:00 — Dedupe: late minutes, participant ids, patient name search/label/refresh and patient phone each have one owner; dead and needless exports removed; carried to all 12 splits, per-branch tsc/lint/unit green, pushed; PRs 441, 445, 448, 452 descriptions updated
- 2026-10-24T00:10:54.1777508+05:00 — Stack review: Codex gpt-6-astra medium (5 medium, 1 low) and Opus 5.5 medium (15 bugs, 14 duplication); both found real issues; fixes committed locally on all 12 split branches, not pushed
- 2026-10-24T00:11:09.4159932+05:00 — Fixed: sidebar live-visit badge, walk-in for already-booked patient, List/Schedule provider filter drift (shared useProviderChoice store), stale phone behind Call, sends grouped by API send id, resend toast channel, card times in clinic zone, CSV audit skips unreadable patients, paperwork 403 shown as none
- 2026-10-24T00:11:13.7773398+05:00 — Dedupe: shared patient-name cache, bookedType, notifyAssignmentBy, clockTime zone, addDays, auth api type, SCHEDULE_PATH in core; removed missingChipLabel, TodayAppointment alias, unused fullDateTime param
- 2026-10-24T00:54:41.0518280+05:00 — Codex Astra medium reviewed the fixes: 2 real (paperwork rows kept after a later 403; ownProviderOf copy in scheduling settings), both fixed; per-branch typecheck and affected tests green on all 12 branches (1536-1654 pass, 0 fail); pushed 12 split branches fast-forward; umbrella feat/sdev-413-today not updated
- 2026-10-26T14:45:52.3052623+05:00 — Visit mode reads Telehealth everywhere (shared visit-mode labels; Today filter and CSV reuse them), on layer 07 merged to 12; umbrella merged to the stack tip with an identical tree
- 2026-10-26T15:12:16.3076253+05:00 — PR 444 exact-head schedule smoke video published to its description; API additions explicitly excluded from this web evidence. Remaining PR videos in progress on port 3007.
- 2026-10-26T15:43:51.4605354+05:00 — Published exact-head visual evidence to all 12 PR descriptions, 444 through 455: eight videos and four screenshots. Verified every attachment, coverage note, recorded head, and preservation of the original descriptions. Restored umbrella web on port 3007; /today returned HTTP 200.
- 2026-10-26T15:54:41.3355992+05:00 — PR 452 CI failed because the Inbox follow-up test still expected /schedule after its link moved to Today. Reproduced the exact assertion failure, corrected its expected URL, and propagated the one-line test fix through PRs 453-455. The Inbox suite passes all 13 tests on PR 452 and at the stack tip; targeted Biome and whitespace checks pass.
- 2026-10-26T16:13:27.5256514+05:00 — Audited authenticated media on all 12 PRs against recorded assertions and current code. All original hosted files match local bytes; eight videos play without media errors and four screenshots were visually checked. Added accurate current-head captures to PR 445 and PR 447, correcting an overstated title and an early patient-name caption. All descriptions now distinguish recorded revisions, historical captures and narrow coverage; earlier clips remain with explicit superseded warnings. Corrected PR 444 route wording and restored the umbrella web on port 3007 with HTTP 200. No product code changed; CI watches remain active.
- 2026-10-26T17:05:51.3390436+05:00 — Pushed review feedback fixes sequentially through PR 447. PR 444 reuses appointmentActor. PR 445 targets resend channels and derives recovery from explicit delivery lineage. PR 447 shares visit statuses and distinguishes inactive coverage. Focused tests and independent Sonnet reviews passed; video-delivery hydration continues in PR 448.
- 2026-10-26T19:15:12.5873179+05:00 — Pushed feedback fixes through PR 452. Today now reads saved video delivery, preserves inactive provider warnings, historical Needs review work and manual reminders. Narrow tests and independent reviews passed. Fixed two CI regressions: a color-like test ID and a missing query provider in video tests. Addressing new resend-family and queued-link follow-ups before final stack propagation.
- 2026-10-26T20:15:31.3571749+05:00 — Resolved the last 4 review threads (445 resend families, 448 queued link, 453 address layout, 455 shared seed helper); fixed CI type errors on layers 05, 08 and 09; all 12 split PRs green and mergeable; umbrella synced to stack tip
- 2026-10-26T23:24:25.5664903+05:00 — Resolved 4 review threads: the join-link delivery read now reports a send still on its way (server-side queued, replacing the client-only flag); dev merged through the stack with the begin-visit test reply fixed; delivery history counts failed sends, not channels; session skeleton uses Skeleton and PlaceholderText. Pushed all 12 layers and synced umbrella 441.
- 2026-10-27T15:57:20.5400417+05:00 — PR 455 (local Today demo seeder) set to draft at the user request; it is optional and merges after 444-454. All 12 split PRs green and CLEAN with no open review threads; umbrella 441 synced. Task marked complete by the user.
- 2026-10-27T15:57:23.0122871+05:00 — Task closed as completed: Work done: 12 split PRs green with all review feedback resolved; 455 held as draft
- 2026-12-29T22:26:35.3543347+05:00 — Change request state refreshed: open to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Umbrella PR for SDEV-413. It exists so the whole Today change can be reviewed in one diff. It will not merge: once review settles, it is split into smaller PRs, and only those merge into `dev`.

## What changes for staff

- **Today is the home page.** Signed-in staff land on `/today`. It leads the sidebar beside the Assistant, the Inbox moves under Clinical with the patients, and the old `/schedule` and `/encounters` lists redirect to it. A visit's own page and summary links still work.
- **One page, two layouts.** List shows the day's visits with their status, what is missing, and the next step. Schedule shows the calendar. Both share one header row.
- **Role-aware.** The front desk checks patients in, books, and sends paperwork or join links. Providers start their waiting patients and go back into visits they began. "Needs me" collects what the reader has to act on.
- **Finding visits.** The list uses the shared filter bar: Needs me and stage tabs with counts, `/` to search, and a Filter menu for location, provider, visit type, visit mode and what a visit is missing. The view and filters stay in the address. A long day shows a page at a time, opening on the page with now on it.
- **Visit card.** It opens under its row, as the calendar's card does. It holds the visit's actions, coverage, patient messages and paperwork links. Patient messages show one row per send, its email and text together. Ending steps sit behind a menu and ask for confirmation.
- **Walk-ins.** Searching for someone with no visit today offers to book them in as arrived.
- **Schedule.** The agenda view is gone, because the list covers it. A light Today button, its arrow pointing back to today, shows only once you leave today. The list's header uses the same button. A new **Export** saves the visits in view, with the provider filter applied, as a CSV file. The time grid matches the list's scale, and the month view fills the page.
- **Loading.** The session check and first load draw the real page, with its data blurred under one soft shimmer, so nothing jumps when data arrives. Switching List and Schedule dissolves one layout into the other, with a short horizontal motion blur. Reduced motion skips it.
- **Empty day.** Today with nothing booked opens on the schedule, after its normal loading state. The address does not change.

## Review order

1. `apps/web/src/app/(staff)/today/_lib/`: next step, status, gaps, bands. This is the logic everything else reads.
2. `apps/api/src/scheduling/` and `packages/core/src/scheduling/responses.ts`: arrival time and visit state on the staff calendar response.
3. `apps/web/src/app/(staff)/today/_components/`: the list, filters, visit card, and `today-workspace.tsx`, which owns layout switching.
4. `apps/web/src/components/scheduling/`: the calendar's toolbar portal, Back to today, Export, and the view list.
5. `apps/web/src/components/auth/` and `(staff)/layout.tsx`: the session placeholder.
6. Redirects and navigation: `middleware.ts`, the `schedule` and `encounters` pages, and the sidebar.

## Decisions worth checking

- **The schedule CSV export is audited.** It records each export through `/v1/patient-exports`, as the Patients export does, with a new `schedule` scope. If the record fails, no file is made.
- **Unused code is removed.** The old encounters list's leftovers (`clinic-visits.ts`, `visit-row-actions.tsx`), unused visit-page panels, and ReUI's unused icon stack are deleted. The visit page's cancel dialog moves to `encounters/[id]/_components/cancel-visit.tsx`. Unused types and helpers in the visit, Today, scheduling and notification code are deleted, and names only their own file uses are no longer exported.
- **Helpers that Today and the calendar both need have one owner.** Late minutes and participant ids live in `scheduling/format.ts`. The patient name search, its refresh window and the "Patient name unavailable" label live in `calendar/patient-labels.ts`.
- **Today's call number skips phones marked old.** It now uses the patient pages' `patientPhone`, which already did this.
- **The provider filter stays the schedule's remembered choice**, not in the address, so List and Schedule always show the same providers. Its "is not" is saved as the other providers.
- **Paging is client-side.** The day is still read whole, because its counts, Needs me and search need every visit. Only the rows are paged.
- **The shared Filter menu changes for every list.** A field opens its values in place, keeping the other fields in view, and the chip row ends with a Filter icon.
- **The ReUI agenda view is deleted, not just hidden.** `PROVENANCE.md` and `docs/reui-source-manifest.json` are updated to match.
- **The page-turn blur is an SVG filter applied only while the page turns.** A filter left on a settled page would trap the card overlays inside it, so it is removed once the turn ends.
- **The empty-day switch happens once per visit to the page and leaves the address alone.** A later visit still opens on the list, and a layout the reader or a link picked is never overridden.
- **`scripts/seed-today-demo.mjs`** seeds a synthetic local day for trying the page. It is for local use only.

## Known gaps

- Smoothness of the motion blur was checked in a headless browser only, where the frame rate is low. It needs a look on a real screen.
- The month view keeps ReUI's date number at the bottom right of each cell.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/441?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795356162&installation_model_id=432349&pr_number=441&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F441&signature=ec6ea95b339de4ef19c2a3c0d7839b49fe80b4e1ab6ab56456e5e19ffbdd2e8c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->




<!-- engineering-memory:change-description:end -->
