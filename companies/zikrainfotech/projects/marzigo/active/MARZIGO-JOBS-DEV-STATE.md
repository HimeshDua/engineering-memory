<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-JOBS-DEV-STATE",
  "title": "Local usage log: cmo-jobs dev uses the shared local state",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/jobs-dev-persist",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/jobs-dev-persist",
  "claimId": "75cb4c7d-3aef-4cdd-9202-f1c71ea7dfd9",
  "startedAt": "2026-12-04T00:40:23.8200899+05:00",
  "updatedAt": "2026-12-04T00:48:20.9921326+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or active record edits apps/jobs/package.json; this is a one-line dev script fix",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-JOBS-DEV-STATE: Local usage log: cmo-jobs dev uses the shared local state

## Summary
<!-- engineering-memory:summary:start -->
Local tool calls now show on Activity: cmo-jobs writes the usage log into the same local database as the app.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Local Activity stayed empty: tool calls never showed on the page during pnpm dev.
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
- 2026-12-04T00:40:23.8200899+05:00 — Task claimed.
- 2026-12-04T00:47:17.3483251+05:00 — Root cause: apps/jobs dev had no --persist-to, so the usage queue consumer wrote to an unmigrated local D1 (no such table: call_record) and messages went to the dead letter queue.
- 2026-12-04T00:47:33.5466886+05:00 — Fix (D928): apps/jobs dev uses --persist-to ../../.wrangler/state like app and public; commit on fix/jobs-dev-persist, not pushed.
- 2026-12-04T00:47:45.4317583+05:00 — Checks: ran app (8807) and jobs (8809) via their dev scripts; one usage.summary call landed in call_record, queue 1/1, no usage_write_failed, /api/activity listed it; biome clean.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
