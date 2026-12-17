<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-288-MEDIA-LIMITS",
  "title": "Non-video media model limits match vendor pages",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-288-media-limits",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/trusting-elbakyan-f59875",
  "claimId": "aa762c3e-fd27-4e69-8a41-3a70a95a4c36",
  "startedAt": "2026-12-17T19:38:23.4661133+05:00",
  "updatedAt": "2026-12-17T15:17:27Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Non-video media limits (images, presenter, music, edit); stacks on fix/thecmo-288-video-models; other PRs are ads, setup flow and site work",
  "changeRequest": {
    "provider": "github",
    "id": "789",
    "url": "https://github.com/marzigo/marzigo/pull/789",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-288-media-limits",
    "title": "THECMO-288 follow-ups: media limits match the model pages",
    "updatedAt": "2026-12-17T15:17:27Z",
    "mergedAt": null,
    "closedAt": null
  }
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
## What changed

Some media models could do more than Marzigo let them. We had read each model's listed fields and missed what its model page says. Each limit below was checked again on the live vendor page on 2026-12-17.

- **Grok Imagine Image 2.0** takes 5 images sent in, up from 3. Extra images bill on the existing `media.image_grok_input` row (D1230).
- **GPT Image 2.5 Sunburst** (image quality best) makes 4:5 images (D1230).
- **`media_presenter`** takes `video_item_id`: a short video of the presenter (MP4 or MOV, 15 s and 50 MB at most). It works alone or with a photo of the same person. `image_item_id` is now optional, and a call needs one of the two. The price does not change, because HeyGen bills only the seconds made. `aspect_ratio` crops the photo only, so it is refused with a video (D1231).
- **`media_music`** takes `image_item_ids`: up to 10 Library pictures (PNG, JPEG or WebP) for the music to follow. The price does not change, because Lyria is priced per request (D1232).
- **`media_video_edit`** takes `aspect_ratio` at quality best (Runway Aleph 2, 8 shapes). FLUX Video Edit (standard) refuses a shape before the yes. The approval preview shows the new shape, and the hold does not change (D1233).

## How to test

- `pnpm contracts`: drift only in `media.json`, `openapi.json` and `catalog.json` for the three tools above.
- Vitest: `packages/catalog` contracts; `packages/adapters` openrouter, openrouter-video-d877 and openrouter-catalog; `apps/app` media-openrouter, media-input-before-yes, media-video-d877 and connector/catalog.
- On the Preview, run `media_presenter` with only `video_item_id`, `media_music` with 2 pictures, and `media_video_edit` with `quality: best, aspect_ratio: "9:16"`.

## Stack

This PR is based on `fix/thecmo-288-video-models` (PR 787) and targets it, so the diff shows only this work. Merge 787 first, then retarget this PR to `main`.

## Follow-ups

- The `marzigo-video` skill (`SKILL.md` and `references/models.md`) still says a presenter takes a photo only. A skill edit needs a version bump, so it is left out here.
- Check one Lyria call with pictures on staging. GIF is refused because Google lists no GIF input; this is not checked live.

## Plan updates / owner questions

These need a price, so this PR does not change them:
- HeyGen Avatar 6 at 2K (`duration_seconds_2k`, $0.145 a second; Turbo $0.0875).
- HeyGen Video 1 longer durations, or references.
- MiniMax H3 reference images.
- OpenRouter now lists `google/lyria-4` ($0.10 a request, full songs, instrumental audio references). Should we offer it?

The plan's `media.music` contract has no `image_item_ids` yet. It is listed as a plan deviation in `contracts.test.ts`.

No release note change needed beyond `changes/fix-thecmo-288-media-limits.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800112647&installation_model_id=444514&pr_number=789&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F789&variant=show_it_working&signature=81d7f47c13a5cae54ee665c8a140f252874d6773e081c481a2d9cdcb5f6ab260"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/789?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
