<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MUSE-VIDEO-2",
  "title": "Add Meta Muse Video 2 as a named video model",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/media-muse-video-2",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/muse-video-2",
  "claimId": "c26626b9-fa01-4351-b631-ceffd52939e1",
  "startedAt": "2026-12-18T17:59:13.0635019+05:00",
  "updatedAt": "2026-12-18T13:27:24Z",
  "completedAt": "2026-12-18T13:27:24Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 599, 809, 810 are site edits, links, landing film and consent screen; none adds a video model. Historical records are finished media tasks.",
  "changeRequest": {
    "provider": "github",
    "id": "811",
    "url": "https://github.com/marzigo/marzigo/pull/811",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/media-muse-video-2",
    "title": "THECMO-292: Add Muse Video 2 as a named video model",
    "updatedAt": "2026-12-18T13:27:27Z",
    "mergedAt": "2026-12-18T13:27:24Z",
    "closedAt": "2026-12-18T13:27:24Z"
  }
}
engineering-memory:metadata:end -->

# MUSE-VIDEO-2: Add Meta Muse Video 2 as a named video model

## Summary
<!-- engineering-memory:summary:start -->
Owners can now pick Meta Muse Video 2 for clips from words, 4 to 30 seconds at 720p with sound.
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
- D1296: Muse Video 2 named on row media.video_muse, charged on bill, words only, no references until a live call.,Muse Image 2 deferred by Himesh: per-token price with no token count; needs one staging measurement.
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
- biome, tsc (adapters, core, catalog, app and app tests), contracts no drift, vitest: adapters catalog 36, core models 34, catalog 1914, app media-openrouter + connector catalog + video 291.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T17:59:13.0635019+05:00 — Task claimed.
- 2026-12-18T17:59:13.7426997+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T18:24:15.6743636+05:00 — Ticket THECMO-292 linked to PR 811 (title and body).
- 2026-12-18T18:27:29.0230214+05:00 — PR 811 merged to main with a merge commit after all checks passed (check, Preview, MCP Inspector, e2e).
- 2026-12-18T13:27:24Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-292

## What changed

- **Muse Video 2 is a named video model.** `media_video` with `model: "meta/muse-video-2"` makes clips from words only: 4 to 30 seconds at 720p, with sound. Every quality stays 720p. It runs on a new row, `media.video_muse`, priced at $0.0844 a second ($0.08 list price plus the credit fee). Like HappyWan, it is charged on what the model bills and never more than that row.
- **It refuses inputs it cannot take, before any hold.** That covers a start or end frame, references, elements, a video sent in, continuing a clip, and drafts. Its listing has no frame images and no reference limit.
- **The live model list now reads Muse's price keys.** `video_output_seconds_*` counts as a price per second, and `video_input_seconds` as a charge Marzigo never sends. Before this change, the reader dropped any model priced with these keys.
- **Supporting changes:** decision D1296, a progress line, a release note, and one line in the video skill's model guide (version 1.4.8).

## How to test

- `pnpm test --filter @cmo/adapters`: `openrouter-catalog.test.ts` reads the Muse listing.
- `apps/app`: run `vitest run test/tools/media-openrouter.test.ts`. The named-model table runs Muse on `media.video_muse`, and a new test checks the refusals.
- After merge, one Muse clip on staging confirms its shortest billed length. It is held at 4 seconds and charged on the bill until then.

## Plan updates

- New rate card row `media.video_muse`. A person copies it to `plan/product/rate-card.csv`.

## Follow-ups

- **Muse Image 2** (`meta/muse-image-2`). It is priced per token, $2.40 a million, but its listing doesn't say how many tokens one image uses. One staging call should measure that, then it gets its own token profile and rows, as MAI-Image did.
- **Muse Video 2 references.** The listing takes images, video and audio as inputs. One live call needs to show how they bill before Marzigo sends any.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/811?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
