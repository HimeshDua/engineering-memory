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
  "updatedAt": "2026-11-23T18:56:35.6032587+05:00",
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
