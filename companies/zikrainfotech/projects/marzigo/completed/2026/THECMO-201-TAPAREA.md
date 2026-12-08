<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-201-TAPAREA",
  "title": "Video play button tap area on phones",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/video-tap-area",
  "worktree": "/home/hems/projects/marzigo/.worktrees/video-tap-area",
  "claimId": "d4c993af-e4a9-4d86-baac-0a9365a44bce",
  "startedAt": "2026-12-08T15:10:54.7566953+05:00",
  "updatedAt": "2026-12-08T10:28:24Z",
  "completedAt": "2026-12-08T10:28:24Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 641: widen the play button tap area on phones; no open PR touches player.ts",
  "changeRequest": {
    "provider": "github",
    "id": "647",
    "url": "https://github.com/marzigo/marzigo/pull/647",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/video-tap-area",
    "title": "THECMO-201: Let a phone tap almost anywhere on a video play it",
    "updatedAt": "2026-12-08T10:28:27Z",
    "mergedAt": "2026-12-08T10:28:24Z",
    "closedAt": "2026-12-08T10:28:24Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-201-TAPAREA: Video play button tap area on phones

## Summary
<!-- engineering-memory:summary:start -->
On phones a tap almost anywhere on a Library video now plays or pauses it, in place of a random hit or miss.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T15:10:54.7566953+05:00 — Task claimed.
- 2026-12-08T15:13:16.4933749+05:00 — Cause: PR 641 review fix left 3rem top and bottom strips free; on a 190 px phone video taps there only toggled native controls,Fix: tap area back to full picture above the bar, clip-path cuts only top-left 7x3rem and top-right 3.5x3rem for Safari buttons (D989),Measured in headless Chromium at 360 px: 84 percent of taps reach the button, was 67; core 39 and public 21 share tests pass, core tsc clean
- 2026-12-08T10:28:24Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude's wording:

## What changed
- On phones, a tap on a Library video was random: sometimes it played, sometimes it only showed the browser controls.
- Cause: the PR 641 review fix left a 3rem strip free at the top and the bottom. The phone drawer video is about 190 px tall, so the strips were about half the picture.
- Fix: the play button covers the whole picture above the control bar again. `clip-path` cuts only two small top corners (7rem by 3rem on the left, 3.5rem by 3rem on the right), where Safari draws full screen, picture in picture and mute.
- D989 logs the choice.

## How to test
- Measured in headless Chromium at 360 px wide with the real button markup: 84 percent of taps above the control bar reach the button, up from 67 percent. The misses are the two corners only.
- `pnpm test --filter @cmo/core` and `--filter @cmo/public` share tests pass (39 and 21).
- On a phone: open a Library video, tap the top middle and both sides. Each tap plays or pauses.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/647?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
