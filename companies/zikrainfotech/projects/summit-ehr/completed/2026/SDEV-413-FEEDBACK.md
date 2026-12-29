<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-413-FEEDBACK",
  "title": "Today page feedback: shared date range, schedule hours, filter text, needs-review tab",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-413-today-feedback",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "241c05aa-2e83-4135-97fb-09a9ee40e948",
  "startedAt": "2026-10-27T17:10:46.7336027+05:00",
  "updatedAt": "2026-12-29T22:26:33.2551404+05:00",
  "completedAt": "2026-10-29T14:34:20.5244656+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fixes after SDEV-413 split PRs merged; new branch from dev",
  "changeRequest": {
    "provider": "github",
    "id": "489",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/489",
    "state": "closed",
    "isDraft": true,
    "sourceBranch": "fix/sdev-413-today-feedback",
    "title": "SDEV-413: Today feedback (review umbrella)",
    "updatedAt": "2026-11-18T14:33:09Z",
    "mergedAt": null,
    "closedAt": "2026-11-18T14:33:09Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-413-FEEDBACK: Today page feedback: shared date range, schedule hours, filter text, needs-review tab

## Summary
<!-- engineering-memory:summary:start -->
Schedule feedback fixes now remember date ranges, keep views current, clarify unfinished visits and support rebooking; all six split PRs have merged.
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
- Review PRs 490 through 494 in order; finish targeted verification and push before moving on; revisit CI after the complete feedback lap. Preserve stack branches and do not merge.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-27T17:10:46.7336027+05:00 — Task claimed.
- 2026-10-27T17:30:19.6757566+05:00 — Problem: user feedback on /today - List was one day only, span not remembered, Schedule showed few hours and no scroll to now, Visit types filter text overlapped, Needs review sat above the page
- 2026-10-27T17:30:24.8863058+05:00 — Root cause filter overlap: filter-menu rows had a fixed h-7 height, so wrapped labels ran into the next row
- 2026-10-27T17:30:28.7343220+05:00 — Root cause schedule hours: card was content-height with fixed 3.25rem hours, and the grid always scrolled to a fixed 7 AM
- 2026-10-27T17:30:32.5138820+05:00 — Decision: first-visit span = Month (user said 30 days); span remembered per clinic+profile in localStorage; date not remembered, reopens on today
- 2026-10-27T17:30:39.5733071+05:00 — Decision: list month read split into 16-day searches (API cap 31x24h breaks on a 31-day month with a fall-back hour) and deduped by id
- 2026-10-27T17:30:42.8425812+05:00 — Fix 1: shared span store schedule-range.ts; RangeNav reuses ScheduleNav in a headless EventCalendar; list groups days into titled sections
- 2026-10-27T17:30:48.2784636+05:00 — Fix 2: schedule card flex-1, fillTimeGridHeight with --ec-hour-height-min 2.5, scrollToHour = clinic hour before now
- 2026-10-27T17:30:53.2421012+05:00 — Fix 3: filter-menu rows min-h-7 with wrapping labels; Fix 4: Needs review tab with count, refetch every 60s
- 2026-10-27T17:30:56.6392236+05:00 — Checks: tsc clean; biome clean on changed files; Today tests, schedule-calendar/load/setup DOM, grid-hours, filter-bar all pass; no browser check
- 2026-10-27T17:30:59.5417401+05:00 — Sol 6.1 read-only audit: 8 findings; took #5 (range dedupe) and #8 (review freshness); rest reported to user as follow-ups
- 2026-10-27T17:31:02.5478773+05:00 — Commit 61e95622a on fix/sdev-413-today-feedback; not pushed, no PR yet
- 2026-10-27T17:34:02.1682050+05:00 — Codex Sol second opinion found 3 real issues (calendar error hid Needs review, empty day auto-switched a Needs review link to Schedule, now line lost at a day/page boundary); all fixed, boundary covered by a new test that fails before the fix
- 2026-10-27T17:34:06.4458947+05:00 — Handoff: amended single commit on fix/sdev-413-today-feedback, not pushed, no PR; browser check and after screenshot still owed
- 2026-10-27T17:41:25.5918102+05:00 — Audit follow-ups: fixed schedule minute refresh, open-card reconcile (also fixes linked visits lacking status), schedule dedupe, copy join link before send; rejected #1 (desk never starts visits, tested design); #7 rebook persistence needs a product decision
- 2026-10-27T17:48:48.3916406+05:00 — Codex delta review: in-flight reload could swap the visit under an open reschedule (fixed by freezing while editing); rebook read never refreshed and read full history (fixed: minute refresh, one record per no-show)
- 2026-10-27T17:48:51.4179626+05:00 — Rebook rule (user chose derive): no-show is rebooked when the patient has a later pending/booked/arrived/checked-in/fulfilled visit in the clinic
- 2026-10-27T17:48:54.8970530+05:00 — Handoff: single amended commit on fix/sdev-413-today-feedback, not pushed, no PR; browser check and after screenshot owed; today-sheet DOM test flaked once, passed 3 reruns
- 2026-10-27T17:57:20.3875903+05:00 — Today UI/UX pass: Needs review tab uses the list grid; past-day rows read Didn't arrive/Not seen/Left open, count as Done, no Missing chips
- 2026-10-27T17:57:23.2346549+05:00 — Month list opens on the page with today; empty Today band keeps the now line
- 2026-10-27T17:57:26.0297084+05:00 — Browser-checked /today List Month and Needs review as a provider; fixed a TDZ crash found there
- 2026-10-27T17:57:29.2776118+05:00 — Checks: tsc 0; 11 Today test files pass incl. new past-day status test
- 2026-10-27T18:09:16.4173953+05:00 — Date range now applies to every tab: Needs review reads the shown dates up to today and follows search and filters; Needs me adds later days' get-ready steps
- 2026-10-27T18:09:18.6603678+05:00 — Codex review of the UX delta: 1 real issue (empty Today band lost at an exact page boundary), fixed with a test
- 2026-10-27T18:33:04.2432644+05:00 — Any filter change now returns the list to the All tab
- 2026-10-27T18:50:36.9389467+05:00 — Codex Astra audit of /today: 3 P2 + 2 P3, all confirmed and fixed (sticky local rebook mark, cross-range review placeholder, overnight carry-in visits counted but not shown, unstable join-link Map/Set defeating the visits memo, per-day date scans)
- 2026-10-27T18:50:40.3395960+05:00 — Also: rebook reads refresh only while today is shown; ref write moved out of render in schedule-calendar
- 2026-10-27T18:50:43.1340522+05:00 — Wording: tabs renamed To do and Unfinished; empty and loading messages follow; e2e encounters-list spec updated, not run
- 2026-10-27T19:38:16.6890693+05:00 — Dedupe commit: shared calendar preference store, calendarSearchRanges + distinctAppointments reused by Today, shared list styles, dayTitle, clockTime; 76+/159-, 156 targeted tests pass
- 2026-10-27T19:47:55.6706943+05:00 — Split plan written: 5 stacked PRs by type (shared components, schedule span, Today range, Unfinished tab, row actions); waiting for go
- 2026-10-27T19:57:33.3671755+05:00 — Split opened: umbrella #489; #490 shared components, #491 schedule span, #492 Today range, #493 Unfinished tab, #494 row actions; each branch typecheck, lint and area tests passed locally; tip equals umbrella
- 2026-10-27T20:03:31.7896838+05:00 — CI green on #489-#494 (validate, check); handed to lead review
- 2026-10-27T20:13:25.6705703+05:00 — Codex Sol review round 1: 2 real findings fixed (schedule open-at-now hour frozen per zone; Unfinished unfiltered under a filter when list unread); merged up the stack, umbrella synced
- 2026-10-27T20:20:03.7622494+05:00 — Codex Sol dedupe/poteto round 2: 3 applied (DayNav reduced to its placeholder, dead relativeDay removed, needsMe required); #490 #491 #494 nothing to change; pushed, umbrella synced
- 2026-10-27T20:25:40.7200528+05:00 — After both Codex review rounds: CI green on #489-#494 at their new heads; handed back for lead review
- 2026-10-27T20:41:40.2810996+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-413-FEEDBACK-after.png
- 2026-10-27T20:43:53.6142211+05:00 — Follow-ups pushed: loading header draws RangeNav (no shift, checked in browser), useScheduleSpan DOM test (3 cases); stack merged forward, umbrella synced
- 2026-10-27T21:56:51.1965839+05:00 — Review videos with a drawn cursor recorded and passing for #490-#494 (local only, not published)
- 2026-10-27T21:56:58.9875409+05:00 — Part 6 3a46cc5d6: Today renamed to Schedule at /schedule, List | Calendar at ?view=calendar, /today redirects; cherry-picked to umbrella; not pushed
- 2026-10-27T22:02:03.1367365+05:00 — Review videos published to #490-#494 descriptions (all passed, synthetic data)
- 2026-10-27T22:17:59.1002524+05:00 — Ready for review: parts #490-#494 green with review videos; part 6 rename committed locally, not pushed; #489 umbrella stays open
- 2026-10-27T22:20:24.0911791+05:00 — Part 6 pushed as #499 (base part 5); umbrella #489 updated with the rename and converted to draft
- 2026-10-27T22:27:35.0614418+05:00 — Status check: umbrella #489 (draft) and split PRs #490-#494 plus #499 [6/6] (Today becomes Schedule at /schedule, base part 5) all open; umbrella body still lists five parts and does not mention #499
- 2026-10-27T22:29:33.3616094+05:00 — Umbrella locally merged with origin/dev and #498 (SDEV-464 hide Assistant) at 0163fb06f, web rebuilt; not pushed
- 2026-10-27T22:48:47.0276690+05:00 — Pager spacing (#492) and Unfinished rows (#493: Unsigned/Left open, Sign note/End visit, quiet until hover) pushed and merged forward; Codex reviews approved both, test gap closed
- 2026-10-27T23:01:23.3188625+05:00 — Task rebound: Continue the existing feedback task in its umbrella checkout
- 2026-10-27T23:06:27.2065077+05:00 — Date and span changes now select All while preserving filters in List and Calendar. Shared navigation and date picker block future ranges and dates using clinic time. Verified 43 focused DOM tests and targeted Biome checks; no browser check or push performed.
- 2026-10-27T23:09:53.3837673+05:00 — Task resumed.
- 2026-10-27T23:13:49.8782265+05:00 — Codex Sol medium reviewed #490-#494 and #499: 2 approved, 4 real findings fixed and pushed (settings reread after poll, walk-in books today, Not begun reason, rebook refetch); titles now n/6
- 2026-10-27T23:21:30.0815955+05:00 — Implemented List Today, Last 7 days, Last 30 days and custom date ranges with per-clinic/person persistence, exact range loading, future-date limits, Apply/Cancel and All-tab reset. Calendar retains grid layouts and updates shared dates on navigation. Large-range requests run sequentially and stop remaining parts when dates change. All 75 targeted reported tests and 14-file Biome checks pass; independent Sonnet 5.5 medium review found a Next navigation edge case and range-load concern, both addressed, with no remaining findings in focused follow-up. No typecheck, build, browser validation or product push performed.
- 2026-10-28T16:27:50.2168606+05:00 — PR feedback lap 490-494: 490 has no feedback and green CI; 491 storage-event subscription fix pushed as 825961788, 9 targeted tests and Biome pass, thread resolved. Saved sequential feedback then CI lap preference in shared WSL Codex and Claude profile.
- 2026-10-28T16:35:11.8794107+05:00 — PR 492 pushed as 49769f94d; all five review threads resolved. Shared calendar search, view list and date stepping; preserved current-day walk-in offers and accurate past waiting wording. 99 targeted tests, schedule and refresh checks, Biome and read-only Sol review passed. Existing tel-link test navigation caused test pollution and was isolated without changing app behavior.
- 2026-10-28T16:39:35.8881838+05:00 — PR 493 pushed as ff85f9b15; three review threads resolved. Unfinished polling now runs only on the visible list tab; range type and labels are shared. 55 targeted tests plus 33 Today list tests, Biome and read-only Sol review passed.
- 2026-10-28T16:44:43.4350504+05:00 — PR 494 pushed as 3ee36276c and both threads resolved. Rebooking snapshots preserve known answers and block unanswered or failed reads; searches grouped per patient. Eight query-state tests, five lookup tests, 34 list tests and Biome pass. CI lap: 491 and 492 green; 493 conflicts with updated 492 base; 494 checks running. Preparing 493 base-sync resolution for required merge approval.
- 2026-10-28T16:46:03.2265466+05:00 — Prepared exact PR 493 base-sync resolution in detached .worktrees/pr493-base-preview without changing the PR branch. One status-text conflict resolved by retaining shared labels. 104 targeted tests, targeted Biome and staged whitespace checks pass. Approval requested under Git and PRs merge rule. PR 494 check passed; validate still running.
- 2026-10-28T16:49:36.2000125+05:00 — T3 watcher confirmed both PR 494 checks passed on 3ee36276c. CI lap now has 491, 492 and 494 green. PR 493 still needs the prepared base-branch merge; approval remains pending. Stopping PR 494 watch at handoff.
- 2026-10-28T16:51:01.1575551+05:00 — User approved regular merge of updated 492 branch into 493 and push. Applied the prepared shared-label resolution; full merged tree exactly matches the preview that passed 104 targeted tests and lint. Pushed c7779ce4b to PR 493. No PR merged. PR 494 prior head 3ee36276c passed both checks; its watch stopped.
- 2026-10-28T18:37:24.1324484+05:00 — Resolved PR 499 conflicts by merging dev into the Schedule rename branch. Kept new rebooking and unfinished-status files under schedule, preserved both regression tests and the renamed shell route. Targeted tests: 43 list/rebooking and 1 redirect passed; Biome passed five conflict files; no remaining conflict markers. Pushed merge commit 79a048964.
- 2026-10-28T18:48:42.7204436+05:00 — PR 499 CI failed on an existing status-clock test because its first render crossed a 40 ms real-time expiry. Froze wall time during render and advanced it only after the pre-expiry assertion, preserving the real timer update check. The targeted test passed 20 consecutive runs and targeted Biome passed; production code unchanged.
- 2026-10-28T22:04:09.6710375+05:00 — Live GitHub refresh confirms all six feedback split PRs (490-494 and 499) merged on 2026-10-28. Draft umbrella PR489 remains open; original umbrella PR441 also remains open and must be preserved. The clean root checkout and its cached origin branch are both at 4b3ea4bc7, including clearer Unfinished rows, pager spacing and remembered visit-list date ranges. These later umbrella commits are not claimed as merged. No application checks were rerun.
- 2026-10-29T14:34:20.5244656+05:00 — Task closed as completed: Split PRs 490-494 and 499 merged into dev; umbrella 489 is review-only
- 2026-12-29T22:26:33.2551404+05:00 — Change request state refreshed: draft to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Feedback on the Today page. The date range now covers every tab and filter, open past work has its own Unfinished tab, and the schedule remembers its view and stays live. A few shared components also fit their content better.

This is the whole-diff review for the work. It is not merged. Five split PRs merge in its place.

Split PRs

- #490 [1/5] Shared components fit their content
- #491 [2/5] The schedule remembers its view and stays live
- #492 [3/5] Today's dates apply to every tab and filter
- #493 [4/5] Unfinished tab for open work, clearer tab names
- #494 [5/5] Rebooked no-shows stay rebooked; copy a join link

The top of the stack has the same content as this branch in every file this branch changes.

<!-- engineering-memory:change-description:end -->
