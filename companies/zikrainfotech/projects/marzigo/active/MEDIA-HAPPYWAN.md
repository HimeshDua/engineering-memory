<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MEDIA-HAPPYWAN",
  "title": "Name HappyWan and read input video price keys on the live video list",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/media-happywan",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/media-happywan",
  "claimId": "214ef464-2214-404b-b1e8-7ec35445dc2e",
  "startedAt": "2026-12-15T16:09:15.4596985+05:00",
  "updatedAt": "2026-12-15T12:22:02Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 599, 748, 754 and the flagged branches touch site edits, connect links, Activity and the landing page; none touches named video models or the live video price parser",
  "changeRequest": {
    "provider": "github",
    "id": "757",
    "url": "https://github.com/marzigo/marzigo/pull/757",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/media-happywan",
    "title": "THECMO-258: HappyWan on media.video, clips up to 45 seconds (D1177)",
    "updatedAt": "2026-12-15T12:22:02Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MEDIA-HAPPYWAN: Name HappyWan and read input video price keys on the live video list

## Summary
<!-- engineering-memory:summary:start -->
THECMO-258 part 2: users can name HappyWan for video, and HappyWan Prime and Wan 3.0 Prime run from the live list.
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
- Independent read-only review (reviewer subagent, Sonnet) on 2026-12-15: no findings; checked 45 s ceiling, row choice for draft, best, continue and video_item_id, hold vs bill, parser scope, dashes.
- After the fix round: pnpm contracts no drift (272 tools); app media-openrouter 217, video 25, connector catalog 44; catalog contracts 1688; core media models 34; skills:check up to date; app tsc src and test clean; Biome clean on changed files.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T16:09:15.4596985+05:00 — Task claimed.
- 2026-12-15T16:09:16.3278839+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T16:31:10.5401242+05:00 — Built on feat/media-happywan: live video reader skips never-sent input_video_seconds keys; HappyWan named on three rows (720p, 1080p, 480p draft), all charged on the bill; duration ceiling 45 s; decision D1177.,Targeted checks passed: adapters (1904 tests), catalog (1576), core media tests, app media-openrouter, video, d877, connector catalog; pnpm contracts no drift; tsc clean for adapters, catalog, core.
- 2026-12-15T17:01:36.9726129+05:00 — Opus high re-review: ship after fixes, no money bug; fixed in 57d39474b and 00510b2ee: tool text and skill say 2 to 45 s, length refusal points at alibaba/happywan, bill-charged rows no longer claim a 5 s charge, continue refusal lists HappyWan.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `media.video` takes `model: "alibaba/happywan"` (HappyWan). It makes clips of 2 to 45 seconds with sound, from words or from a start and end frame.
  - 720p by default, 1080p at `quality: "best"`, 480p with `draft: true`.
  - At cost from OpenRouter's list (D851): $0.1055, $0.211 and $0.0528 a second.
  - Charged on what OpenRouter bills, never more than the hold. The hold counts 5 seconds at least, since no HappyWan bill has shown its shortest billed clip yet (D1177).
- `duration_seconds` now goes up to 45. Every other model keeps its own lengths. A long ask on another model gets a refusal that points at HappyWan, unless the call needs reference pictures, elements or a source video.
- The live video list now reads models that list a price for a video sent in (`input_video_seconds_*`). Marzigo never sends a video to a live model, so HappyWan Prime and Wan 3.0 Prime now run by id on `media.any_model`.
- The tool text, the `marzigo-video` skill (1.4.4) and a release note say all of this.

## How to test
```bash
pnpm contracts
cd apps/app && npx vitest run test/tools/media-openrouter.test.ts test/tools/video.test.ts test/connector/catalog.test.ts
cd packages/core && npx vitest run test/media/models.test.ts
```

## Checks run locally
- `pnpm contracts`: no drift (272 tools, 42 files).
- App: media-openrouter 217, video 25, connector catalog 44 passed.
- Catalog package 1904 and contracts 1688 passed. Core media models 34 passed.
- `tsc --noEmit` for apps/app (src and test) clean. `pnpm skills:check` up to date. Biome clean on changed files.
- Two independent reviews (Sonnet, then Opus high): no money bug. Their fixes are in this branch.

## Plan updates
New rows in `packages/catalog/rate-card.csv`, to copy into `plan/product/rate-card.csv`:

| Row | Unit | Price |
|---|---|---|
| `media.video_happywan` | second | $0.1055 |
| `media.video_happywan_1080` | second | $0.211 |
| `media.video_happywan_480` | second | $0.0528 |

## Follow-ups
- After merge: one 2 to 3 second HappyWan call at 720p on staging. It confirms the request shape and the shortest billed clip.
- Live HappyWan Prime and Wan 3.0 Prime hold only the seconds made (D450). If they bill 5 seconds at least, a very short clip runs below cost until the over-cost pause stops the model.
- `videoNote` still says "is charged as N seconds" for live models, which are charged on the bill.
- Merge order: this PR first. The reAPI PR touches the same rate-card lines, the bill-charged list and the skill version, so it rebases after this one.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799929322&installation_model_id=444514&pr_number=757&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F757&variant=show_it_working&signature=187d8a15509fb32057c2004ec7ad483367f331d0992dc82a962b587b4829553e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/757?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
