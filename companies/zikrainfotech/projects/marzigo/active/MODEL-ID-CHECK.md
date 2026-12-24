<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MODEL-ID-CHECK",
  "title": "Warn when a supplier drops a fixed model id",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/model-id-check",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/laughing-bohr-a8037b",
  "claimId": "4d29ddfd-feec-4e05-977c-1ca97f3ba291",
  "startedAt": "2026-12-24T19:49:11.5538449+05:00",
  "updatedAt": "2026-12-24T20:06:25.8599910+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New nightly check of fixed model ids. MEDIA-WATCH-MODEL (PR 880) moves one id and adds no check; open PRs 599 865 874 do not add one.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MODEL-ID-CHECK: Warn when a supplier drops a fixed model id

## Summary
<!-- engineering-memory:summary:start -->
The team now gets a warning when OpenRouter drops or is ending a model Marzigo uses, before customers hit the failure (built, not merged).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1409: daily check of every fixed OpenRouter model id against the public all-models list; production emails the team; 30 day warning before a listed end date.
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
- Typecheck (adapters, adapters tests, jobs, jobs tests, app) and Biome on edited files passed; tests not run locally; no live cron run.
- After merging main c2b518ddc: typecheck and Biome passed; a live run of the check found no gone or ending id; added the saved voice model; tests not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T19:49:11.5538449+05:00 — Task claimed.
- 2026-12-24T19:49:12.9172984+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T19:49:27.2308084+05:00 — Task rebound: Planned path replaced by the real session worktree
- 2026-12-24T19:52:19.5616662+05:00 — Committed locally as 9b49ec3b9 on feat/model-id-check; not pushed; independent review running.
- 2026-12-24T19:55:08.9823106+05:00 — Independent review found no bug; its one test gap is fixed. Committed locally, not pushed; push and draft PR wait for Himesh.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
