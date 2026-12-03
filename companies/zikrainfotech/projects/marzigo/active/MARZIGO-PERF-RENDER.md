<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-RENDER",
  "title": "Speed: content appears in place",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/render",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-render",
  "claimId": "6d989379-e524-4194-a08e-713ba2cc6c3a",
  "startedAt": "2026-12-03T14:32:28.7334429+05:00",
  "updatedAt": "2026-12-03T14:59:29.3599933+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-RENDER: Speed: content appears in place

## Summary
<!-- engineering-memory:summary:start -->
Loaded content appears in place without staggered entrance animations or backdrop blur, and analytics loads after the first page draws.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS3-render.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fix ce0a9db1: a sign-out before PostHog loads clears the stored person (localStorage, cookies on parent domains) and drops queued events; queued page views survive a navigation via sessionStorage (cap 50); uncaught errors and rejections before load are queued once.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Unit tests one file at a time: ui motion 4/4, soft-glass 32/32; web format 4/4, billing 17/17, console-team 17/17, analytics 5/5, analytics-pageview 1/1, analytics-idle 1/1, business-link-search 3/3, link-business 4/4. Typecheck ui, web and tests exit 0; Biome clean on touched files.
- Astra high review (second-opinion, 127 s): 2 real issues in the idle PostHog start: a reset before load is lost on navigation, and errors during the delay are not captured. Fix sent to the implementer; no other defects found.
- After the review fix: analytics-unload 3/3 (new, failed first), analytics-idle 1/1, analytics-pageview 1/1, analytics 5/5; @cmo/web typecheck 0; Biome clean. Lead read the diff.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:32:28.7334429+05:00 — Task claimed.
- 2026-12-03T14:41:17.0697786+05:00 — Plan WS3-render.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:46:03.4736526+05:00 — Implementation done: 7 commits on perf/render (motion in place, landing first paint, Intl cache, one page view per path, shell ignores query-only changes, no backdrop blur, idle PostHog start); new unit tests pass; 3 e2e files written, not run. Astra high review started.
- 2026-12-03T14:53:23.3793895+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
