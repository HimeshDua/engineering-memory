<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-623",
  "title": "Inbox Improvements",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-623-inbox-views",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-623",
  "claimId": "a985c738-eb6e-412b-9a11-ae13f1953856",
  "startedAt": "2026-11-23T17:41:46.8090925+05:00",
  "updatedAt": "2026-11-23T22:31:15.3762704+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches the inbox; matching branches are merged past work. New views-column navigation.",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
