<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "TOKEN-IMAGE-PRICING",
  "title": "Price token-billed image models with family token profiles",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/token-image-pricing",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/token-image-pricing",
  "claimId": "90ac4e1f-e250-4978-896f-70039f11a176",
  "startedAt": "2026-12-15T16:20:00.9169225+05:00",
  "updatedAt": "2026-12-15T14:09:06Z",
  "completedAt": "2026-12-15T14:09:06Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Parallel THECMO-258 parts 2 and 3 touch the video parser and a video supplier; this touches only the image price reader and image rows; other open PRs are site, connect and Activity work",
  "changeRequest": {
    "provider": "github",
    "id": "759",
    "url": "https://github.com/marzigo/marzigo/pull/759",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/token-image-pricing",
    "title": "THECMO-258: image models priced per token run by id (D1179)",
    "updatedAt": "2026-12-15T14:09:11Z",
    "mergedAt": "2026-12-15T14:09:06Z",
    "closedAt": "2026-12-15T14:09:06Z"
  }
}
engineering-memory:metadata:end -->

# TOKEN-IMAGE-PRICING: Price token-billed image models with family token profiles

## Summary
<!-- engineering-memory:summary:start -->
THECMO-258 part 1: Google, OpenAI and MAI image models run by id with a safe price, and the quality levels move to Nano Banana 3, GPT Image 2.6 and MAI-Image 2.7 Flash.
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
- Stacked head 0684498fe: media-openrouter 218, video 25, connector catalog 44, core media models 34, catalog contracts 1688, skills build 49, openrouter-token-rows 17, openrouter-catalog 35, reapi 14, media-video-reapi 4, jobs media-job-reapi 5; tsc adapters, core, app src and test clean; contracts no drift; skills:check up to date; Biome clean.
- PR 759 head 6be71dfb1 (main incl. PRs 758 and 761 merged in) all green before merge: check job, Preview, MCP Inspector, e2e. Pre-push: contracts no drift, skills:check up to date, app tsc clean, connector catalog and media-openrouter 262/262, openrouter token rows and catalog 52/52.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T16:20:00.9169225+05:00 — Task claimed.
- 2026-12-15T16:20:01.6087912+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T17:01:55.4433128+05:00 — Built on feat/token-image-pricing (4 commits): token profiles per family, token-aware live reader with 1.5x on live models, 10 new rows from scripts/image-token-rows.ts, levels moved to Nano Banana 3, GPT Image 2.6 Sunburst and MAI-Image 2.7 Flash, MAI-Image 2.7 named; decision D1176. Two Opus high reviews running (price math, level-move regressions).
- 2026-12-15T17:18:40.9257479+05:00 — Two Opus high reviews: token math sound; moving the levels to unmeasured models was the money risk and caused every regression. Fix round 6db30c389 (now 60701ca7d): levels and rate card exactly as main, token models run by id on media.any_model at 1.5x, GPT-5.4 Image 2 off, no-1K listings dropped, dearer price wins, rowAtCost rounds up, live GPT Image sends quality high. Level move saved on wip/image-levels-move for a measured follow-up. Decision renumbered D1176 to D1179 (D1176 used by www-calm-public-pages).
- 2026-12-15T18:02:19.2963932+05:00 — Fix 556fdcb13: model list note, media.models text and the image studio, ad creative and video skills now say image models priced per token from Google, OpenAI and Microsoft are reachable. Stacked on feat/reapi-seedance-face (20991d864, 0684498fe); marzigo-video 1.4.6; decisions D1177, D1178, D1179 in order.
- 2026-12-15T19:08:51.8617767+05:00 — Merged PR 759 with a merge commit. Still open: staging calls for the new image models to measure real token counts; then the level move kept on local branch wip/image-levels-move can be judged on data.
- 2026-12-15T14:09:06Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- OpenRouter prices Google, OpenAI and Microsoft image models per token, so the live list dropped 26 of its 68 image models. A table of token profiles per family (`packages/adapters/openrouter/token-profiles.ts`) now turns those prices into a price per image.
- These models now run by id on `media.any_model`. Examples: Nano Banana 3, Gemini 3 Pro Image, Gemini 3.1 Flash Image, GPT Image 2.6 and 2.5, MAI-Image 2.7 and 2.7 Flash.
  - The hold is 1.5 times the profile, since the token counts are a family guess (D1179).
  - The charge is the bill, never more than the hold. A model billed over its hold 3 times in a day is paused (existing rule).
- Fail closed: a model stays off when it has no profile (MiniMax, Tencent), an unknown price line, a missing price, or sizes without 1K. GPT-5.4 Image 2 stays off, since it reasons and the profile counts no thinking.
- Where OpenRouter lists two prices, the dearer one is used. Live GPT Image models are sent `quality: "high"`, the quality their token count assumes.
- One extra read of `/api/v1/models?output_modalities=image` gives the prices the endpoint lines leave out. The live-list cache key moves to `media:models:v4`.
- `scripts/image-token-rows.ts` prints named rows from the profiles. A test rebuilds today's measured rows to the micro-USD.
- The quality levels and the rate card do not change.

## How to test
```bash
cd packages/adapters && npx vitest run test/openrouter-token-rows.test.ts test/openrouter-catalog.test.ts test/openrouter.test.ts
cd apps/app && npx vitest run test/tools/media-openrouter.test.ts
node scripts/image-token-rows.ts
```

## Checks run locally
- Adapters: token rows, catalog and openrouter 107 passed.
- App: media-openrouter 215 passed; video and connector catalog passed.
- Core: schedule, media models and task budget 94 passed. Catalog contracts 1688 passed.
- `tsc --noEmit` clean for adapters, core, catalog and apps/app (src and test), and for the script.
- `pnpm contracts` no drift, `pnpm skills:check` up to date, Biome clean, `rate-card.csv` unchanged.
- Two Opus high reviews (price math; regressions). The first version also moved the quality levels to the new models. Both reviews traced the money risk and every regression to that move, so it was taken out.

## Plan updates
None. No price changes.

## Follow-ups
- After merge: one staging call per new model by id (Nano Banana 3, GPT Image 2.6 Sunburst, MAI-Image 2.7 and its Flash), at 1:1 with a long prompt and one reference. The bills measure their token counts.
- Then move the levels (standard Nano Banana 3, best GPT Image 2.6 Sunburst, fast MAI-Image 2.7 Flash) on measured rows. That work is kept on a local branch. It must also handle timed jobs that name the old ids, `usage.estimate` with old row ids, and the supplier key's model allowlist.
- Known gap (D1179): the 1,100 prompt tokens assume about 4 characters a token. A long non-Latin prompt can bill above the hold on a named row.

## Spec questions
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/759?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
