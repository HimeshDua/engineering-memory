<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-623",
  "title": "Inbox Improvements",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-623-inbox-views",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-623",
  "claimId": "a985c738-eb6e-412b-9a11-ae13f1953856",
  "startedAt": "2026-11-23T17:41:46.8090925+05:00",
  "updatedAt": "2026-11-26T22:54:59.6868756+05:00",
  "completedAt": "2026-11-26T22:54:59.6868756+05:00",
  "fixCount": 11,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches the inbox; matching branches are merged past work. New views-column navigation.",
  "changeRequest": {
    "provider": "github",
    "id": "1010",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1010",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/sdev-623-inbox-views",
    "title": "SDEV-623: Inbox redesign (Draft)",
    "updatedAt": "2026-11-26T12:40:07Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-623: Inbox Improvements

## Summary
<!-- engineering-memory:summary:start -->
Staff find Inbox views in one column beside the list, with record filters under each record and one New menu.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Inbox navigation is a tab bar plus a row of view chips plus per-record chips; views are hard to scan and the head wraps.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Follow the Summit Inbox Redesign canvas: views column (New, Mine, My role, Waiting, Asked by me, Records with sub-filters, Closed, Task kinds, Away), list head = title, count, search.
- User chose full canvas scope: record filters move into the column via a filter URL param, touching faxes, referrals and messages views.
- Main menu folds to its rail on /inbox; opening it there is a page-local choice, not persisted.
- Inbox opens on Mine when it has open work, else My role.
- New task dialog redesigned as a composer (direction B of the task-modal prototype, chosen by the user): title first, then Patient, Assign to, Due and Priority as one row of property buttons.
- Assign to shows staff photos via ProviderAvatar, and teams show up to three faces; Due offers Today, Tomorrow and Next week above the calendar; Priority is a flag menu, amber when urgent.
- Referral list: B (sections by next step) chosen; round 2 adds rows that move on action, calm Needs action, views and search kept
- Referral list B: Closed referrals stay in the list, folded by default
- Referral list B: sections sort the loaded page (100), like search; no server sort
- Faxes list moves to the same rows after the referral list ships
- Full one-list Inbox redesign dropped; adapted only Status-in-Filter and a Display button (order + Show closed, per browser) into the current lists,No group headings; views column keeps one row per record with a needs-action count
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. One InboxRowsSkeleton (inbox-row.tsx) in a thread row shape now loads Tasks, Messages, Faxes and Referrals; plain Loading text and the round-avatar conversation skeleton are gone (a74d4fbeb)
2. Empty views: list pane hides on wide (BLANK_LIST), EmptyPane is a grey Summi card with two guide rows and the view action (Send fax, New referral, New task, Open My role); narrow lists show the same card (8510a34ea)
3. Commit bar: a form commit (File fax, referral job save/send, Fax again) sits in a raised bar at the foot of the record pane; record actions stay in the top bar
4. FactNote: fax failure and unconfirmed notes are a tinted tray aligned with Open tasks, Call at the row end (was indented under the icon)
5. Retry-fax task: recipient row with Open fax record at its end; failure reason in the FactNote tray with Call; Why helper removed
6. CommitButton: icon + Ctrl/Cmd Enter on File fax, Fax again and referral job commits; retry error shown in the commit bar
7. Mark reviewed blink: chart-updates locked on background refetch; now only on a decision and its awaited re-read; pending reported in a layout effect
8. Commit bar: intake Mark reviewed, Add to chart/Skip and missing-pages Record/Complete move to the bar in the Inbox via a commit render prop
9. SectionLink: Open full intake / Open fax record moved to the section heading row; New menu keys F (Send fax) and R (New referral) beside C
10. Shortcuts menu: C popover chosen (artifact VL3mmrytLSTeq6D5193rc1); row under Away, ? key in the column, phone sheet at 15px scale
11. Inbox loading states are skeletons: referral and fax records, File/Retry/Referral job parts, reports, missing-pages form, fax page previews and the first Inbox load; dialog pickers keep short inline text
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- B head: tsc clean, biome clean on 8 files, 395/395 Inbox+tasks tests, then 80/80 inbox.dom after the name fix; Codex review found one real issue (title name read "Faxes : Needs action"), fixed with an aria-label
- Views tidy: tsc clean, biome clean on 3 files, 396/396 Inbox tests incl. new Clinic group test; no Codex review (small change)
- Header and width change: inbox.dom.test 81 pass; 8 related inbox and chart DOM files 151 pass; biome and tsc clean on edited files
- Referral progress: biome and tsc clean on edited files; referral-progress, referral-stepper, referrals-view and inbox DOM tests pass (bun test --isolate).
- tsc web clean; biome check errors clean on changed files; bun test --isolate inbox/faxes/referrals/messages view tests 196 pass; after review fixes inbox+messages 98 pass
- Codex gpt-6.1-sol review: 3 real issues (task Show closed stuck after Back, closed message link hidden, closed load error shown as empty), all fixed with tests
- Loading skeleton: biome on edited files, web tsc clean, faxes/referrals/messages/inbox dom tests 191 pass
- Empty states: biome + web tsc clean; faxes/referrals/messages/inbox dom tests 195 pass after one referral test update
- Commit bar: tsc clean; biome clean on 4 files; bun test --isolate faxes-view, file-fax, referral-job, retry-fax dom tests 92 pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-23T17:41:46.8090925+05:00 — Task claimed.
- 2026-11-23T18:03:29.6944074+05:00 — Commit 03097b5dc on feat/sdev-623-inbox-views: views column (inbox-views.tsx), filter URL param, New menu, default My role, main menu rail on /inbox; handbook updated.
- 2026-11-23T18:03:33.8249020+05:00 — Codex review (sol/medium): real bug fixed (filter leaked across views in navigate); rejected default-to-role-when-both-empty (Mine empty state already guides).
- 2026-11-23T18:03:37.9420149+05:00 — Checks: tsc, biome check, lint:css, ui-policy 13 pass; inbox.dom 68, faxes-view 31, referrals-view 49, messages-view 13, inbox-location 2, main-menu-rail 3, main-menu-state 2 all pass.
- 2026-11-23T18:03:44.2386391+05:00 — Not pushed; no browser check yet; before/after screenshots pending.
- 2026-11-23T18:23:48.5726116+05:00 — Branch web files copied into the :3000 web container on request (backups of the dev files in .tmp/scratch/sdev623-3000-backup); restore with docker cp from the main checkout and delete inbox-views.tsx there.
- 2026-11-23T18:56:35.6032587+05:00 — Task resumed.
- 2026-11-23T19:08:26.0175423+05:00 — PatientPicker search moved into an exported usePatientLookup hook so the composer's Patient button reuses it; behaviour unchanged.
- 2026-11-23T19:08:31.5661910+05:00 — :3000 also carries new-task.tsx, task-properties.tsx and patient-picker.tsx; restore patient-picker from the backup and delete task-properties.tsx in the container.
- 2026-11-23T19:08:45.3011577+05:00 — Before screenshot (New task modal): C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-623-modal-before.png
- 2026-11-23T19:28:07.2648850+05:00 — Referral detail prototype: cleaner Next step first chosen; ready for the referral owner to review before any code
- 2026-11-23T19:38:55.8075845+05:00 — Codex review (Sol/medium) of the composer: fixed a lookup error hidden by No patient and missing focus rings on Title and Details; rejected the Next week change, which would make it equal Tomorrow on Sundays
- 2026-11-23T19:38:59.7506871+05:00 — Composer committed as cec79fec8; tsc, biome and inbox + tasks-module DOM tests (79) pass
- 2026-11-23T19:39:03.8705226+05:00 — Referral list prototype published with Today, A quiet rows, B by next step (pick) and C progress rows
- 2026-11-23T20:03:12.1020587+05:00 — Commit b68555e55: referral list grouped by next step (Needs action, Waiting, Drafts, Closed folded) and the referral detail next-step card; Cancel moved to a menu; letter starts closed.
- 2026-11-23T20:03:20.1736081+05:00 — Codex focused review found 2 real issues (Closed fold hid the auto-opened row; row slides replayed after the narrow-screen detail); both fixed. Checks: tsc, biome, 149 referral DOM tests and 60 referral logic tests pass.
- 2026-11-23T20:10:57.4975026+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-623-referrals-after.png
- 2026-11-23T20:11:03.9690186+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-623-referrals-after-2.png
- 2026-11-23T20:12:18.2726296+05:00 — Commit 69e05cf94: an incoming referral waiting to be accepted now says a provider or clinic admin accepts it, for readers who cannot (found in the after screenshot).
- 2026-11-23T20:24:02.3278516+05:00 — Commit f4edb4ef3: Faxes list grouped by next step (Needs action, Sending, Done folded), sharing the referral section header and row slides; Codex review found 3 real issues (focus return from a folded row, missing status, page count in the row name), all fixed; 85 list tests pass.
- 2026-11-23T20:24:11.4934153+05:00 — Referral detail calmer prototype for review: https://claude.ai/artifact/SB9M6GV92PCF75zmh74mQE (one amber line, document picker for Attach report, Change visit date in the menu).
- 2026-11-23T20:35:38.7323916+05:00 — Commit 724de6b17: calmer referral next step (grey or amber card, Attach report as a chart-document list with drop zone, Change visit date in the menu, Urgent flag, outline Call, no repeated late date); Codex review found 1 real issue (unsupported dropped files vanished), fixed; 112 tests pass.
- 2026-11-23T20:35:44.3760687+05:00 — Fax detail calmer prototype for review: https://claude.ai/artifact/3n8bEycQeuhbvWPj8MUZjp (next-step card on fax pages, File fax in the card, Done newest first).
- 2026-11-23T20:41:55.9886653+05:00 — Fax detail next-step card (to file, not confirmed, not delivered, sending); header calmer; Done newest first with grey flag; Codex found one real issue (double cards on odd inbound statuses), fixed; commit a46dd8463, on :3000
- 2026-11-23T21:06:14.3926056+05:00 — Tasks moved into the fax/referral frame: no tiles, flag rows, amber late, Needs action/In progress/Waiting/Done sections, RecordSummary header, next-step card, self-harm alert with Hand off to a clinician; Codex found 2 real issues (Done view hidden from j/k, hidden tabbable link in chart), fixed; commit aaecc9c99, on :3000
- 2026-11-23T22:17:43.8721817+05:00 — Detail frame from the v8 prototype: shared detail-frame.tsx (action bar with path, n/N, prev/next, primary last with E; facts column with Property rows). Tasks use it via InboxDetail frame prop; chart keeps the old layout. Faxes and referrals in progress.
- 2026-11-23T22:31:15.3762704+05:00 — Committed 8273f3259 (side menu) and 112f53aa1 (detail frame for tasks, faxes, referrals). Codex review: real bug fixed (keys acted on picked, not shown task); referral strong action left in its next-step card on purpose. Checks: tsc, biome, 374/374 inbox DOM tests. Copied to :3000 at the user request; backup in .tmp/scratch/backup-3000-sdev-623-2224.
- 2026-11-23T22:54:42.2958046+05:00 — f01ed51e0 referral strong step in bar; calmer referral record and rows committed after Codex review (real finding fixed: inbound letter had no attachment row). Referral tests all pass. On :3000.
- 2026-11-23T23:24:17.7184969+05:00 — Long lists: statuses moved into the views column (one status per list), filter menu beside search with facet counts; Codex review found 4 real issues (link status past loaded pages, new record under old status, Only counts, Specialty hiding), all fixed with tests; 203 affected tests pass
- 2026-11-23T23:34:31.6074504+05:00 — Task list gets the same filter button (Kind, Assigned to, Urgent/Overdue), per-view picks; Task kinds fold removed from views column; Codex found 1 real issue (picks returned on revisiting a view), fixed with test
- 2026-11-24T00:46:00.2040453+05:00 — Task bar: Cancel task and Booked elsewhere are quiet word buttons, no more-menu (8c2f56a04)
- 2026-11-24T00:46:05.9668642+05:00 — Referral bar: Change visit date and Cancel referral are quiet word buttons, no more-menu (b325f78dc)
- 2026-11-24T14:21:12.2778726+05:00 — Prototype: Send fax and New referral as composers (A compact, B paper beside), https://claude.ai/artifact/JwkzvazUYKzu7B6uoxUerk; no code yet
- 2026-11-24T14:58:56.1980907+05:00 — Send fax and New referral rebuilt as compact composers (layout A) sharing composer-parts.tsx; Codex review found 2 real issues (hidden documents load failure, dangling aria-describedby), both fixed; 210 tests pass across 7 suites; copied to :3000.,Task bar Cancel task / Waiting on and referral bar Change visit date / Cancel referral are icon buttons with tooltips.
- 2026-11-24T15:18:28.2951250+05:00 — Prototype: a late task says late 3 times (row, amber next-step card, Due); 4 options to say it once in the detail, published as an artifact; awaiting pick.
- 2026-11-24T15:55:00.0422987+05:00 — Fax and referral rows now share the task row layout (shared LIST_ROW classes, one blue selection, late in amber); a fax with a patient leads with them and says From/To office below.
- 2026-11-24T16:04:51.1776043+05:00 — Late times in Inbox and chart task lists and referral rows now read dark and bold (option A); amber kept for the urgent flag. Detail Due property unchanged.
- 2026-11-24T16:06:05.5727291+05:00 — Fax rows: Not confirmed status word reads dark in the list, not amber; red kept for Not delivered, amber for the urgent flag.
- 2026-11-24T16:15:54.6304089+05:00 — Fax rows say how late their open job is (file-fax, retry-fax), dark like tasks; unconfirmed faxes have no job and keep their date. List titles hidden beside the views column; narrow screens keep the views button.
- 2026-11-24T16:38:07.5404935+05:00 — Inbox task lists no longer draw group headings (decision: no in-list separators in any Inbox list); rows say In progress / Waiting themselves; closed work behind one Show N closed button.
- 2026-11-24T16:50:50.7872931+05:00 — Messages list: longest wait first (reply-owed Task, open threads only), then answered newest first; two-line MessageRow with owner face; chart keeps the shared ConversationRow. Codex review found 3 real issues (closed threads waiting, partial previews, auto-open timing), all fixed.
- 2026-11-24T16:50:55.4154095+05:00 — Referral bar Call is an icon link with the number in its tooltip and name.
- 2026-11-24T17:40:37.7086381+05:00 — Pushed feat/sdev-623-inbox-views (39 commits): filter chips, message header, tinted Status chips; no PR yet
- 2026-11-24T17:42:43.9590274+05:00 — Opened umbrella PR 1010 into dev; to be split before merge
- 2026-11-24T18:02:40.1513717+05:00 — Views column: record statuses now open and fold with a 200 ms Base UI height transition (option D picked from the views-column prototype); measured smooth on :3000.
- 2026-11-24T18:06:32.8025709+05:00 — CI validate failed on 2 unhandled errors after fax-note-picker.dom.test (popover close rendered after teardown); test now flushes and asserts the picker closed. Pushed e7f903ebd.
- 2026-11-24T18:16:12.5353209+05:00 — Referral stepper option A: Report short label in the stepper, dates never wrap, step marks top-aligned, current strip solid in its tone (shared StepBar; dark tint read grey). Checked on :3000 in both themes.
- 2026-11-24T18:27:11.9376489+05:00 — Away from messages polish: header and rows share one edge, regular-weight choices, month named once (Nov 24-25), calendar view sized by the calendar with an inset footer. Hand off menu unchanged: the duplicate name is two separate local staff profiles.
- 2026-11-24T19:05:29.2355180+05:00 — Hand off menu: people show their staff photo (initials until one is added) and teams show the Settings role icon at the same 20px size.
- 2026-11-24T19:45:56.4501818+05:00 — Empty states: wide Inbox pane shows Summi card with reason and next step; list keeps one line; narrow unchanged (tasks, faxes, referrals, messages)
- 2026-11-24T19:46:01.3824236+05:00 — New task now opens a view that lists it (current, own queue, Asked by me, All) and clears search and filters; referrals already landed in their status
- 2026-11-24T19:46:05.8348017+05:00 — Codex focused review found 2 real issues (hidden refresh error, filtered-out new task); both fixed. Checks: tsc, biome, inbox tests 389 pass, :3000 shots and a real task and referral create
- 2026-11-24T19:48:17.8427587+05:00 — Pushed e14496981 and 9cfce023e to PR 1010; PR body lists empty states, new-task landing and Hand off photos
- 2026-11-24T20:03:48.9903807+05:00 — Dedupe 9a5931fc3: useDetailPane, loadFailed, durationWords, isLongWait, UrgentFlag, ComposerHeader in New task, unused exports dropped; 140+/209-; 443 tests pass; Codex focused review no findings
- 2026-11-24T20:30:20.4691597+05:00 — PR video (kit, head 9a5931fc3): views column motion + New task lands, both passed; 40 s with drawn cursor; not published yet
- 2026-11-24T20:34:38.3502663+05:00 — PR video published to PR 1010 description (head 9a5931fc3)
- 2026-11-24T21:16:00.1298203+05:00 — Away banner fix committed on umbrella (428983cbb), not pushed: stacked line, note and End early in the narrow column.
- 2026-11-24T21:16:06.8865071+05:00 — Split paused: local branches feat/sdev-623-split-1-tasks, -2-composers, -3-records, -4-views; tip equals umbrella; nothing pushed, no PRs yet.
- 2026-11-24T21:50:35.8712826+05:00 — Task pane says each fact once (feee872d6): kicker, two-step bar, Created, patient name and lone history line dropped in the framed pane; referral task uses the shared attachments list and an Open referral link. Codex review found nothing; inbox and referral-job tests pass.
- 2026-11-24T22:07:44.0689722+05:00 — Record actions moved beside the title; breadcrumb strip and 1/1 arrows removed (b044d0070); user approved on :3000
- 2026-11-24T22:44:45.8900882+05:00 — Calmer layout (1944741c4): views fold to an icon rail ([), facts row under the title with Details panel on request (i), search icon (/); one ListHead replaces 4 list heads; Codex review found 3 issues (remount lost note, search hid New, Esc focus), all fixed; 403 inbox tests pass
- 2026-11-24T23:00:06.0818852+05:00 — User approved on :3000 (785cf6da2): views column open by default (fold kept), facts as plain text under the title line, Details panel on request (i), search field beside the open column and icon only when folded/narrow
- 2026-11-24T23:09:50.5603175+05:00 — User approved (198759a8d): Details panel opens by default at 2200px+ until the reader chooses, animates its column width, and gives way to the facts row on narrow record panes
- 2026-11-24T23:10:27.9725525+05:00 — Live status 2026-11-24: PR 1010 open, checks green, waiting for review.
- 2026-11-25T14:48:21.6904021+05:00 — List head direction B built (b3ae90f33): every head control 28px, New after search and filter, title shows the view bold and its status quieter; prototype https://claude.ai/artifact/H6FTNKgUGipFDBn8Q29Ybh
- 2026-11-25T15:05:05.9237126+05:00 — Views column tidied: Messages count in ink like other waiting counts, last group renamed Clinic with All tasks first, Away from messages is a 28px views row; prototype https://claude.ai/artifact/ErZdPE8kKFXvgdyv45psrd
- 2026-11-25T16:40:29.5866006+05:00 — Header: self-harm is a short red flag beside Urgent (role alert), not a sentence line; intake review title shows its kind alone; open task, fax and referral records drop max-w-2xl (967dae8c3)
- 2026-11-25T17:17:13.3524014+05:00 — Referral record: the centre step bar is gone in the Inbox; the Details panel leads with a Progress list (done steps dated, awaited step ringed, Late in amber) and drops Status and Report due. The row under the title and the chart keep the old status chip and stepper.
- 2026-11-25T17:21:08.5225204+05:00 — Referral Progress list animates like the step bar: the green line sweeps down step by step on open, marks crossfade (ring, disc, tick, dot), reduced motion honoured.
- 2026-11-25T17:23:50.6230880+05:00 — Referral Progress polish: rows match Details inset and pitch, done steps in foreground, not-delivered is a red X mark with later steps dimmed, failed date as day with time in tooltip.
- 2026-11-25T17:32:55.2296759+05:00 — Fax next-step notes: FactNote takes a tone (warning or danger); a failed fax shows its reason in red, without repeating the Not delivered chip; the icon carries the tone over body text; the Call button is small and sits under the sentence.
- 2026-11-25T18:28:36.6625395+05:00 — Before screenshot (status rows in views column): C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-623-before.png
- 2026-11-25T18:52:12.0821220+05:00 — Records are one screen: Details panel removed; facts in a row under the title, referral step bar shown in the Inbox (88a266ce8). Panel toggle, i key and 2200px auto-open gone.
- 2026-11-25T18:54:40.3309781+05:00 — Committed b965f09ee: Status in each record list Filter, Display button (order + Show closed), views column status rows removed; not pushed
- 2026-11-25T19:10:26.0986607+05:00 — Pushed feat/sdev-623-inbox-views to d631d91bc (PR 1010), includes b965f09ee Status filter + Display
- 2026-11-25T22:00:36.8508207+05:00 — Rule builder (is/is not, all/any, rules in URL) and saved views API (0061_inbox_views, /v1/inbox-views) committed 687c62ac2, 98c16fe13; Codex deep review found 3 real web bugs, all fixed
- 2026-11-25T22:10:50.1852675+05:00 — Rule builder and saved views dropped at Himeshs request; reverted (ea1f11f1a, 624b52602, 2589920c5); local inbox_views table and 0061 history row removed
- 2026-11-25T22:13:51.2502482+05:00 — Safety call closes only through Reached (53c0ca163); reply tasks left out of task lists (49460e2f7),Codex review (Astra/high) of both: one real issue, the sidebar count still includes reply tasks, so a reply-only reader sees 1 and an empty task list
- 2026-11-25T23:03:53.1682672+05:00 — Live status 2026-11-25: PR 1010 still open, checks green, waiting for review.
- 2026-11-26T14:10:47.9033427+05:00 — Reply count fix (dc6dfc5b3): empty Mine/My role names replies owed and opens Messages; staff work read returns replies; toast says new items.
- 2026-11-26T14:12:21.8972570+05:00 — Pushed: All tasks count and every role named (05ef2bd68), composer file-kind icons and calmer upload row (0df0d4333), c/a Inbox shortcuts (6d6bf19f1), Assigned to filter photos (f554addf6).
- 2026-11-26T14:49:48.9538550+05:00 — Away control: once time away is saved, the trigger's plane flies a loop with a dashed trail and fades (1.9 s); skipped under reduced motion. Committed on feat/sdev-623-inbox-views, not pushed. Checks: away-control dom test 5 pass, biome, stylelint, tsc clean; ui-policy fails only on another session's uncommitted detail-frame.tsx.
- 2026-11-26T15:05:09.1298029+05:00 — Local fix (not code): fax_resends was owned by summit_local_admin so resends failed with permission denied; ALTER TABLE owner to summit_app on local postgres
- 2026-11-26T15:05:28.2820829+05:00 — Phone layout A built in 220123c02: record Back + steps on top, 44px action dock, views/New as bottom sheets, swipe right to finish plain Done jobs with Undo; blocked rows spring back with a toast.
- 2026-11-26T15:05:32.8232228+05:00 — Codex review (sol/medium) found 4 real issues (empty dock, unwrapped dock buttons, viewport vs Inbox width, second-finger swipe); all fixed. Checks: tsc, biome check on edited files, 5 inbox test files 205 tests pass.
- 2026-11-26T15:16:42.2279354+05:00 — Pushed feat/sdev-623-inbox-views up to 81e3c9ee6 (commit bar, fax notes, commit buttons, intake bar and blink fix)
- 2026-11-26T15:31:05.6400057+05:00 — Phone polish pushed (b93815094, ab7972229): list and record at 1.2x patient-page scale, Hand off beside the form commit in one dock, views/New sheets fixed (width read before mount), steps fold to one thin bar, attachment grids kept to one column.
- 2026-11-26T15:51:56.1233155+05:00 — Pushed feat/sdev-623-inbox-views up to 889bdd6ba (section link, New menu keys, Shortcuts menu)
- 2026-11-26T16:47:00.7159779+05:00 — Send fax upload: Browse files drop zone; a nested What is this file? dialog (name + icon type list) over the dimmed fax; tap a type to add to chart. Commit 43cdda22e, not pushed. Checks: send-fax-dialog tests 29/29, fax-mutations 7/7, tsc, biome.
- 2026-11-26T16:54:25.3768714+05:00 — Send fax: Attach documents and Add signed note moved into the upload tray as From chart / Signed note; file question widened to two columns. Commit c8528d641, not pushed; copied to :3000.
- 2026-11-26T16:59:32.6496558+05:00 — Send fax upload: picking a type closes the question at once; the file uploads from an Adding… row in the attached list, with Retry/Remove on failure; Send waits. Commit e1b33a524, not pushed; copied to :3000.
- 2026-11-26T17:03:49.4097135+05:00 — Pushed fax upload commits 43cdda22e, c8528d641, e1b33a524 to PR 1010.
- 2026-11-26T17:59:45.3423142+05:00 — Split umbrella 1010 (b8164f0ec, after the cleanup merge) into 5 stacked PRs: 1069 API (base dev), 1071 shared parts, 1072 composers, then record pieces and the switch; 1066 portal invite becomes the sixth on top of the switch.,Split built by a file-group script from the umbrella; the tip tree equals the umbrella. Three intermediate test-only patches: faxes-view Medplum mock spread (part 2), note-picker act flush (part 2), fax-readiness WORK_REFRESH_MS mock (part 4).
- 2026-11-26T18:03:57.9354295+05:00 — Split PRs open: [1/5] 1069, [2/5] 1071, [3/5] 1072, [4/5] 1073, [5/5] 1074 (stacked, base dev for 1069); 1066 retargeted onto feat/sdev-623-5-switch as [6/6]. Umbrella 1010 stays open.
- 2026-11-26T22:15:19.8483241+05:00 — Review pass on split PRs 1069-1074 and 1066: 23 comments answered, 20 fixed, merged upward without rewriting history; one Inbox release note extended per PR
- 2026-11-26T22:15:24.2943246+05:00 — Open: canReviewReferral platform-admin access left as a team decision; filter-bar merge and New referral file flow deferred to follow-ups; two localhost:3000 SUMMIT_WEB_URL fallbacks remain in apps/api/src/index.ts
- 2026-11-26T22:27:25.7520932+05:00 — PR 1083 opened: platform admins may accept or decline referrals (canReviewReferral); Codex deep review approved with no findings
- 2026-11-26T22:27:30.9775251+05:00 — Fixed on 1074 and merged into 1066: an empty Inbox list stays when the views column is folded, so its title can reopen the views
- 2026-11-26T22:54:55.3445245+05:00 — Live status 2026-11-26: all split PRs merged into dev (1069, 1071, 1072, 1073, 1074, 1066) plus fix PR 1083; umbrella PR 1010 stays as a draft and never merges.
- 2026-11-26T22:54:59.6868756+05:00 — Task closed as completed: All SDEV-623 split PRs (1069, 1071-1074, 1066) and fix PR 1083 merged into dev on 2026-11-26; umbrella 1010 is review-only.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr-video:c2db60429f25636f:start -->
### PR acceptance review
PR head: 9a5931fc3d8f6db168370f8641f80fde255dc617
Result: **PASSED** · 2 scenarios · 40.4 seconds
Scope: web behavior against the shared local backend

https://github.com/user-attachments/assets/4c3f30a9-3e1b-4c59-9733-9fa68aead313
<!-- summit-pr-video:c2db60429f25636f:end -->

The Inbox gets one layout for every kind of work. A views column sits beside the list, each list row reads the same way, and each open record is one screen: an action bar over it and its facts in a row under its title. Staff see what needs them first and act on it in one place.

This is the umbrella PR for reviewing the whole redesign in one diff. It will be split into smaller PRs, and only those merge.

## Screenshots

Filters that are on, as chips under the search:

<img width="1440" alt="Referrals list with two filter chips, Clear and 8 of 8" src="https://github.com/user-attachments/assets/6ffc70ae-fb30-4bff-a999-1a25ce090308" />

A task's facts, with Status as a tinted label and a late due date in dark text:

<img width="1440" alt="Open task with a grey Not started status and 6 days late" src="https://github.com/user-attachments/assets/c56d1dcf-f3c4-4069-ba1b-326295905e11" />

The conversation header in the Inbox: topic and wait, an empty face, the padlock, then Take:

<img width="734" alt="Conversation header with Waiting 4 d, an unassigned face, a padlock and Take" src="https://github.com/user-attachments/assets/ecf92363-9a03-44fb-8709-2ca13b1d64bf" />

## What changed

**Navigation and lists**
- A views column replaces the tab bar and view chips. Each view shows its count, and Away is a row in it. The main menu starts as its rail on /inbox.
- The views toggle is a list icon, so it never looks like the main menu's panel toggle beside it.
- The views column follows the screen's width (open from 1440px) until the reader opens or folds it, and it eases open and shut over 300 ms. Pulling the list's edge well past its limits also folds or opens it.
- Folded views show their counts as corner badges: dark for the reader's work, blue for messages that need them.
- Away: its text lines up on one edge, a span names its month once (Nov 24–25), and its calendar keeps the list's width and previews the range.
- One New menu replaces the per-view New buttons. New task, Send fax and New referral open as composers.
- Rows for tasks, messages, faxes and referrals share one layout. Each starts with a soft tile for its thread type, with the patient's photo on the tile's corner. Then the patient, the task or office, and who has it as a face. Late reads dark and bold; amber is kept for urgent.
- A row says where it stands as a small icon badge in its tone (red when it failed, amber when held). The words are its tooltip and are still read to screen readers. The record itself spells the status out.
- Lists have no group headings. Rows say where they stand on their own, and closed work waits behind one "Show N closed" button.
- Messages list the longest wait first, then answered conversations, newest first.
- Empty lists: on a wide Inbox the pane beside the list shows Summi on a card with the reason and the next step, and the list keeps one short line. A narrow Inbox keeps the full empty state in the list.
- A new task opens in a view that lists it (this one, its own queue, Asked by me, or All), with search and filters cleared.

**Filters and Display**
- The filter sits beside search and covers tasks, faxes, referrals and messages. A record list's statuses live in its Filter menu. A Display button sets the order and whether closed records show.
- The menu works like Linear's: a search at the top ("Add filter…", F opens the menu), then one row per field with an icon. Pointing at a field opens its choices beside it at once. A field with more than six choices has its own search.
- A choice's box shows on hover or once picked, with its count beside it.
- Filters that are on show as chips under the search, each with an x. Clear appears with two or more. The row stays on one line: chips shorten, and more than three are counted as "+N".

**Open records**
- A record is one screen. There is no Details panel. Its facts sit in a row under the title, and an open referral shows its step bar there.
- One bar over every open record holds its actions: the way up and down on the left, the one strong next step (on E) last on the right. Fax again sits in the bar behind a confirm.
- Referrals and faxes are grouped by next step, with a next-step card. A late card keeps its amber fill but has no border. A referral says each fact once, and its history and letter are folded.
- A fax that didn't arrive gives its reason in red beside its red status. A failed fax task names the office and the number it went to, and links the fax record.
- Self-harm is one red flag beside Urgent over the title, said once. An intake review's title is its kind alone.
- Status in the facts is a tinted label: grey not started, blue under way, amber waiting, green done.
- The referral step bar keeps each step's name and date on one line ("Report" under the bar), and its current step reads blue in both themes.
- New referral picks its specialty from a searchable list of common referral specialties. Words the list lacks, such as an office's own specialty, can still be used as typed.
- Quiet actions (Cancel, Waiting on, Change visit date, Call) are icon buttons named by tooltips.
- Hand off shows each person's photo and each team's role mark, so names start on one edge.

**Conversation header (Inbox only)**
- Under the patient's name: the topic and how long they have waited. A link opens their chart.
- On the right: who has the reply (an empty face when no one does), a padlock for Close, then Take.
- The patient chart's Messages tab keeps its header. It shares the new Take and padlock icons.

**Menus everywhere**
- Menus open as one piece, fading and dropping 6px into place, instead of their rows cascading in one after another. A submenu opens quicker and slides out from its row.

## Review notes

- The layout store (`use-inbox-layout.ts`) now holds only the views column. It follows a 1440px media query until the reader toggles it, then keeps their pick. The old `details` key is dropped from storage.
- Easing turns on two frames after mount, so a stored or screen-based layout never animates on load.
- `RowStatus` is icon-only now. Its icon comes from one word map in `inbox-row.tsx`. Words outside the map (a task's free-text Waiting on, or a closed task whose loop is still open) fall back to an hourglass, or a progress mark for In progress.
- The filter's field icons are picked by field id in `list-filter.tsx`, so the list views did not change. Filter tests open a field's submenu before ticking a choice.
- The filter's shared menu rule tints checked items blue and paints their icons blue. The filter overrides that inside its own menu only, so its tick stays visible. Other menus are unchanged.
- The Status label and "Not started" apply only where an Assigned to fact sits beside it. The word comes from the existing `standing()` helper, called with `named` set to false.
- A referral's sent, delivered and booked stages read blue, not amber: they are normal progress, not trouble.
- A message row counts the wait from the reply Task's `authoredOn`. A closed conversation shows no wait.
- `waited()` moved from the Inbox message row to `components/messaging/message-time.ts`, so the shared conversation header can use it without importing from the app folder.
- Handbook pages for the Inbox and messaging are updated to match.
- The shared step bar fills the current step solid in its tone, not a 40% tint. In dark mode the tint read grey. This also changes intake, paperwork and visit review steps.
- The referral specialty list is a short curated list in `new-referral-dialog.tsx`, not the NUCC table: NUCC names provider types ("Cardiovascular Disease Physician"), not the kind of care a referral asks for. The value is still free text, so nothing changes on the API.
- `referral-progress.tsx` and its test are no longer used, since the Details panel is gone. They are left in place for now.
- The empty pane shows only when the detail pane has a width, the same check Messages uses to open its first conversation. Tests have no layout, so they keep the narrow path; one fax test stubs a width to cover the wide one.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798116146&installation_model_id=432349&pr_number=1010&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1010&variant=start_proof&signature=e799cc71c6308aeb19d96dd9338ab8ebec4f78af2a77f79ef714257cd1f95455"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1010?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->





<!-- engineering-memory:change-description:end -->
