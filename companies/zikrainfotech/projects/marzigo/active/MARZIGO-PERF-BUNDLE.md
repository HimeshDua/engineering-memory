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
  "updatedAt": "2026-12-03T15:45:22.0647242+05:00",
  "completedAt": null,
  "fixCount": 1,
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
1. Review fixes 4f5aa15f (one automatic reload per recovery attempt, then a manual reload screen), 5d983537 (a failed command menu download is not cached; next open retries, with a short message), 3b6276c9 (route chunks use the app helper via lib/lazy-page.ts, keyed by attempt, so Safari recovers on each deploy).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One file at a time: settings-tabs 2/2, router 3/3, stale-build 5/5, command-menu 1/1, console-team 17/17, ui logo-sizes 5/5, ui brand-icon 3/3. web, ui and tests typecheck pass; Biome clean. Two web builds (before, after) for measurement only. Stale-chunk manual check not run (needs a server).
- Astra high review (183 s): guards, validator extraction and logo sizes fine. 3 real P2 issues in chunk-failure recovery: slow failures can loop reloads, a failed command menu import disables it until reload, Safari's generic import error blocks route recovery after one deploy. Fixes sent to the implementer.
- After review fixes: stale-build 5/5, command-menu 2/2, lazy-page 3/3, router 3/3 (new tests failed first); @cmo/web typecheck pass; Biome clean; no builds.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:37:21.1087579+05:00 — Task claimed.
- 2026-12-03T14:43:03.8433056+05:00 — Plan WS4-bundle.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:45.9898550+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:30:23.1225892+05:00 — Implementation done: 7 commits on perf/bundle (settings tabs module, lazy routes and shell, boot preload, lazy consent, loop-safe reload, lazy command menu, smaller logos, lazy staff console). First-page JS gzip 520.2 kB before; after Home 348.6, Connections 340.8, Library 304.6, sign-in 239.6, consent 235.1. Logos 244 kB to 14 kB. Astra high review started.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
