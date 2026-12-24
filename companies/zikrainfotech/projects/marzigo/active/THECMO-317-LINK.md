<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-317-LINK",
  "title": "Link the staging jobs Worker to the video server",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-317-render-link-staging",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-317",
  "claimId": "9e124ddb-74f1-47a2-a9e9-e75f5c7e03e7",
  "startedAt": "2026-12-24T19:18:27.9435413+05:00",
  "updatedAt": "2026-12-24T19:25:25.0328496+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only adds one staging service binding to apps/jobs/wrangler.jsonc. THECMO-316 is voice copies, and no open PR changes that file.",
  "changeRequest": {
    "provider": "github",
    "id": "879",
    "url": "https://github.com/marzigo/marzigo/pull/879",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "chore/thecmo-317-render-link-staging",
    "title": "THECMO-317: Link the staging jobs Worker to the video server",
    "updatedAt": "2026-12-24T14:23:22Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- 2026-12-24T19:25:25.0328496+05:00 — Draft PR 879 opened from 54fe8ab39 by the supervising session, on the yes Himesh gave there. After the merge: check the staging deploy.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-317. Decision: D1383 (step 3 of `docs/runbooks/marzigo-cloud.md`), no new decision.

## What changed
The staging jobs Worker can now reach the video server that joins clips. It is one service binding, `RENDER`, in the staging part of `apps/jobs/wrangler.jsonc`.

Nothing changes for customers. `video.join` stays switched off, and production has no link yet.

## How to test
- After the merge, "Deploy to staging" passes on `main`.
- On staging, `video.join` is still refused, because its release flag has no row there.

## Checks
- Dry run of the `cmo-jobs` staging deploy.
- One real call from a laptop to the staging video server through the same link: three made-up clips joined into one 14 second video.
- Not run: any test suite locally. The staging deploy with this binding has not run with the CI token yet.

## Good to know
The binding needs `marzigo-render-staging` and its `RenderServer` entrypoint to exist. Both have been deployed since 2026-12-23. This deploy does not touch containers, so it does not need the "Containers Edit" permission.

## Follow-ups
1. Switch `video.join` on for staging and ask for a join from Claude.ai.
2. Do about ten joins there, then set the final price.
3. Add "Containers Edit" to both deploy tokens before production.

No screens changed. Spec questions: none.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800714202&installation_model_id=444514&pr_number=879&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F879&variant=show_it_working&signature=b4a2200fe6e71d61668ad1ce4dddb9c9be7229f5669acf0fcc47f9e518a63f8d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/879?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
