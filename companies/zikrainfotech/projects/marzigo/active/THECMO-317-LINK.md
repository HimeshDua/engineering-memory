<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-317-LINK",
  "title": "Link the staging jobs Worker to the video server",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-317-render-link-staging",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-317",
  "claimId": "9e124ddb-74f1-47a2-a9e9-e75f5c7e03e7",
  "startedAt": "2026-12-24T19:18:27.9435413+05:00",
  "updatedAt": "2026-12-24T19:21:10.2780795+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only adds one staging service binding to apps/jobs/wrangler.jsonc. THECMO-316 is voice copies, and no open PR changes that file.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-317-LINK: Link the staging jobs Worker to the video server

## Summary
<!-- engineering-memory:summary:start -->
Staging's background jobs can reach the video server that joins clips. Nothing changes for users: joining on Marzigo Cloud stays switched off.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The video server runs on staging since 2026-12-23, but cmo-jobs had no service binding to it, so a cloud join could not run.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Staging only: production gets its link after its own cmo-render is deployed (runbook marzigo-cloud.md step 3).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/jobs/wrangler.jsonc: staging service binding RENDER to marzigo-render-staging, entrypoint RenderServer.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc for apps/jobs source and tests, Biome on the file, wrangler dry run for staging (lists env.RENDER) and production (no link).,Staging has no release_flag row for video.join, so the tool is still off. Vitest and e2e were not run locally.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T19:18:27.9435413+05:00 — Task claimed.
- 2026-12-24T19:18:30.0579641+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T19:18:34.8920677+05:00 — Task rebound: Work happens in the session worktree; the planned path was never created
- 2026-12-24T19:21:10.2780795+05:00 — Committed locally as 54fe8ab39, not pushed. A supervising session relayed a yes for push, PR and merge; waiting for Himesh's own yes. PR text: .tmp/plans/2026-12-24-render-link/pr.md.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
