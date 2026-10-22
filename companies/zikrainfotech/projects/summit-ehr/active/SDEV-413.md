<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-413",
  "title": "Today page replaces schedule and encounters lists",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-413-today",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/feat-sdev-413-today",
  "claimId": "f02534aa-0f66-47a2-8f64-557afdf76337",
  "startedAt": "2026-10-22T16:33:23.9758642+05:00",
  "updatedAt": "2026-10-22T23:03:20.0285686+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical records overlap; SDEV-413 is the new /today page, no live work on it",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
