<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MUSE-IMAGE-2",
  "title": "Add Muse Image 2 as a named image model",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/media-muse-image-2",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/muse-image-2",
  "claimId": "3880ccb7-027f-4546-b13a-7715e91a86f3",
  "startedAt": "2026-12-18T21:12:21.5845555+05:00",
  "updatedAt": "2026-12-18T17:06:30Z",
  "completedAt": "2026-12-18T17:06:30Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical media tasks only; new model Muse Image 2 not covered by any",
  "changeRequest": {
    "provider": "github",
    "id": "813",
    "url": "https://github.com/marzigo/marzigo/pull/813",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/media-muse-image-2",
    "title": "THECMO-292: Add Muse Image 2 as a named image model",
    "updatedAt": "2026-12-18T17:06:32Z",
    "mergedAt": "2026-12-18T17:06:30Z",
    "closedAt": "2026-12-18T17:06:30Z"
  }
}
engineering-memory:metadata:end -->

# MUSE-IMAGE-2: Add Muse Image 2 as a named image model

## Summary
<!-- engineering-memory:summary:start -->
Muse Image 2 is a new image model at about a cent an image, charged on the real bill.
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
- Vitest app 380, core 94, adapters 148, catalog 1914, jobs 55; tsc six packages; biome; contracts no drift; skills check; two independent reviews; CI check, Preview, MCP Inspector and e2e green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T21:12:21.5845555+05:00 — Task claimed.
- 2026-12-18T21:12:23.8004035+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T22:06:36.7299388+05:00 — PR 813 merged 2026-12-18: Muse Image 2 named model plus Muse Video 2 references, video in, continue and edit (D1298). No release yet; owner holds release.
- 2026-12-18T17:06:30Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-292

## What changed

### Muse Image 2 (new)
- Meta's Muse Image 2 (`meta/muse-image-2`) is a named model on `media.image`, `media.edit` and `media.product_photo`. Everything its listing offers is wired: up to 10 reference pictures, edits, up to 10 images a call, 7 aspect ratios.
- `media.image_muse`: $0.0106 an image ($0.01 x 1.055). OpenRouter's images API lists one flat price per image.
- `media.image_muse_input`: $0.0106 per image sent in, a ceiling, since the listing has no price for images sent in. Named image rows charge the bill, never more than the quote (D870), so a call pays nothing for images sent in while Meta bills none.
- Runs as a media job, like Grok and Seedream.

### Muse Video 2 (shipped words-only in PR 811; now every input its model page lists)
OpenRouter's model page says it takes up to 20 reference images, reference audio, and edits or extends clips. PR 811 missed this (same gap as HappyWan in PR 757).
- **References:** 6 pictures (Marzigo's limit) and one voice sample in `reference_item_ids`. No extra price.
- **Video sent in:** `video_item_id` on the new row `media.video_muse_video_in`, $0.0844 a second, held on seconds made plus 15 sent in.
- **Continue a clip:** `continue_from_item_id` sends the last frame and the clip's voice as references, like Seedance 2.5 (Muse has no start frame).
- **Edit a clip:** `media_video_edit` takes an optional `model: "meta/muse-video-2"` on the new row `media.video_edit_muse`, $0.1688 a second of clip ($0.08 in + $0.08 out, with the fee). It sends the clip's length raised to 4 seconds and makes new sound.
- All charged on what the model bills, never more than the quote (D869).

Skills: image studio 1.4.4, video 1.4.9. D1298, progress entry, two release notes.

## How to test
- `media_image` with `model: "meta/muse-image-2"`; `media_edit` with it and one Library picture.
- `media_video` with `model: "meta/muse-video-2"` and `reference_item_ids` (pictures plus a voice), then with `video_item_id`, then with `continue_from_item_id`.
- `media_video_edit` with `model: "meta/muse-video-2"` on a Library clip.

## Checks run
- Vitest: app media, video D877, D982, catalog, video and input-before-yes (380, then 340 after review fixes), core (94), adapters (148), catalog (1,914), jobs media-job (55).
- tsc for adapters, core, catalog, testing, app and jobs. Biome. Contracts: no drift. Skills check up to date.
- Two independent reviews (image part, video part): no P1. One P2 (price note on a short own clip edited by Muse) and four wording nits, all fixed.

## Plan updates
- New prices: `media.image_muse`, `media.image_muse_input`, `media.video_muse_video_in`, `media.video_edit_muse`. A person copies them to `plan/product/rate-card.csv`.

## Follow-ups
- One staging Muse Image 2 edit with a picture sent in, to confirm Meta bills nothing for it.
- One staging Muse Video 2 edit, to confirm the bill and that it keeps the clip's shape with no `aspect_ratio`.

<!-- engineering-memory:change-description:end -->
