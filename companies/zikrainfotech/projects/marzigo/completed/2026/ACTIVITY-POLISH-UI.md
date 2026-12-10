<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ACTIVITY-POLISH-UI",
  "title": "Activity page polish",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ui/activity-polish",
  "worktree": "/home/hems/projects/marzigo/.worktrees/activity-polish",
  "claimId": "46691dbb-fb20-42f0-ae9a-76d535c61afc",
  "startedAt": "2026-12-10T15:52:55.0703122+05:00",
  "updatedAt": "2026-12-10T16:45:52Z",
  "completedAt": "2026-12-10T16:45:52Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "692",
    "url": "https://github.com/marzigo/marzigo/pull/692",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/activity-polish",
    "title": "Activity polish: honest day totals, AI app filter, waiting card",
    "updatedAt": "2026-12-10T16:45:57Z",
    "mergedAt": "2026-12-10T16:45:52Z",
    "closedAt": "2026-12-10T16:45:52Z"
  }
}
engineering-memory:metadata:end -->

# ACTIVITY-POLISH-UI: Activity page polish

## Summary
<!-- engineering-memory:summary:start -->
Activity day totals now match the rows under them, owners can filter by the AI app that asked, waiting work has its own card, and the person filter is the app's menu.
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
- D1039 day totals by business time zone: core usage and spend tests, web activity tests and app billing pages test pass; typecheck core, app, web clean; biome clean
- Review fixes: web tsc, core tsc, app tsc clean; web vitest src/pages and src/lib 665 pass; core filters test 8 pass; app billing pages test 42 pass; biome 0 errors (43 existing css warnings)
- Local: typecheck all, biome, contracts, core 3858 pass, web 665 pass after main merge; tests/activity e2e pass,Codex gpt-6.2-sol review found nine real issues (four day-total P1s), all fixed in 2dae8e8ac
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T15:52:55.0703122+05:00 — Task claimed.
- 2026-12-10T16:05:02.8176860+05:00 — Commit a (58fa10c42): row alignment, fourth column on one-step rows, icon result buttons, Failed pill with reason and Reconnect, second-platform tile mark, post headline join.,Commit b (acd940ca2): sparklines removed, Delta names its period (2x more than November, 29 in November), waiting age, chart titled Each day, waiting cards above list, day totals from byDay, sheet Where, run steps and Step N of M.
- 2026-12-10T16:42:12.8261904+05:00 — Commit c (c368c6db6): Where the work was asked panel from group=client, client filter in address, list and summaries, Other for null key, wallet spend hidden for a picked app, e2e tests/activity/polish.e2e.ts, D1037 and D1038.
- 2026-12-10T16:42:46.8638651+05:00 — Handoff: three local commits on ui/activity-polish, not pushed, no PR. Open: day header keys are local days while byDay is UTC.
- 2026-12-10T16:45:52Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Activity page polish from the approved artifact, plus two backend changes.

**Page**
- Rows: one right edge for every amount, status and day total; the tile lines up with the title; result and fix links are small buttons; a failed row shows a red Failed pill and its fix in the row; "Instagram and TikTok" in place of "and 1 more thing".
- Waiting work sits in its own amber card above the list, with what it already spent. No approve button (D806): it points to the AI app.
- Cards name their period ("2× more than November"); sparklines removed; chart title follows its grouping.
- Day headers add up the rows under them, and show a total only once the whole day has loaded (D1051).
- New "Where the work was asked" panel: work per AI app; click one to filter the page.
- The person filter is the app's own menu, not a native select.
- The side sheet keeps one step order while you move through it.

**Backend**
- `client` filter on the Activity list, summary and CSV (`client=__none__` for work with no AI app). D1054.
- The summary groups days in the business's own time zone, UTC when none is set. D1057.

## How to test
Open /app/activity on a business with work from more than one AI app. Pick an app in the panel; the list, cards and chart follow. Pick "Failed": day totals match the rows.

## Checks
- Typecheck all packages, biome, `pnpm contracts` (no drift), core tests 3858 pass.
- App unit tests: failures are all outside Activity (approvals confirm, store, share, Google) and fail the same on main locally; main CI is green, so local setup.
- e2e locally: tests/activity all pass, including the new polish test. Two setup steps in budgets and billing/activity fail at the approval confirm (428/503), same as main locally.
- Codex review: nine findings, all fixed.

## Follow-ups
- The `from`, `to` and `month` ranges are still UTC, so a range's edge days can be partial for a non-UTC business.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/692?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
