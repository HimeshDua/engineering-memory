<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-API-CHAIN",
  "title": "Speed: shorter server chain per request",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/api-chain",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-api-chain",
  "claimId": "ef088531-2b6e-4983-a178-8114ca4e5605",
  "startedAt": "2026-12-03T14:31:59.0807649+05:00",
  "updatedAt": "2026-12-03T14:53:04.5746828+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-API-CHAIN: Speed: shorter server chain per request

## Summary
<!-- engineering-memory:summary:start -->
API screens answer sooner: session and role reads run together, Connections and Catalog load in one parallel wave, and every response reports Server-Timing.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS5-api-chain.md in .tmp/perf-audit/impl-plan/assignment.json.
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
- 2026-12-03T14:31:59.0807649+05:00 — Task claimed.
- 2026-12-03T14:39:54.5325934+05:00 — Plan WS5-api-chain.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:04.5746828+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
