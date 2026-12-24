<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-343",
  "title": "Activity: scroll the AI app list, drop the Connected accounts border",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-343-record",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-343-record",
  "claimId": "b58298f5-861e-45c6-b9df-890214f6e797",
  "startedAt": "2026-12-24T18:22:57.3992715+05:00",
  "updatedAt": "2026-12-24T18:23:58.4462506+05:00",
  "completedAt": "2026-12-24T18:23:58.4462506+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Same work as the completed record ACTIVITY-SOURCES-SCROLL (PR 872, merged). The owner asked for ticket THECMO-343 after the merge; a completed record cannot be renamed.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-343: Activity: scroll the AI app list, drop the Connected accounts border

## Summary
<!-- engineering-memory:summary:start -->
A long list of AI apps on Activity now scrolls inside its panel, and Connected accounts no longer has a box around it. Shipped in PR 872, first recorded as ACTIVITY-SOURCES-SCROLL.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Where the work was asked list had no height limit and stretched the card; Connected accounts showed a border in the legend and tooltip.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The .sAcc and .sRest outline classes, meant for chart bar parts, also matched the legend and tooltip rows. The list had no max height.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. List capped at 240px, scrolls with edge fades, and brings a picked app into view
2. Outline scoped to bar parts and color squares
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/pages/activity-sources.tsx
- apps/web/src/pages/activity.module.css
- tests/activity/polish.e2e.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck and Biome on edited files, locally
- PR 872 CI passed: check, Preview, MCP Inspector, e2e including the new scroll test
- Border removal has no test and was not checked in a browser by the agent
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T18:22:57.3992715+05:00 — Task claimed.
- 2026-12-24T18:22:58.7024580+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T18:23:53.7145876+05:00 — PR 872 merged 2026-12-24. Ticket THECMO-343 is Done. Not released yet; after screenshot still owed.
- 2026-12-24T18:23:58.4462506+05:00 — Task closed as completed: Work merged in PR 872 under the record ACTIVITY-SOURCES-SCROLL; this record carries the ticket number.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
