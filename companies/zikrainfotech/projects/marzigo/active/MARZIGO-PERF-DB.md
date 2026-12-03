<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-DB",
  "title": "Speed: Activity query and measured indexes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/db",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-db",
  "claimId": "0ce2b03f-dc4f-4f06-af00-79b19a058ddc",
  "startedAt": "2026-12-03T14:32:42.9684796+05:00",
  "updatedAt": "2026-12-03T16:52:22.2420706+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-DB: Speed: Activity query and measured indexes

## Summary
<!-- engineering-memory:summary:start -->
Activity, files and usage queries use new indexes and lighter reads, so those screens stop waiting on slow database scans.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS6-db.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Merged origin/main f6029a6a (dbaddcea); perf index migration regenerated as core 0086 after main's 0085_github_install_request (4440844d). Final decision numbers D879 to D883 pending shift.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One file at a time: core answered-index 3, list-plan 2, page-plan 1, projection-lag 1, library-page 1, library 46, library-folders 24; db perf-indexes 3, schema 58, journal 4, expand-only 4; app files-uploads 12/12. db, core, app typecheck 0; Biome clean. DB-01 plan-phase figure 19,960 ms to 22 ms.
- High-risk Astra review (213 s): no real issues. Probes: all 3 migration chains apply, drizzle-kit generates no further diff, both approval lookups and wallet spend use the new indexes, contacts paging correct with ties, nulls, deleted and merged rows, PRAGMA optimize supported by D1. Gap: projection-lag test does not overlap writes with the job.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:32:42.9684796+05:00 — Task claimed.
- 2026-12-03T14:41:48.0020651+05:00 — Plan WS6-db.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:31.2007095+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:24:40.1067985+05:00 — Implementation done: 9 commits on perf/db incl. a merge of origin/main 8c5776f3; migrations usage 0003, contacts 0007, core 0085 (PRAGMA optimize core only); Files list uses searchItemPage (API-08). drizzle-kit SQL for the 2 expression indexes fixed by hand. High-risk Astra review started.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
