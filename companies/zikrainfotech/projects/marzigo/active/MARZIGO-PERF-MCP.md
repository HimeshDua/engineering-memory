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
  "updatedAt": "2026-12-03T14:53:54.0951387+05:00",
  "completedAt": null,
  "fixCount": 0,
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:37:43.3282517+05:00 — Task claimed.
- 2026-12-03T14:43:31.4371059+05:00 — Plan WS7-mcp.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:54.0951387+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
