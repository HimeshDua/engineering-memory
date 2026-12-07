<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-201-THUMBS",
  "title": "Video thumbnails on Library cards",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/library-video-thumbs",
  "worktree": "/home/hems/projects/marzigo/.worktrees/library-video-thumbs",
  "claimId": "85984722-52ba-43d9-9982-58d76d5fa269",
  "startedAt": "2026-12-07T21:21:49.2419314+05:00",
  "updatedAt": "2026-12-07T17:05:59Z",
  "completedAt": "2026-12-07T17:05:59Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Card thumbnails from a video frame in cmo-jobs; 642 is the Base UI migration and OVERLAY is the player button, no shared files",
  "changeRequest": {
    "provider": "github",
    "id": "643",
    "url": "https://github.com/marzigo/marzigo/pull/643",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/library-video-thumbs",
    "title": "THECMO-201: Video frame thumbnails on Library cards",
    "updatedAt": "2026-12-07T17:06:03Z",
    "mergedAt": "2026-12-07T17:05:59Z",
    "closedAt": "2026-12-07T17:05:59Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-201-THUMBS: Video thumbnails on Library cards

## Summary
<!-- engineering-memory:summary:start -->
Library video cards show a small frame thumbnail (about 9 KB WebP) in place of an icon, without loading the video.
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
- 2026-12-07T21:21:49.2419314+05:00 — Task claimed.
- 2026-12-07T21:30:15.5452376+05:00 — Video frame thumbnail in cmo-jobs (Media binding to Images WebP 320x320), grant skips videos with no frame, play mark on the card (D979),Checks: core, jobs, public, app, web, workflows typecheck; core library tests 49 pass; public thumbs tests 5 pass,Local run: real Media binding made 9 KB WebP frames for both local MP4s (3.1 MB each); patch applied to the onboarding-audit worktree and pnpm dev started there
- 2026-12-07T21:43:17.8375041+05:00 — Sol gpt-6.2-sol high review (vercel-react and cloudflare skills): 2 P1, 4 P2, 2 P3,Fixed: Media outage and R2 read error now retry (FrameError unreadable vs unavailable), MEDIA bound only in staging and production, Video label on cards, D979 billing note,Checks: core and web tsc, jobs typecheck, core library 51 pass, public thumbs 5 pass,Follow-ups: backfill for old videos, poll while a frame is pending, card e2e with a seeded frame
- 2026-12-07T21:46:35.7238515+05:00 — Draft PR 643 opened; dedupe: hasThumbnail merged into makesSizes, isFrameVideo replaces FRAME_VIDEO_TYPES checks; checks core 119 and public 5 pass, 5 packages typecheck
- 2026-12-07T17:05:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude's wording:

## What changed
- Library video cards (MP4 and MOV up to 100 MB) show one frame of the video as a 320 by 320 WebP, with a small play mark and "Video" in the card line. The card never loads the video.
- cmo-jobs makes the frame once per version: the Media binding takes a JPEG frame at 1 s (0 s for a shorter clip) and the Images binding makes it WebP. A local 3.1 MB video gave a 9 KB thumbnail.
- Only a video Media cannot read is skipped and keeps its icon. A Media outage, account limit or R2 error undoes the claim so the queue retries.
- Videos with no frame are left out of the thumbnail grant, so their cards ask for no image. A video is only ever shown through its made frame, under the grant's business.
- `MEDIA` is bound in staging and production only. It has no local mode, so `wrangler dev`, Previews and tests keep the icon and send no video to Cloudflare.
- Upload, save and media job paths queue sizes for these videos too (`makesSizes`).
- D979 logs the choice.

## How to test
- `pnpm test --filter @cmo/core` (library tests: frame made once, short clip falls back to 0 s, unreadable video skipped, Media outage and R2 read error retried, Media error reading).
- `pnpm test --filter @cmo/public` (thumbs: video served only as its frame, video without a frame left out, no cross-business frame).
- On staging after merge: upload an MP4 in the Library. The card shows a frame after the job runs.

## Review
- Sol (gpt-6.2-sol, high) review with the vercel-react-best-practices and cloudflare skills. Fixed: Media outage skipped videos forever, R2 read error left a blocking claim, local dev could send videos to Cloudflare, card type for screen readers, billing note.

## Follow-ups
- Backfill: videos uploaded before this change keep their icon until a one-time job queues them.
- The card can show the icon until the next list refresh when the frame finishes after the upload's own refresh. A short poll while a video is pending would fix it.
- e2e for the card with a seeded frame (Preview has no jobs consumer and no Media binding).

## Spec questions
- Media binding calls are free during the beta and billed per operation after. One or two calls per video version. OK to keep on in production?

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/643?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
