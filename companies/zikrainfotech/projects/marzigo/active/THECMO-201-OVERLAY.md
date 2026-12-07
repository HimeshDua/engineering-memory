<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-201-OVERLAY",
  "title": "Play and pause overlay button for Library videos",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/library-video-overlay",
  "worktree": "/home/hems/projects/marzigo/.worktrees/library-video-overlay",
  "claimId": "686c2826-fca7-4deb-ae15-8373f21afb1b",
  "startedAt": "2026-12-07T20:50:31.7753830+05:00",
  "updatedAt": "2026-12-07T15:55:15Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Builds on PR 640 (controls fit the frame); adds a play and pause overlay",
  "changeRequest": {
    "provider": "github",
    "id": "641",
    "url": "https://github.com/marzigo/marzigo/pull/641",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/library-video-overlay",
    "title": "THECMO-201: Play and pause button over Library videos",
    "updatedAt": "2026-12-07T15:55:15Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-201-OVERLAY: Play and pause overlay button for Library videos

## Summary
<!-- engineering-memory:summary:start -->
Library and share-link videos get a large play and pause button over the picture on desktop and phones.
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
- D978: the video file view runs one script, allowed by its SHA-256 hash in the CSP; every other view stays script-free.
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
- core typecheck; share and share-fileview tests 39; public share 21; Biome; Edge touch and desktop clicks play and pause; Sonnet review: one fix (undefined duration token).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T20:50:31.7753830+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- **A play and pause button over every Library and share-link video.** A round button sits in the middle of the picture. A tap (phone) or click (desktop) anywhere on the picture plays or pauses. While the video plays, the button shows Pause and fades out after 1.5 s; moving the pointer or focusing it brings it back.
- The browser's own control bar stays usable below it: seek, volume and full screen.
- Screen readers hear "Play video" or "Pause video". Keyboard focus shows a ring. Reduced motion turns the fade off.
- **One script, allowed by hash.** The video view's CSP adds `script-src 'sha256-…'` for exactly this script (`packages/core/src/share/player.ts`). Every other file view keeps no script. A test recomputes the hash, so the script cannot change without its CSP (D978, amends D146 for video only).

**Stack:** builds on #640 (video fits the preview frame). Merge #640 first; this PR then shows only its own commits.

## How to test
1. Open Library on a phone or in device mode and pick a video. Tap the picture: it plays and the button fades. Tap again: it pauses.
2. On desktop, click the picture: same result. The control bar still seeks and goes full screen.
3. Open a share link for the video: same button.

## Screenshots
Phone-size drawer frame and desktop drawer frame, before Play (Edge, dark theme): attached in the session; the button is a round play icon centered on the picture above the control bar.

## Checks run
- `packages/core`: typecheck; `share` and `share-fileview` tests (39 passed), including the hash check and "only video pages carry a script"
- `apps/public`: `test/share.test.ts` (21 passed)
- Biome on the changed files
- Edge 158, touch emulation at 390 px and desktop clicks, frame on a separate site as in production: first tap plays, the button hides, second tap pauses; no CSP errors

Not run: full `pnpm check` and e2e locally.

## Reviews
- Sonnet (medium), read-only: security holds (hash matches, script only on video views, no `allow-same-origin`). One real finding, fixed: the fade used `--duration-base`, which the content host does not define.

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799250914&installation_model_id=444514&pr_number=641&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F641&variant=prove_it_works&signature=1a6fa6435e36048ed8d77c7df2f759c821d620a33a3b9aee6ae29fa8914bf71e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/641?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
