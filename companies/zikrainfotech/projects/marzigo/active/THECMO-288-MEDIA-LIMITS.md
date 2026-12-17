<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-288-MEDIA-LIMITS",
  "title": "Non-video media model limits match vendor pages",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-288-media-limits",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/trusting-elbakyan-f59875",
  "claimId": "aa762c3e-fd27-4e69-8a41-3a70a95a4c36",
  "startedAt": "2026-12-17T19:38:23.4661133+05:00",
  "updatedAt": "2026-12-17T20:05:35.2749143+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Non-video media limits (images, presenter, music, edit); stacks on fix/thecmo-288-video-models; other PRs are ads, setup flow and site work",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-288-MEDIA-LIMITS: Non-video media model limits match vendor pages

## Summary
<!-- engineering-memory:summary:start -->
Media tools take what the model pages allow: Grok 5 images, GPT Image 4:5, a presenter video, music pictures and a new shape on Aleph 2 edits.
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
- D1225 Grok 5 images, GPT Image 2.5 Sunburst 4:5,D1226 media.presenter video_item_id (15 s, 50 MB), image optional, no aspect_ratio with a video,D1227 media.music image_item_ids up to 10, no price change,D1228 media.video_edit aspect_ratio on best (Aleph 2) only
- Renumbered to D1230 (images), D1231 (presenter video), D1232 (music pictures), D1233 (Aleph shape): D1225 to D1227 were taken on other branches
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
- tsc adapters, catalog, app src and tests clean; biome clean on changed files,pnpm contracts: drift only media.music, media.presenter, media.video_edit, then written and clean,Vitest: catalog contracts 1691, adapters 147, app media/before-yes/d877/video/connector 354, core 112, jobs media-job 55,One independent review (Opus): no P1; 2 P2 and 1 nit fixed; skill text left as follow-up
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T19:38:23.4661133+05:00 — Task claimed.
- 2026-12-17T19:38:24.5736397+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T19:38:41.7124648+05:00 — Task rebound: Desktop session worktree is the task worktree
- 2026-12-17T20:05:35.2749143+05:00 — Handoff: fix/thecmo-288-media-limits has 5 local commits on fix/thecmo-288-video-models (PR 787), not pushed; PR body in .tmp/pr; rebase on PR 787 and rescan D-numbers before push
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
