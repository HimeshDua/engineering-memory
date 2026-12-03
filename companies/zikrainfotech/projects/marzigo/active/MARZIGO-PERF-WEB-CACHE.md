<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-WEB-CACHE",
  "title": "Speed: query cache and prefetch for app screens",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/web-cache",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-web-cache",
  "claimId": "f72aac7a-4880-44f7-a338-f46eedb82fe7",
  "startedAt": "2026-12-03T14:36:52.9427542+05:00",
  "updatedAt": "2026-12-03T15:12:18.3513039+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-WEB-CACHE: Speed: query cache and prefetch for app screens

## Summary
<!-- engineering-memory:summary:start -->
App screens show cached data at once on return visits, prefetch on hover, and keep money values always fresh.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS2-web-cache.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes c03ecccd, 0fdec035, eeaba902 + dcd5909b, 6de8cba4: a failed switch rolls back only its own area on current data; the last settled switch reloads Connections and Catalog; Show more is disabled while the list fetches; Billing's read and session balance changes refresh the sidebar balance (D878).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Unit tests one file at a time: queries 4, reads 8, switches 2, prefetch 3, connections 3, apps 26, catalog-filters 10, billing 10, getting-started 19; typecheck @cmo/web and tests clean; Biome clean on touched files.
- Astra high review (258 s): 5 real issues. P1 cached Connections data survives a person change (fix in WS1 session.tsx, merges first); P2 overlapping toggle rollback, late read overwriting a toggle, Show more during refresh, stale sidebar balance (fixes sent to the implementer).
- After review fixes: switches 4, leads 2, wallet 2, reads 8, billing 10, getting-started 19, catalog-filters 10 pass one file at a time; @cmo/web typecheck and Biome clean. Lead read the switch and wallet code. P1 person-change fix landed on WS1 (0491ac24).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:36:52.9427542+05:00 — Task claimed.
- 2026-12-03T14:42:27.6892781+05:00 — Plan WS2-web-cache.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:37.9204662+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T14:57:03.6785188+05:00 — Implementation done: 8 commits on perf/web-cache (read factory, Connections and Catalog through the cache, Popular slots, optimistic Catalog switch, hover prefetch, Forms and Leads, wallet via /api/billing/status; useShellStatus removed). e2e files written, not run. Astra high review started.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
