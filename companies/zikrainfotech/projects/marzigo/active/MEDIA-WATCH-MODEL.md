<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MEDIA-WATCH-MODEL",
  "title": "media.watch uses a supported video model",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/media-watch-model",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/laughing-bohr-a8037b",
  "claimId": "db07d63a-3d1e-48bc-b24b-c731c46f792f",
  "startedAt": "2026-12-24T19:22:49.1855469+05:00",
  "updatedAt": "2026-12-24T15:03:19Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR changes the watch model or watch.ts. Open PRs touch shared files for voice and Midjourney only.",
  "changeRequest": {
    "provider": "github",
    "id": "880",
    "url": "https://github.com/marzigo/marzigo/pull/880",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/media-watch-model",
    "title": "Watch a video works again: move media.watch off a retired model",
    "updatedAt": "2026-12-24T15:03:19Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MEDIA-WATCH-MODEL: media.watch uses a supported video model

## Summary
<!-- engineering-memory:summary:start -->
Watching a video works again: media.watch moved off a retired model; long videos now run without asking first.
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
- D1408: gemini-3.5-flash-lite on the same Google AI Studio route; gemini-3.8-flash rejected because its price doubles 2027-01-01.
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
- Typecheck, Biome, contract drift and skills build check passed after merging main; tests not run locally (CI runs them); one independent Opus review, its one comment fix applied.
- PR 880 on 1d319c80f: check, Preview, MCP Inspector and e2e passed; e2e rerun once after a Lighthouse NO_NAVSTART crash.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T19:22:49.1855469+05:00 — Task claimed.
- 2026-12-24T19:22:51.4642998+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T19:25:01.3859823+05:00 — Task rebound: Desktop session may edit only its own worktree
- 2026-12-24T19:35:59.8487561+05:00 — Committed at 1d319c80f on fix/media-watch-model, not pushed; PR text in .tmp/pr/media-watch.md; after merge run one media_watch on staging as Juniper Street Bakery.
- 2026-12-24T19:52:24.9134264+05:00 — PR 880 draft check passed on 1d319c80f; marked ready by the supervising chat; e2e run in progress.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

Watching a video works again. `media.watch` failed on every call, because its model (`google/gemini-2.5-flash`) was dropped by OpenRouter and answers 404. It now uses `google/gemini-3.5-flash-lite` on the same Google AI Studio route (D1408).

One behavior change: **no video asks for a yes first any more.** The most a watch can hold is about $0.41, under the $0.50 ask line. The longest video is now 2 hours 45 minutes (was 2 hours 52 minutes).

## Model choice

`gemini-3.5-flash-lite` is the replacement Google names for 2.5 Flash, and it has no end date. The trade-off: `gemini-3.8-flash` would read small detail better, but its standard price doubles on 2027-01-01 and it costs 2.5 to 5 times as much.

## Plan updates

`plan/product/rate-card.csv` row `media.watch` still names Gemini 2.5 Flash, the old rates and "shows its price first". The code's rate card is updated.

| | Old | New |
|---|---|---|
| Video and text input, per million tokens | $0.30 | $0.30 |
| Audio input, per million tokens | $1.00 | $0.30 |
| Output, per million tokens | $2.50 | $2.50 |
| Hold, 1 minute video | about $0.05 | about $0.05 |
| Hold, 1 hour video | about $0.27 | about $0.18 |
| Hold, longest video or unknown length | about $0.67, asked first | about $0.41, runs |

The unit price ($0.000106 for $0.0001 of model cost) is unchanged. A customer is still charged what the model bills, never above the hold.

## How to test

CI runs the tests. No test was run locally. Typecheck, Biome, the contract drift check and the skills build check pass on the edited packages.

**After the merge, on staging:** one `media_watch` on a public YouTube video, for the business Juniper Street Bakery. Expect an answer and a charge of about $0.01.

**After the release, on production:** repeat the call that failed, on a public YouTube video.

Not proven yet: a live call to the new model. All vendor facts come from the OpenRouter and Google pages, read 2026-12-24.

## Screenshots

None. The only screen change is one line of price list text for watching a video.

## Follow-ups

- Nothing in the repo notices when a supplier drops or ends a model id. Proposed: a daily check that every fixed OpenRouter model id is still listed and has no end date.

## Spec questions

- Should long videos still ask first, although they now cost less than the ask line? This pull request follows the $0.50 line.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800715042&installation_model_id=444514&pr_number=880&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F880&variant=prove_it_works&signature=9e6f003a1fc18c348d15592cdf56e199a3fef5113c25ea52d8e833cf7e35683c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/880?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
