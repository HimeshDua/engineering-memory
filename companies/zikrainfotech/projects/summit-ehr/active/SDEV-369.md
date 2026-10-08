<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-369",
  "title": "Summit Sidebar Colors - ref ChatGPT app",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/sdev-369-sidebar-colors",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-369-sidebar-colors",
  "claimId": "4492cfe9-97a3-4707-870d-57c2bbdb0cdf",
  "startedAt": "2026-10-08T16:44:29.3674139+05:00",
  "updatedAt": "2026-10-08T17:02:33.9070009+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier colour/sidebar work (SDEV-333 #242, SDEV-285) is merged into dev; this restyles the sidebar after the ChatGPT/Codex app on top of it",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-369: Summit Sidebar Colors - ref ChatGPT app

## Summary
<!-- engineering-memory:summary:start -->
Sidebar frame and accent tokens retuned toward the ChatGPT app with OKLCH contrast checks; current page marked in expanded and collapsed sidebar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Summit's sidebar should follow the ChatGPT/Codex app sidebar: a grey frame around a white workspace and a highlighted current page. The sidebar was nearly white and never marked the current page.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Sidebar oklch(0.98 0.003 242.926): closest to ChatGPT #f7f7f7 while primary links keep 4.5:1 (0.975 fails at 4.46); Summit's faint blue tint kept,Sidebar-accent oklch(0.945 0.008 242.926), matching ChatGPT's #ededed selected row,Dark mode and Mira item sizes left unchanged; reference shows light mode only,Current item = deepest matching sidebar href; a closed section holding it starts open
- New sidebar-nested token for second-level sidebars (settings nav, AI inbox and conversation list, chart rail): light 0.99/0.002, dark 0.183/0.013, halfway between app sidebar and page like Codex's #f7f7f7/#fcfcfc/#fff
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/globals.css sidebar tokens; tests/stack/fixtures/design-theme.json,app-sidebar.tsx, nav-main.tsx, nav-collapsible.tsx, app-shell.tsx; design.md one line
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- app-sidebar.test.tsx (new current-page test), design-theme, ui-tokens, ui-policy, ui-shell, ui-review-regressions, token-usage: 46 pass,web tsc --noEmit clean; biome lint/format on edited files clean apart from pre-existing dev findings; stylelint clean
- ui-tokens (new nested-between test and contrast pairs), design-theme, token-usage, ui-policy, ui-shell, AI inbox/thread-list/chat-ui tests pass; web tsc clean
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-08T16:44:29.3674139+05:00 — Task claimed.
- 2026-10-08T16:51:46.1765347+05:00 — Committed 7f931b4f9 on ui/sdev-369-sidebar-colors; stack switch to this worktree blocked by the permission classifier, waiting on the user
- 2026-10-08T16:58:09.5218914+05:00 — Rebased onto latest dev (now d52aa7541); stack rebuilt from this worktree, all services READY
- 2026-10-08T17:02:33.9070009+05:00 — Committed 2a6e0858d (nested sidebar tone); compose watch synced it into the running stack
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
