<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LANDING-FILM-VIDEO",
  "title": "Swap the landing film to the new YouTube video",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/landing-film-video",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/landing-film-video",
  "claimId": "0a019e29-bd14-4797-aaeb-4ecb87b2e862",
  "startedAt": "2026-12-18T17:01:05.9485641+05:00",
  "updatedAt": "2026-12-18T13:02:02Z",
  "completedAt": "2026-12-18T13:02:02Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "809",
    "url": "https://github.com/marzigo/marzigo/pull/809",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/landing-film-video",
    "title": "Landing: play the new Meet Zeke film",
    "updatedAt": "2026-12-18T13:02:04Z",
    "mergedAt": "2026-12-18T13:02:02Z",
    "closedAt": "2026-12-18T13:02:02Z"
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
The owner asked to swap the landing film to a new YouTube video (3oWkfwt0eAc) in its own PR.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Kept the 46 second comment: the new video is also 46 s per its YouTube videoDetails.,Worked in a new worktree off origin/main so the session branch fix/thecmo-288-video-models stayed untouched.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/www/src/components/home/Film.astro: FILM_ID now 3oWkfwt0eAc; poster, title and player unchanged.,tests/landing/landing.e2e.ts: expects the new watch and nocookie embed links.,changes/fix-landing-film-video.md: release note, type improved.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome check on Film.astro and landing.e2e.ts: clean. New video is 46 s per its YouTube page.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T17:01:05.9485641+05:00 — Task claimed.
- 2026-12-18T17:01:06.5464339+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T18:02:38.4632395+05:00 — Draft PR 809 opened; check job passed in 58 s; marked ready on the owner yes.,Owner asked to merge as soon as possible; Typecheck and Preview passed on f2f40c9, e2e and MCP Inspector running; merge waits for all green.,watch-ci.py --job e2e returned pass on the skipped e2e job from the earlier draft run, before the ready run started it; real status read from the current run instead.
- 2026-12-18T13:02:02Z — Change request merged.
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
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/809?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
