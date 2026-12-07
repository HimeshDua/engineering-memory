<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-201-CONTROLS",
  "title": "Video controls cut off in the Library drawer on phones",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/library-video-controls",
  "worktree": "/home/hems/projects/marzigo/.worktrees/library-video-controls",
  "claimId": "44a50f34-403e-41f1-8024-297f87beac6f",
  "startedAt": "2026-12-07T20:44:57.8247117+05:00",
  "updatedAt": "2026-12-07T16:06:42Z",
  "completedAt": "2026-12-07T16:06:42Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to completed THECMO-201: controls sit below the preview frame edge",
  "changeRequest": {
    "provider": "github",
    "id": "640",
    "url": "https://github.com/marzigo/marzigo/pull/640",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/library-video-controls",
    "title": "THECMO-201: Keep video controls inside the Library preview frame",
    "updatedAt": "2026-12-07T16:13:24Z",
    "mergedAt": "2026-12-07T16:06:42Z",
    "closedAt": "2026-12-07T16:06:42Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-201-CONTROLS: Video controls cut off in the Library drawer on phones

## Summary
<!-- engineering-memory:summary:start -->
On phones the Library drawer video play button is on screen and plays on the first tap.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The 4:3 preview frame was shorter than the file view name bar plus a full-width video, so the controls sat under the frame edge and taps hit the drawer foot strip.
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
- core typecheck; share-fileview and share tests 39; public share tests 21; Biome; Edge touch emulation at 390 px plays on first tap.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T20:44:57.8247117+05:00 — Task claimed.
- 2026-12-07T21:06:36.7025283+05:00 — Check job green on 0a1145bf0; merging per owner.
- 2026-12-07T16:06:42Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- **The play button works in the Library drawer on phones.** The drawer's preview frame is 4:3, so at 390 px it is 258 px tall. The file view inside it (name bar, padding and a full-width video) was taller, so the player's control bar sat under the frame's bottom edge. A tap on the visible "play button" hit the drawer's "Only for you" strip below the frame.
- The file view now caps a video at the view height under the name bar and padding, so the whole player, controls included, always fits (D977). On a full page the video is unchanged unless it is taller than the screen.

Follow-up to #631, which fixed Safari's controls and full screen.

## How to test
1. In Chrome device mode or on a phone, open Library and pick a video.
2. Tap the play button in the drawer. It plays on the first tap.
3. Open preview and a share link: the video still fills the width.

## Checks run
- `packages/core`: typecheck; `share-fileview` and `share` tests (39 passed)
- `apps/public`: `test/share.test.ts` (21 passed)
- Biome on the changed files
- Edge 158 with touch emulation at 390 px: in the real Library drawer (local dev) the tap landed on the drawer's foot strip and did nothing. With this change, a rebuilt 4:3 frame and a sliding panel both play on the first tap.

Not run: full `pnpm check` and e2e locally. No independent review: a one-line CSS change.

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/640?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
