<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-487",
  "title": "Build a calm Home page for each role from the approved prototype, and land everyone there",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-487-home",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-487-home",
  "claimId": "f6071bfd-7425-4f7a-ae7b-c56560d3efe0",
  "startedAt": "2026-11-02T18:11:06.7233766+05:00",
  "updatedAt": "2026-11-03T17:03:20Z",
  "completedAt": "2026-11-03T17:03:20Z",
  "fixCount": 9,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: SDEV-447 is the patient portal home and SDEV-413/489 is the Schedule page; SDEV-487 adds a new staff /home route and sign-in landing",
  "changeRequest": {
    "provider": "github",
    "id": "560",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/560",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-487-4-side-panel",
    "title": "[4/4] SDEV-487: a side panel beside the Schedule: Needs you and Tomorrow",
    "updatedAt": "2026-11-03T17:03:23Z",
    "mergedAt": "2026-11-03T17:03:20Z",
    "closedAt": "2026-11-03T17:03:20Z"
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
9. Fixed historical-read regression: Needs you counts only the last 30 clinic days from projected status/reference fields, with no patient reads or note bodies. Review lists and patient names load only when opened; explicit selected-date review still supports older visits. One-minute freshness avoids focus-burst re-reads.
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
- Bounded-read fix: 63 targeted tests passed across review loader, hook DOM fixture, and Schedule list tests; projection-aware mock proves no patient reads until open and bounded date search. Scoped Biome and git diff --check passed. External-model review was rejected by automatic approval, so no independent review occurred. Pushed #560 at 2ac3f96d7 and matching umbrella a604a9bfb.
- GitHub verification: PRs 557, 558, 559 and 560 each passed both Repository checks/validate and agent harness/check at their latest pushed heads: db0f1e8fa, d24643f17, 1b86f4b03 and 2ac3f96d7. Umbrella remote branch matches local a604a9bfb; closed PR 556 shows checks for an older head, not that latest branch commit.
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
- 2026-11-03T19:15:01.9796045+05:00 — Nine in-stack review threads resolved and fixes pushed through PRs 557-560 in order; umbrella 48a392cd6 matches stack tip 533680da4. Performance thread remains open for its requested separate PR: current contracts cannot page 25 rows while preserving exact filtered totals and To do ordering; query/page/aggregate design research completed. Latest CI: 557 passed, others pending after assertion fix propagation.
- 2026-11-03T19:16:26.7116142+05:00 — Change-request branch mismatch accepted: The umbrella PR 556 was closed externally; the umbrella branch is preserved and the active stack tip 560 owns the delivered feedback fixes.
- 2026-11-03T21:18:59.5833882+05:00 — Change-request branch mismatch accepted: SDEV-487 umbrella branch is preserved; active stack tip 560 holds its review fixes.
- 2026-11-03T21:43:47.2116726+05:00 — Latest feedback fixes are pushed and all four open stack PRs are green. Merge order remains 557 -> 558 -> 559 -> 560; do not squash the first three. Umbrella PR 556 was closed externally; its branch remains preserved and updated at a604a9bfb.
- 2026-11-03T21:43:48.6676479+05:00 — Rebuilt the umbrella preview container at a604a9bfb on localhost:3002. Container source hashes matched the changed review loader, hook, workspace and panel; signin and proxied API health returned HTTP 200. No browser validation performed for the bounded-read fix.
- 2026-11-03T21:43:49.9929378+05:00 — Performance follow-up is researched only, not implemented: parallelize independent encounter/paperwork/eligibility reads; load Calendar on demand; set explicit query freshness; give Tomorrow a lighter loader; then design server pagination preserving search, ascending order, To do groups and exact totals. Preview uses next dev, so cold compilation must be measured separately from production latency. Task remains open awaiting stack review/merge.
- 2026-11-03T17:03:20Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/1OTAjRLJa6PfzWrGW_hn9gKx9PnfAxPNzRFqP4OvucvI/play?usp=sharing

A side panel beside the Schedule list: **Needs you** (Inbox tasks, unfinished visits) and **Tomorrow** (how many visits are ready, what is missing, and a way to tomorrow's To do). From `xl` up the cards sit beside the list; below it, two buttons open them in a sheet.

**Prototype:** [Schedule landing](https://claude.ai/artifact/K5bdLaMAoCi8z2CigNkkFH)

## Screenshots

Synthetic seed data, receptionist account, 1440 px wide.

**Opening view**

| Before (`dev`) | After |
|---|---|
| <img alt="Opening view, before" src="https://github.com/user-attachments/assets/a388b6b0-b8e9-4d78-9454-ff5da4fb646d" /> | <img alt="Opening view, after" src="https://github.com/user-attachments/assets/200051ab-7f3c-490c-a616-fa0d9797885c" /> |

**Loading outline**

| Before (`dev`) | After |
|---|---|
| <img alt="Loading outline, before" src="https://github.com/user-attachments/assets/54da9f11-56f0-4012-926d-8f5910dcb0d2" /> | <img alt="Loading outline, after" src="https://github.com/user-attachments/assets/4a9e741c-ecd0-4d60-b571-db22d5ddc7e3" /> |

## Review order

1. `_lib/tomorrow.ts` and `tests/today-tomorrow.test.ts`: tomorrow's readiness, counted as the Missing chips count gaps.
2. `_hooks/use-today-data.ts`: tomorrow's visits come from the days shown when they hold tomorrow, else one read keyed like the Day view's read-ahead; visits running in from tonight are dropped.
3. `components/staff/use-inbox-alerts.ts`: `useInboxCount` split out so the sidebar and the panel share one query; it also says when a count has settled.
4. `_components/today-panel.tsx`: the cards, the narrow-screen sheet, and the loading outline.
5. `_components/today-workspace.tsx`: builds the panel's data and lays the rail beside the list.
6. `_components/today-placeholder.tsx`: the loading page holds the panel's places.
7. Tests in `tests/today-list.dom.test.tsx` and `tests/today-list-rows.dom.test.tsx`.

Schedule paths are under `apps/web/src/app/(staff)/schedule/`.

## Review notes

- No new API. In 5-day, week and month views tomorrow is already read, so no second request is made.
- Needs you keeps Inbox and Unfinished counts clinic-wide, independent of the list search and dates. Unfinished is explicitly limited to the last 30 clinic days; the background count requests only status and reference fields, never patient demographics or note text. Either failed read shows Retry. Its Unfinished action clears list filters and opens that same recent queue; the regular Unfinished tab remains scoped to the selected dates and reads older visits only when opened. Recent results remain fresh for one minute to avoid repeated reads on window-focus bursts.
- Open tomorrow is hidden when the shown days already hold tomorrow, and the header already offers Back to today, so the card never repeats it.
- Open tomorrow opens To do for the desk (each visit has its own Verify or Resend there) and All for clinicians, who have no getting-ready steps.
- Verify all and Resend all are left out: from the browser they would be many calls and many toasts. They need a batch API in their own change.
- Insurance rows show only where the clinic has insurance checks set up, as elsewhere on the Schedule. Inactive plans have their own line and are excluded from preparation the desk can still complete. The readiness meter reuses the shared ProgressBar with the same success colour and animation.
- Schedule paging and loading performance remain a separate follow-up, as requested in review; this stack does not claim to fix whole-range loading.

## Stack and merge order

Step **4/4**, split by area from umbrella [#556](https://github.com/Summit-EHR/summit-ehr/pull/556) at `2bb7798fa`. Base: [#559](https://github.com/Summit-EHR/summit-ehr/pull/559). The umbrella stays open for whole-diff review; do not merge it. The top of this stack matches the umbrella exactly.

Merge in order: initials → Schedule list → visit sheet → side panel. **Use a regular merge commit for steps 1–3; do not squash while a later branch depends on them.** Only step 4 may be squashed after its predecessors are merged.

### Review sequence

1. [#557 — Avatar initials skip a leading title](https://github.com/Summit-EHR/summit-ehr/pull/557)
2. [#558 — The Schedule opens on To do, with icon-first rows](https://github.com/Summit-EHR/summit-ehr/pull/558)
3. [#559 — The visit sheet shows its provider, with icons](https://github.com/Summit-EHR/summit-ehr/pull/559)
4. [#560 — Side panel: Needs you and Tomorrow](https://github.com/Summit-EHR/summit-ehr/pull/560)




<!-- engineering-memory:change-description:end -->
