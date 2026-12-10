<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ACTIVITY-POLISH-UI",
  "title": "Activity page polish",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ui/activity-polish",
  "worktree": "/home/hems/projects/marzigo/.worktrees/activity-polish",
  "claimId": "46691dbb-fb20-42f0-ae9a-76d535c61afc",
  "startedAt": "2026-12-10T15:52:55.0703122+05:00",
  "updatedAt": "2026-12-10T16:42:46.8638651+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# ACTIVITY-POLISH-UI: Activity page polish

## Summary
<!-- engineering-memory:summary:start -->
Activity reads faster: rows align and show each failure's fix, waiting work gets its own amber card, cards name their comparison period, and a panel shows which AI app asked.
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
- apps/web tsc --noEmit: pass.,apps/web vitest: 84 files, 693 tests pass.,tests tsc and biome on changed files: pass (warnings only, same kinds as main).,e2e tests/activity/polish.e2e.ts written, not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T15:52:55.0703122+05:00 — Task claimed.
- 2026-12-10T16:05:02.8176860+05:00 — Commit a (58fa10c42): row alignment, fourth column on one-step rows, icon result buttons, Failed pill with reason and Reconnect, second-platform tile mark, post headline join.,Commit b (acd940ca2): sparklines removed, Delta names its period (2x more than November, 29 in November), waiting age, chart titled Each day, waiting cards above list, day totals from byDay, sheet Where, run steps and Step N of M.
- 2026-12-10T16:42:12.8261904+05:00 — Commit c (c368c6db6): Where the work was asked panel from group=client, client filter in address, list and summaries, Other for null key, wallet spend hidden for a picked app, e2e tests/activity/polish.e2e.ts, D1037 and D1038.
- 2026-12-10T16:42:46.8638651+05:00 — Handoff: three local commits on ui/activity-polish, not pushed, no PR. Open: day header keys are local days while byDay is UTC.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
