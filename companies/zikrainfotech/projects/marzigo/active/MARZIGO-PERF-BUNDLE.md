<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-BUNDLE",
  "title": "Speed: split the web bundle and lazy routes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/bundle",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-bundle",
  "claimId": "a973bee8-f780-4465-bc16-58438d2e485c",
  "startedAt": "2026-12-03T14:37:21.1087579+05:00",
  "updatedAt": "2026-12-03T14:53:45.9898550+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-BUNDLE: Speed: split the web bundle and lazy routes

## Summary
<!-- engineering-memory:summary:start -->
The first page downloads far less code because routes, the settings tabs and the command menu load only when needed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS4-bundle.md in .tmp/perf-audit/impl-plan/assignment.json.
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
- 2026-12-03T14:37:21.1087579+05:00 — Task claimed.
- 2026-12-03T14:43:03.8433056+05:00 — Plan WS4-bundle.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:45.9898550+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
