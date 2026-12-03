<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-EDGE-PAGE",
  "title": "Speed: app page from the edge with an early session read",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/edge-page",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-edge-page",
  "claimId": "e80e6a2c-d540-4c2f-bb76-97237ee8dc1e",
  "startedAt": "2026-12-03T14:32:12.3332449+05:00",
  "updatedAt": "2026-12-03T15:20:02.8302928+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-EDGE-PAGE: Speed: app page from the edge with an early session read

## Summary
<!-- engineering-memory:summary:start -->
The app page now comes straight from Cloudflare's edge with the session request started early, so the first screen shows sooner.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS1-edge-page.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes 3085ddd9 (only the latest business switch updates the shell; superseded completions and failures change nothing) and 75fdb401 (an early read answering after 10 s is dropped and getMe fetches fresh).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Unit tests one file at a time: app static-shell 2/2, headers 9/9, guards 10/10, version-metadata 2/2; web early 3/3, api-early 4/4, session 11/11, analytics 5/5, settings/team 4/4, settings/keys 8/8. Typecheck app and web pass; Biome clean.
- Astra high review (247 s): static serving, CSP hash, headers, immutable caching and missing-asset answers confirmed fine. 2 real P2 issues: out-of-order business switches can show the wrong business; a late early response bypasses the 10 s freshness check. Fixes sent to the implementer.
- After review fixes: session 13/13, early 4/4, api-early 5/5 (new tests failed first); @cmo/web typecheck and Biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:32:12.3332449+05:00 — Task claimed.
- 2026-12-03T14:40:29.1192704+05:00 — Plan WS1-edge-page.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:14.7726284+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:08:53.5799715+05:00 — Implementation done: 8 commits on perf/edge-page (static /app shell, early session and config reads, immutable hashed files, version affinity runbook, D1 region doc, CF_VERSION_METADATA binding, instant business switch, query cache cleared on person change). e2e not run. Astra high review started.
- 2026-12-03T15:09:36.2174249+05:00 — Himesh dashboard steps before release: Transform Rule cmo-app version affinity (header Cloudflare-Workers-Version-Key = ip.src, not /health); confirm D1 region of the 3 production databases is North America.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
