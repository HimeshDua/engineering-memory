<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-195-X-ORBIT-TILE",
  "title": "Fill the X tile in the Getting started accounts orbit",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-195-x-orbit-tile",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-195-x-orbit-tile",
  "claimId": "aae6af53-50cf-4c84-9543-5fd011cdce20",
  "startedAt": "2026-12-09T21:51:02.9957581+05:00",
  "updatedAt": "2026-12-09T16:59:21Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "One color fallback in illustrations.tsx; no open task edits the accounts orbit",
  "changeRequest": {
    "provider": "github",
    "id": "672",
    "url": "https://github.com/marzigo/marzigo/pull/672",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-195-x-orbit-tile",
    "title": "THECMO-195: Fill the X tile in the Getting started accounts orbit",
    "updatedAt": "2026-12-09T16:59:21Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-195-X-ORBIT-TILE: Fill the X tile in the Getting started accounts orbit

## Summary
<!-- engineering-memory:summary:start -->
The X tile in the Getting started accounts orbit has its fill again, like the other app tiles.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
brandColor fell back to var(--fg) for black logos; the token is undefined on the page, so the tile background failed to parse.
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
- apps/web vitest 658/658, tsc tests and web, biome on changed files; e2e not run locally
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T21:51:02.9957581+05:00 — Task claimed.
- 2026-12-09T22:00:02.7013728+05:00 — Marked ready; merging with a merge commit once the check job passes, at the owner's request
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- The X tile in the Getting started accounts orbit now has its card fill, like the other five tiles.
- Cause: X's logo color is black, so `brandColor()` fell back to `var(--fg)`. That token is not defined on this page. The tile's `background` then failed to parse, and the browser drew no fill.
- Fix: the fallback uses the page's own `var(--gs-fg)` token.
- `tests/onboarding/onboarding.e2e.ts` now checks that all six orbit tiles have a background on the accounts step.

## How to test
1. Open Getting started and go to the "Your accounts" step.
2. Check the X tile in light and dark: it has the same fill and ring as Instagram, Facebook and the others.

## Checks run
- `vitest run` in `apps/web`: 658 of 658 pass.
- `tsc -p tests --noEmit` and `tsc --noEmit` in `apps/web`: pass.
- Biome on the changed files: clean.
- e2e not run locally.

## Follow-ups
- Screenshots after the Preview is up.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799427258&installation_model_id=444514&pr_number=672&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F672&variant=proof_this_pr&signature=358125853e5091ba20d0454c1be611d71eaeba88d6d2ca353dfd1b0fe5deb3fb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/672?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
