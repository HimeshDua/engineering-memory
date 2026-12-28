<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-370",
  "title": "Tag Manager connect button opens the Google Analytics page",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-370-tag-manager-connect",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-370",
  "claimId": "99347b89-d135-4520-9520-5ed134bbdcef",
  "startedAt": "2026-12-28T18:41:05.3876367+05:00",
  "updatedAt": "2026-12-28T18:50:35.6307243+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: 356 is sign-in email sync, 870 is the failed-calls digest, 352 is the first chat; this task only changes where the Tag Manager tile connects",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-370: Tag Manager connect button opens the Google Analytics page

## Summary
<!-- engineering-memory:summary:start -->
Tag Manager has its own connect page and no longer sends owners to the Google Analytics page; where it cannot be connected, its page says so.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On /app/connections/app/tag-manager, Connect opened the Google Analytics page (reported by Himesh, 2026-12-28).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Tag Manager directory entry pointed at a section of the Google Analytics screen (D729, D832). Also GOOGLE_SA_MASTER_KEY is not set on production or staging, so nobody could connect Tag Manager there, but its page still offered Connect.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1413: own screen at /connections/google/tag-manager; the old anchor address redirects; /api/connections answers notReady ids and the app page offers no Connect for them.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Own Tag Manager screen, route, tile path and tool connect_url.,2. No Connect button while Marzigo's Google key is missing.,3. Directory test: no two offered apps share a connect screen.
2. No Connect button for Tag Manager while Marzigo's Google key is missing.
3. Directory test: no two offered apps share a connect screen.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passes for apps/app, packages/core, apps/web and tests; Biome passes on the changed files; read-only review found no gaps. Unit tests, e2e and browser checks not run locally: CI runs the tests.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:41:05.3876367+05:00 — Task claimed.
- 2026-12-28T18:41:06.4421272+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T18:49:53.6782396+05:00 — Committed locally as f88f281d1 on fix/thecmo-370-tag-manager-connect; not pushed, waits for Himesh's yes. Before and after screenshots owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned: Tag Manager gets its own connect screen at /app/connections/google/tag-manager (old address redirects). Where GOOGLE_SA_MASTER_KEY is not set, the app page says it can't be connected instead of showing Connect. Follow-ups: Catalog cards for retired apps, reconnect links that open general pages, Tag Manager never shows as connected.
<!-- engineering-memory:change-description:end -->
