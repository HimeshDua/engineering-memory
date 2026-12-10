<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SLIM-BANNERS",
  "title": "Slim page banners and context card fixes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ui/slim-banners",
  "worktree": "/home/hems/projects/marzigo/.worktrees/slim-banners",
  "claimId": "3b7ddddd-2705-494f-ac51-919addd57024",
  "startedAt": "2026-12-10T17:16:09.7339843+05:00",
  "updatedAt": "2026-12-10T17:43:03.1995675+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Shared page banner (hero-parts, hero.module.css) and context page only. ACTIVITY-POLISH-UI changes activity pages, router, core usage; no shared code files, only append-only docs. PR 682 is skills routing, PR 537 website edits.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SLIM-BANNERS: Slim page banners and context card fixes

## Summary
<!-- engineering-memory:summary:start -->
Every Marzigo page banner is now the slim banner with no buttons or pills; actions sit beside what they act on, Context cards show the AI app logo and animate Show more, and banner windows no longer show a skeleton forever on an empty filter.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Contacts banner window treated a missing person as loading, so a filter matching nobody showed the skeleton forever. It now reads the unfiltered first page.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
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
- apps/web tsc --noEmit passed.,pnpm test --filter @cmo/web: 85 files, 681 tests passed.,biome check on changed files: no errors; warnings match main.,No e2e, dev server or browser check run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T17:16:09.7339843+05:00 — Task claimed.
- 2026-12-10T17:42:08.4906123+05:00 — Commits on ui/slim-banners (local, not pushed): d4c8eb1df slim banners, c099fd018 context card fixes, 7165add1c Library test fix, 7a1a08791 banner skeleton fix.,Decision D1040 logged; progress line added.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
