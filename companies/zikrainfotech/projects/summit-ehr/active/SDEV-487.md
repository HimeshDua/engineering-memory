<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-487",
  "title": "Build a calm Home page for each role from the approved prototype, and land everyone there",
  "status": "needs_review",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-487-home",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-487-home",
  "claimId": "f6071bfd-7425-4f7a-ae7b-c56560d3efe0",
  "startedAt": "2026-11-02T18:11:06.7233766+05:00",
  "updatedAt": "2026-11-03T14:13:24Z",
  "completedAt": null,
  "fixCount": 8,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: SDEV-447 is the patient portal home and SDEV-413/489 is the Schedule page; SDEV-487 adds a new staff /home route and sign-in landing",
  "changeRequest": {
    "provider": "github",
    "id": "556",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/556",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "feat/sdev-487-home",
    "title": "SDEV-487: open the Schedule on To do, with a side panel and icon rows (umbrella)",
    "updatedAt": "2026-11-03T14:13:24Z",
    "mergedAt": null,
    "closedAt": "2026-11-03T12:28:48Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-487: Build a calm Home page for each role from the approved prototype, and land everyone there

## Summary
<!-- engineering-memory:summary:start -->
Staff land on the Schedule To do view, with a side panel for Inbox tasks, unfinished visits and tomorrow readiness, icon-first rows, a calmer visit sheet and a matching loading outline.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Everyone landed on /schedule; nothing said what needs you now, and /admin/dashboard is empty.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Approved prototype artifact 404s for this account; user said design from the spec and the front desk mock.
- Schedule remembers a range (month on dev), so Home links add ?dates=today|last-7-days, shown without changing the remembered span (user approved this today-workspace edit).
- Summit admins only land on /admin/dashboard; no console Home (user builds the console separately).
- No Check in button: Schedule has no separate check-in (Begin visit checks in), so Home rows open the visit or chart and actions stay on Schedule.
- No-shows and 7-day/online-booking counts left out: no list filter opens exactly them without new Schedule filters.
- Direction changed 2026-11-02: no separate Home page; sign-in lands on the Schedule opened on To do, with a new side panel (Needs you counts + Tomorrow prep with Verify all / Resend all). Prototype A artifact approved by the user.
- No counts strip above the Schedule: its tabs already count Coming, Waiting and Done; Late and Missing are covered by Do now and the Missing chips (user agreed).
- Schedule rows show a 16px ProviderAvatar (photo, or initials when none) before the provider name in the detail line; no patient photos (Summit stores none, privacy at the desk). User approved 2026-11-02.
- Why no Home page: shown to Ansar, discussed keep vs drop; research of 12 clinic products found the same job fits the existing Schedule with quick-action buttons, so a second page doing what Schedule does is not needed.
- Prototype A (Schedule landing on To do, side panel, icon rows, provider avatars) approved by Ansar on 2026-11-03.
- Verify all and Resend all deferred: per-visit fixes already sit on tomorrow To do; a batch API follows in its own PR
- Tomorrow card reuses the shown days when the range holds tomorrow, else a read keyed like the Day prefetch, so no double reads
- Shared initials() now skips a leading title (Dr., Ms.), so provider avatars are not all D
- Card button says Open tomorrow, not Get ready, since the To do band is already named Get ready
- Row next steps all quiet (ghost) per user; band titles carry urgency, so the single filled next-up button is gone
- Splits follow screen areas (shared helper, list, sheet, panel) so each reviewer reads one area; steps 1-3 merge with merge commits, only step 4 may squash.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. New /home route with role cards (clinic admin, provider, front desk) built from the Schedule's own visit, gap and review logic
2. Schedule ?dates=today|last-7-days shows a link's dates and every provider without changing remembered range or provider filter
3. Sign-in lands on /home (platform admins /admin/dashboard); middleware and sidebar logo go to /home; Home in the menu for canSchedule or canSeeInbox
4. useInboxCount split from useInboxAlerts so Home shares the sidebar count without a second toast
5. Row outline detail line was a p holding Skeleton divs: invalid HTML, hydration error on /schedule (4 Issues badge) and a stacked skeleton row; now a div, with a test that the page outline has no block inside a p. Umbrella 2bb7798fa, split 2 595899a68, split 3 a8d49c4dd, split 4 80856b925; not pushed.
6. Review follow-up: failed unfinished counts remain unknown with Retry; schedule mutation refreshes also refresh the separate Tomorrow query.
7. Dedupe: reused dayKey for read-ahead, removed redundant All parsing, and removed unused primary-button metadata and selectors. Production JSX is unchanged.
8. Addressed stack review: all leading titles; explicit row actions and Tooltip; shared provider line and preserved Calendar messages; Inbox Retry; actionable-only Tomorrow readiness with inactive plans separate; shared progress meter; confirmed clinic-wide Needs you counts with a matching full-queue action and date-scoped regular-tab fallback.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(staff)/home/**, schedule today-workspace.tsx + use-today-data.ts + _lib/linked-dates.ts, use-inbox-alerts.ts, nav.ts, app-sidebar.tsx, middleware.ts, use-sign-in.ts, design.md, 4 stack tests
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc --build clean; biome lint clean; lint:css clean; 36 affected test files 274 pass 0 fail; no browser check (stack not run on this branch)
- Codex Sol review found 4 real bugs (provider filter mismatch, platform admin at /, dates param resync, empty-day calendar switch); Opus UI review found phone-width row squeeze and 9 smaller UI issues; all fixed except card renames; Codex re-review: no issues
- tsc clean; biome check on 14 changed files clean; bun test --isolate schedule + inbox + initials + reui adapter: 478 pass, 0 fail. No browser check yet.
- Review follow-up: both regression tests failed before the fix, then 59 targeted tests passed across the list, rows, and Tomorrow files; Biome check on four edited files and git diff --check passed. No build, typecheck, browser, or full suite run.
- Dedupe baseline 123 targeted tests passed; after cleanup 120 passed, with three tests for deleted metadata removed. Biome on seven edited files and whitespace checks passed. 8000 before/after scenarios preserved actions and bands; production JSX byte-identical. Independent Sonnet 5.5 medium review found no issues. No typecheck, build, browser, or full suite run.
- Stack feedback: regression failures reproduced; 140 targeted tests passed across ten files, scoped Biome and whitespace checks passed. Independent Sonnet 5.5 review found one date-fallback issue, fixed with a failing-then-passing regression. No local build, typecheck, browser, or full suite run. PR 558 CI failed on an obsolete finished-row assertion; fixed and propagated without rewriting history.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-02T18:11:06.7233766+05:00 — Task claimed.
- 2026-11-02T18:58:59.9811313+05:00 — Committed 0bef1eb81 on feat/sdev-487-home (not pushed, no PR); awaiting browser check and screenshots
- 2026-11-02T19:04:01.8474987+05:00 — Branch web running on :3002 (.tmp/home-web, project summit-sdev487, proxy 4311/8104) beside the :3000 stack from the SDEV-482 worktree; real login + session verified for receptionist, provider, clinic admin; user reviewing
- 2026-11-02T22:40:55.4537151+05:00 — Research artifact (12 clinic products, main pages) and Prototype A artifact published; commit 0bef1eb81 (separate /home) no longer matches the design and needs rework before any PR.
- 2026-11-02T22:59:57.2373114+05:00 — Prototype A 'Schedule Landing' (Schedule opened on To do plus side panel): https://claude.ai/artifact/K5bdLaMAoCi8z2CigNkkFH ; next is building it on Schedule and reworking away commit 0bef1eb81
- 2026-11-03T14:15:05.0703030+05:00 — Task resumed.
- 2026-11-03T14:15:21.1380786+05:00 — Rebuilt from latest dev; old Home commit 0bef1eb81 kept on feat/sdev-487-home-v1-backup
- 2026-11-03T14:34:28.5414146+05:00 — Committed 196cd5bda-amended on feat/sdev-487-home (local, not pushed): To do default, side panel, icon rows, initials title skip
- 2026-11-03T14:34:33.5213393+05:00 — Codex (Sol/medium) review found 2 real issues, both fixed with tests: tomorrow counted overnight visits; Open tomorrow was a no-op in week/month
- 2026-11-03T15:13:14.6006210+05:00 — Visit sheet: provider line with avatar, footer icons; amended into local commit dfe572aee; 3002 rebuilt
- 2026-11-03T15:23:39.9242800+05:00 — Umbrella PR 556 pushed at 341790eb0 for whole-diff review; it is kept and never merged.
- 2026-11-03T15:23:42.6973988+05:00 — Split by area into a stack: 557 initials (base dev), 558 schedule list, 559 visit sheet, 560 side panel; 560 tree equals the umbrella.
- 2026-11-03T15:23:45.4232511+05:00 — Each split checked on its own branch: tsc and biome clean; split 2 158 tests, split 3 156, split 4 469 pass.
- 2026-11-03T16:23:28.8823442+05:00 — Patient messages in the visit card is now an icon line with a sent count (no bold heading or divider); committed on umbrella b4e1f3243, split 3 11fa82a03, split 4 fb0cca18e; not pushed.
- 2026-11-03T16:42:36.3758587+05:00 — Before/after screenshots (opening view, visit sheet, loading outline): C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-487-before.png and -after.png, -2 sheet, -3 loading.
- 2026-11-03T16:42:42.0667807+05:00 — Pushed umbrella 2bb7798fa and splits 595899a68, a8d49c4dd, 80856b925; PR bodies 556, 558, 559, 560 now carry before/after screenshots; :3002 containers stopped.
- 2026-11-03T16:42:49.3235632+05:00 — Hydration error confirmed gone on rebuilt :3002 (no console errors on /schedule).
- 2026-11-03T16:54:10.8745430+05:00 — Review fixes pushed to umbrella PR #556 at 2474fd26f and side-panel PR #560 at e0aae3bee; their trees match and both worktrees are clean.
- 2026-11-03T17:00:29.5878039+05:00 — Behavior-preserving dedupe committed on umbrella #556 as 6c618aad4 and #560 as 1ea475f4b; trees match. Removed three tests exclusively for the deleted primary-button metadata; retained regression and interaction tests.
- 2026-11-03T17:06:32.0331716+05:00 — Ready for review: umbrella 556 and splits 557-560 pushed with before/after screenshots; waiting on reviewers and CI. Status stays change_open (open PR awaiting review).
- 2026-11-03T12:28:48Z — Change request closed without merge.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Staff now land on the Schedule's To do list instead of a separate Home page. Research across 12 EHR and quick-clinic products found none with a role Home page; most open on today's list with a to-do beside it. So the Schedule became the landing, with a side panel and quieter, icon-first rows.

**Prototype:** [Schedule landing](https://claude.ai/artifact/K5bdLaMAoCi8z2CigNkkFH) (approved by Ansar)

This is the umbrella PR for whole-diff review. It is not merged; the split PRs below merge instead.

## Screenshots

Synthetic seed data, receptionist account, 1440 px wide.

**Opening view**

| Before (`dev`) | After |
|---|---|
| <img alt="Opening view, before" src="https://github.com/user-attachments/assets/a388b6b0-b8e9-4d78-9454-ff5da4fb646d" /> | <img alt="Opening view, after" src="https://github.com/user-attachments/assets/200051ab-7f3c-490c-a616-fa0d9797885c" /> |

**Visit sheet**

| Before (`dev`) | After |
|---|---|
| <img alt="Visit sheet, before" src="https://github.com/user-attachments/assets/55690e1b-c039-4482-9979-c475aec847a9" /> | <img alt="Visit sheet, after" src="https://github.com/user-attachments/assets/57204879-1221-442b-a144-27f3608ab95b" /> |

**Loading outline**

| Before (`dev`) | After |
|---|---|
| <img alt="Loading outline, before" src="https://github.com/user-attachments/assets/54da9f11-56f0-4012-926d-8f5910dcb0d2" /> | <img alt="Loading outline, after" src="https://github.com/user-attachments/assets/4a9e741c-ecd0-4d60-b571-db22d5ddc7e3" /> |

## What changed

- **Opens on To do.** A bare `/schedule` shows To do; All is `?stage=all`. Changing a filter still moves to All, as before.
- **Side panel.** From `xl` up, two cards sit beside the list; below `xl`, two buttons open them in a sheet.
  - Needs you: clinic-wide Inbox tasks (one read shared with the sidebar) and unfinished visits, independent of search and selected dates. It shows a loading state until counts arrive, never "Nothing waiting" too early.
  - Tomorrow: visits, first time, a ready meter, and what is missing (insurance not confirmed, paperwork not back). Open tomorrow opens tomorrow's To do, where each visit has its own fix.
- **Rows.** In-person or telehealth icon, the provider's avatar in place of their name, one icon per gap in the Missing chip, a tick for completed visits. Every next step is one quiet button; the band already says how urgent it is.
- **Visit sheet.** The provider has a line of their own with their avatar; footer buttons lead with icons; Patient messages is one quiet icon line with a sent count.
- **Loading outline.** The skeleton, also drawn while the session is checked, matches the new layout.
- **Avatar initials** skip a leading title, so "Dr. Lin Park" reads LP, not DL. This is shared by every avatar.

## Review notes

- Tomorrow's numbers come from the days already shown when they hold tomorrow (5 days, week, month); otherwise one read keyed like the Day view's read-ahead, so stepping to tomorrow reuses it. No new API.
- A visit running into tomorrow from tonight is tonight's, so it is not counted.
- Verify all and Resend all are left out on purpose. Done from the browser they would be many calls and many toasts; they need a batch API in their own change.
- The single filled "next up" button is gone from rows. The Do now band and row order carry that now.
- Insurance gaps show only where the clinic has insurance checks set up, as before.
- Old Home page work stays on `feat/sdev-487-home-v1-backup`, unpushed.

## Split PRs

Split by area. Merge these in order instead of this PR; the top of the stack matches this branch exactly.

1. [#557 — Avatar initials skip a leading title](https://github.com/Summit-EHR/summit-ehr/pull/557)
2. [#558 — The Schedule opens on To do, with icon-first rows](https://github.com/Summit-EHR/summit-ehr/pull/558)
3. [#559 — The visit sheet shows its provider, with icons](https://github.com/Summit-EHR/summit-ehr/pull/559)
4. [#560 — Side panel: Needs you and Tomorrow](https://github.com/Summit-EHR/summit-ehr/pull/560)



<!-- engineering-memory:change-description:end -->
