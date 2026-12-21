<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SCHEDULED-SITE-REBUILD",
  "title": "Scheduled website posts go live on their date",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/scheduled-site-rebuild",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/scheduled-site-rebuild",
  "claimId": "77029ed8-d892-48ba-b44f-3b529ddbb991",
  "startedAt": "2026-12-21T20:17:56.3132627+05:00",
  "updatedAt": "2026-12-21T21:18:33.2794549+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 824 is the feedback page and PR 826 the ad checkout; no open work schedules site rebuilds; D1207 (THECMO-288) only records shows_from and this builds the rebuild on that day",
  "changeRequest": {
    "provider": "github",
    "id": "827",
    "url": "https://github.com/marzigo/marzigo/pull/827",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/scheduled-site-rebuild",
    "title": "Scheduled website changes go live on their day (D1323)",
    "updatedAt": "2026-12-21T16:10:16Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SCHEDULED-SITE-REBUILD: Scheduled website posts go live on their date

## Summary
<!-- engineering-memory:summary:start -->
Scheduled website posts go live on their day with no second approval; a post that still does not show is reported.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Scheduled website posts (shows_from, D1207) stay hidden until someone publishes again.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
D1207 assumed each website rebuilds itself on the day; most static sites do not, and the AI hid dated posts with a draft flag.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1323: cmo-jobs asks cmo-app every 5 min to rebuild each site once on the day (empty commit, PR, merge), day in the business time zone, live check, missed report after 6 h.
- Owner email on a missed post deferred; team ops alert plus a site_status note instead.
- Rebuild writes the day into .marzigo/rebuilt-on instead of an empty commit (Himesh, via side chat): hosts may skip a commit with no changed file; a live stamp holding the day counts as done.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fixes: SQL-side candidate filter, one rebuild per site per run, D1 claims against overlapping runs, rebuild branch content check, base branch match, closed PR stops, unverifiable changes never reported.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site (scheduled.ts, service.ts rebuildLiveSite, store meta), apps/app site-rebuild-runner and site tools, apps/jobs site-rebuild step, skills marzigo-website and marzigo-blog-article, site_write contract.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local: core site tests 289 pass, jobs site-rebuild 3 pass, app site-tools 42 pass, catalog 1921 pass, core skills 56 pass; tsc core/app/jobs clean; biome clean on changed files; contracts no drift; skill evals website 19/19, blog 16/16, routing 100 percent.
- After stamp change: core site 289 pass, scheduled 12 pass, cmo-app github 107 pass, tsc core clean, biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T20:17:56.3132627+05:00 — Task claimed.
- 2026-12-21T20:17:59.5589633+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T20:53:58.6710482+05:00 — Two local commits, not pushed: c5a54c1a4 on feat/scheduled-site-rebuild (rebuild step), e63ecf9db on feat/scheduled-site-posts-skills stacked on it (skills and tool text).
- 2026-12-21T21:03:48.8866691+05:00 — Local only: d7877aa0b stamp-file rebuild on feat/scheduled-site-rebuild, merged into feat/scheduled-site-posts-skills (cc593322f). D1323 free on all branches; merges cleanly with origin/main 7e14b3d70.
- 2026-12-21T21:10:50.1632020+05:00 — Pushed both branches after merging origin/main; draft PR 827 (rebuild, base main) and draft PR 828 (skills, base feat/scheduled-site-rebuild). Not merged.
- 2026-12-21T21:18:29.7920789+05:00 — Himesh asked to merge both on 2026-12-21. Order: 827 when every check is green (merge commit), then 828 retargeted to main and merged when green. Follow-ups after merge go in a new task: owner email on a missed post; Cure Allergy draft-flag posts to switch to dates after release.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
PR 827: daily rebuild of linked websites for changes dated ahead (stamp file .marzigo/rebuilt-on, D1323). PR 828 (stacked, retargeted to main after 827): skills and site_write text use dates and shows_from, never draft flags.
<!-- engineering-memory:change-description:end -->
