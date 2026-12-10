<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAYOUT-JITTER",
  "title": "Fix page height jitter in the app shell",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/layout-jitter",
  "worktree": "/home/hems/projects/marzigo/.worktrees/layout-jitter",
  "claimId": "d1770820-b910-4a74-bc16-bb582b80873c",
  "startedAt": "2026-12-10T17:18:03.8076114+05:00",
  "updatedAt": "2026-12-10T16:44:01Z",
  "completedAt": "2026-12-10T16:44:01Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Overlaps are link flush, website edits, ChatGPT ads and Composio Drive PRs; none touch the web app shell layout",
  "changeRequest": {
    "provider": "github",
    "id": "691",
    "url": "https://github.com/marzigo/marzigo/pull/691",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/layout-jitter",
    "title": "Keep the page width steady when the scrollbar appears",
    "updatedAt": "2026-12-10T16:44:05Z",
    "mergedAt": "2026-12-10T16:44:01Z",
    "closedAt": "2026-12-10T16:44:01Z"
  }
}
engineering-memory:metadata:end -->

# LAYOUT-JITTER: Fix page height jitter in the app shell

## Summary
<!-- engineering-memory:summary:start -->
The app page keeps its width when the scrollbar appears, so filters and refreshes no longer make the page jump a few pixels.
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
- Check job green on de28a6967; local shell e2e pass except refresh regex that also fails on main,Codex gpt-6.2-sol review found one real issue (narrow-window sheet strip), fixed by dropping the html gutter
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T17:18:03.8076114+05:00 — Task claimed.
- 2026-12-10T17:30:09.8810119+05:00 — Committed 866b132da on fix/layout-jitter, not pushed; handed back to lead
- 2026-12-10T16:44:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- The app's page area keeps room for its scrollbar (`scrollbar-gutter: stable` on `.app-shell-main`). Before, the scrollbar came and went as content crossed the screen height, the canvas width moved between 1168 and 1153 px, and text rewrapped. That was the few-pixel jump after a filter or a background refresh.
- A unit test fails if the rule is removed, or if `html` gets a gutter again (that left an undimmed strip beside the Menu sheet on narrow windows).
- D1052.

## How to test
On Windows or Linux with classic scrollbars, at 1440 px, open Contacts and tap "New this week", "Customers" and "Need a reply". The page width stays the same.

Measured locally: canvas width held at 1153 px on Contacts, Library, Forms, Activity and Connections with every menu and filter; Activity layout shift went from 0.0204 to 0.0009.

## Checks
- Web typecheck, 678 web tests, biome on changed files.
- e2e `tests/shell/*` locally: all pass except `refresh.e2e.ts` "a page opened before shows its data at once", which fails on main too (the Activity card regex).
- Codex review: one finding (the narrow-window strip), fixed.

## Follow-ups
- A narrow desktop window (900 px or less) with classic scrollbars can still shift, as on main.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/691?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
