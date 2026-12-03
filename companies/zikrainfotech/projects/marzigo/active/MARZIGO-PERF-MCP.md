<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-MCP",
  "title": "Speed: batched MCP reads and short catalog cache",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/mcp",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-mcp",
  "claimId": "5784ca97-0fa6-4408-b008-0f274a840dd5",
  "startedAt": "2026-12-03T14:37:43.3282517+05:00",
  "updatedAt": "2026-12-03T16:25:34.4692406+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-MCP: Speed: batched MCP reads and short catalog cache

## Summary
<!-- engineering-memory:summary:start -->
MCP tool calls do fewer database round trips per request and reuse a short catalog cache, while membership and policy stay live.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS7-mcp.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes 8ba57a20 (each cached skills answer is built from the index snapshot that chose its key) and eca8dd3a (a refused call names no business when live membership cannot be read).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New: core deferred-usage 5, request-view 7, start-speed 4, catalog-search-index 1; app skills/edge-cache 4. Regressions pass: core gates 43, batch 27, start-brief 17, start-duplicates 4, start 20, catalog 21; app call-path 28, batch 10, connector catalog 42, auth 9, limits 7, start 12, ai-app-grants 24, cmo-start-google 3, business-profile 94, skills 18, placeholders 6. Typecheck core, app 0; Biome clean; pnpm contracts no drift (262 tools).
- High-risk Astra review (174 s): no billing or access defects (charges and caps settle before the reply; usage retries dedupe by call id). 2 issues: P2 skill file can be cached under the wrong version during a publish; P3 rate-limit telemetry falls back to stale OAuth org on a membership read failure. Fixes sent.
- After review fixes: app skills/edge-cache 6/6, skills 18/18, placeholders 6/6, connector/limits 8/8, connector/auth 9/9; core skills 50/50; typecheck app and core pass; Biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:37:43.3282517+05:00 — Task claimed.
- 2026-12-03T14:43:31.4371059+05:00 — Plan WS7-mcp.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:54.0951387+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T16:03:00.1599930+05:00 — Implementation done: 6 commits on perf/mcp incl. a merge of origin/main (usage message after the reply, one D1 batch per request, opt-in 30 s release cache in loadReleaseState, marzigo_start money with other reads, catalog_search index once, skills in the Cache API). High-risk Astra review started.
- 2026-12-03T16:03:22.0963504+05:00 — Follow-up: Connections and Catalog routes do not pass cacheMs yet, so only MCP uses the release cache; wire them after WS5 and WS7 both land (decision 14).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
