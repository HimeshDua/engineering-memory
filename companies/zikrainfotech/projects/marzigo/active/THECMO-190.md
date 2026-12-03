<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-190",
  "title": "Improve the Performance of Marzigo and MCP calls",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/speed-sprint",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-speed-sprint",
  "claimId": "45a83eb4-1920-4faf-8cd4-42a9f8f0bc68",
  "startedAt": "2026-12-03T14:51:40.1687112+05:00",
  "updatedAt": "2026-12-03T18:17:11.9974335+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "x",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-190: Improve the Performance of Marzigo and MCP calls

## Summary
<!-- engineering-memory:summary:start -->
Marzigo app pages, the API and MCP tool calls answer sooner: fewer sequential database and network trips, an edge-served app shell, cached data between pages, smaller first download, and faster first reports.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Pages and MCP calls wait on distance times serial steps: entrance animations, uncached screens, serial requests, a 525 KB single bundle, slow queries, MCP fixed costs and late jobs (perf audit 2026-12-02, 117 findings).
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
- Umbrella with 6 branches: typecheck ui, web, core, db, app exit 0; e2e project tsc exit 0; 22 changed web test files, 134 tests pass in one run.
- Umbrella 4d8e0be1: turbo typecheck 20/20, biome check clean, turbo test --concurrency=2 then failed files rerun alone; all pass. Not run: e2e, deploy, staging placement and query-plan checks.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:51:40.1687112+05:00 — Task claimed.
- 2026-12-03T14:52:47.4708210+05:00 — Parent ticket created 2026-12-03 at Himesh's request. Overlap note at claim was a placeholder; real reason: this record owns only the umbrella branch, the 8 MARZIGO-PERF records are its split workstreams, and PRs 537 and 559 are unrelated.
- 2026-12-03T14:52:55.3094218+05:00 — Status: WS3 render done (7 commits, review run); WS5, WS1, WS6, WS2, WS7 implementing; WS4 and WS8 waiting for a slot. Nothing pushed.
- 2026-12-03T16:25:12.6299809+05:00 — WS8 scope narrowed: JOBS-03 and JOBS-05 held for a queue-based follow-up after two review rounds; customer-facing first report, forms and placement changes stay.
- 2026-12-03T16:38:33.0764354+05:00 — Umbrella perf/speed-sprint created off origin/main 8c5776f3; merged WS6, WS1, WS3, WS2, WS4, WS7 (only docs log conflicts, kept both sides). Final decision numbers D876 to D907 applied on those branches first; WS5 gets D872 to D875.
- 2026-12-03T16:53:35.5100174+05:00 — origin/main f6029a6a is red: packages/core/src/site/service.ts imports hostOf twice (PR 562 plus PR 569). Branches that merged main inherit the typecheck error until main is fixed. Umbrella pnpm check started on the 8c5776f3 base.
- 2026-12-03T17:09:34.2001124+05:00 — React best-practice review: 0 high, 2 medium, 7 low; 7 fixed in WS2, WS3 and WS4. Cloudflare best-practice review: 1 medium (_headers cap left entry CSS out of the year cache, WS1) and 6 low, routed to WS1, WS5, WS6, WS7 and WS8.
- 2026-12-03T17:33:09.8882388+05:00 — All 8 workstreams finished with review fixes; each merged main 0bbb2011 (hostOf fix #572). Umbrella perf/speed-sprint at 71c2f576 holds all 8 plus main; decisions D875 to D914 (main D872, open PRs D873 and D874). Typecheck and lint passed before the last merge; full check running.
- 2026-12-03T17:34:09.4802184+05:00 — Codex (gpt-6-astra high) read-only review of the WS5 early-role fix 9d4b61b0: safe to merge. Only residual risk is a same-request race (a demotion landing between the early read and the session read, about one D1 trip); accepted, no role survives past one request.
- 2026-12-03T18:17:06.9097270+05:00 — Final umbrella check at 4d8e0be1 (all 8 plus main 0bbb2011): typecheck 20/20, lint clean (warnings only on main files), tests 16/18 packages first run; 2 load timeouts pass alone (jobs schedule 11/11, app media-openrouter 184/184); 1 real bug fixed in WS6 4eecdbef (approval token index now WHERE json_valid, so a malformed approval_json no longer refuses the row); reruns db 137/137, core usage 8 files, app console-money 22/22.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Umbrella branch perf/speed-sprint merges 8 split workstreams, each with its own record and draft PR: MARZIGO-PERF-API-CHAIN, -DB, -EDGE-PAGE, -RENDER, -WEB-CACHE, -BUNDLE, -MCP, -JOBS-PUBLIC (merge order). Plan: .tmp/perf-audit/impl-plan/00-PLAN.md; proposal https://claude.ai/artifact/G8HXKaEEUsXnkDLTUNZpVz.
<!-- engineering-memory:change-description:end -->
