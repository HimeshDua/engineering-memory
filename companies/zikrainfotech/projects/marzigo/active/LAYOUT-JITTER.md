<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAYOUT-JITTER",
  "title": "Fix page height jitter in the app shell",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/layout-jitter",
  "worktree": "/home/hems/projects/marzigo/.worktrees/layout-jitter",
  "claimId": "d1770820-b910-4a74-bc16-bb582b80873c",
  "startedAt": "2026-12-10T17:18:03.8076114+05:00",
  "updatedAt": "2026-12-10T17:54:59.9364984+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Overlaps are link flush, website edits, ChatGPT ads and Composio Drive PRs; none touch the web app shell layout",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LAYOUT-JITTER: Fix page height jitter in the app shell

## Summary
<!-- engineering-memory:summary:start -->
App pages no longer shift width and rewrap when a filter, menu or data load moves the page across the fold on Windows and Linux.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Redesigned app pages changed height by a few pixels after menus, filters and sometimes with no input.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The desktop page canvas .app-shell-main scrolls with overflow-y auto and no scrollbar-gutter, so its inset scrollbar came and went as content crossed the fold, changing canvas width by 15px.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. scrollbar-gutter stable on .app-shell-main (desktop) and on html in the narrow layout, painted with --shell-page (D1052),Regression test apps/web/src/components/shell/app-shell-css.test.ts
2. Review fix 81a3746d9: dropped the narrow root gutter; Chrome paints an empty root gutter outside fixed backdrops, so short pages showed an undimmed strip
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local probe (Chrome, inset scrollbars, 1440x900): canvas width flipped 1168/1153 px on Contacts filters and Activity load before; stayed 1153 px after, layout shift on Activity 0.0204 to 0.0009,Web tsc, web vitest 85 files 678 tests, Biome on changed files (4 pre-existing CSS warnings)
- At 820 px, short page, Menu open: backdrop spans 820 px and the edge pixel matches the dim; long page keeps the Base UI strip seen on main
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T17:18:03.8076114+05:00 — Task claimed.
- 2026-12-10T17:30:09.8810119+05:00 — Committed 866b132da on fix/layout-jitter, not pushed; handed back to lead
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
