<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LANDING-FILM-VIDEO",
  "title": "Swap the landing film to the new YouTube video",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/landing-film-video",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/landing-film-video",
  "claimId": "0a019e29-bd14-4797-aaeb-4ecb87b2e862",
  "startedAt": "2026-12-18T17:01:05.9485641+05:00",
  "updatedAt": "2026-12-18T17:02:36.6565925+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "809",
    "url": "https://github.com/marzigo/marzigo/pull/809",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/landing-film-video",
    "title": "Landing: play the new Meet Zeke film",
    "updatedAt": "2026-12-18T12:01:40Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LANDING-FILM-VIDEO: Swap the landing film to the new YouTube video

## Summary
<!-- engineering-memory:summary:start -->
The home page film now plays the new Meet Zeke video.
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
- Biome check on Film.astro and landing.e2e.ts: clean. New video is 46 s per its YouTube page.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T17:01:05.9485641+05:00 — Task claimed.
- 2026-12-18T17:01:06.5464339+05:00 — Unplanned: not tied to a project goal
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- The home page film now plays the new Meet Zeke video: https://youtu.be/3oWkfwt0eAc (46 seconds, same length as before).
- `Film.astro` swaps the video id. The poster, title and player stay the same.
- `tests/landing/landing.e2e.ts` expects the new watch and embed links.
- Release note in `changes/fix-landing-film-video.md`.

## How to test
1. Open the home page and scroll to the film.
2. Press play. The new video starts in place.
3. Ctrl+click the poster. YouTube opens the new video in a new tab.

## Follow-ups
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800187300&installation_model_id=444514&pr_number=809&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F809&variant=show_it_working&signature=fefac43c6916c9789f0d42b5815c5407027ad40934143ab8cbc27ef220cbd575"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/809?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
