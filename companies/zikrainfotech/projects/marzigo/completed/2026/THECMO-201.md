<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-201",
  "title": "Fix video not showing for mobile",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/library-video-mobile",
  "worktree": "/home/hems/projects/marzigo/.worktrees/library-video-mobile",
  "claimId": "c7ee909c-7549-4732-8cdb-321f25592d23",
  "startedAt": "2026-12-07T17:03:58.8968052+05:00",
  "updatedAt": "2026-12-07T12:43:13Z",
  "completedAt": "2026-12-07T12:43:13Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 630 is the skill map login; this is Library video playback in the preview frame",
  "changeRequest": {
    "provider": "github",
    "id": "631",
    "url": "https://github.com/marzigo/marzigo/pull/631",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/library-video-mobile",
    "title": "THECMO-201: Fix video not playing on mobile in the Library",
    "updatedAt": "2026-12-07T12:43:13Z",
    "mergedAt": "2026-12-07T12:43:13Z",
    "closedAt": "2026-12-07T12:43:13Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-201: Fix video not showing for mobile

## Summary
<!-- engineering-memory:summary:start -->
Library and share-link videos show their first frame and play on phones (Safari), the drawer shows a skeleton until the preview loads, and full screen works.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Safari runs its media controls as script; the file view sandbox had no allow-scripts, so taps on Play did nothing. Frames lacked allow=fullscreen.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D974: video and audio file views add allow-scripts to the sandbox; CSP keeps default-src none, no allow-same-origin.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Video file view src gets #t=0.001 so iPhone Safari shows the first frame before Play.,Drawer keeps a skeleton over the preview frame until the frame loads.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core share headers, serve, viewer; library/mime.ts; apps/web files.tsx drawer preview frame; share tests in core, public, app.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Sol (gpt-6.1-sol, medium) read-only review: no findings; marked PR 631 ready.
- Second push: typecheck web and core; core share and share-fileview tests (39), public share tests (21); Biome. Not re-reviewed by Sol: small UI and fragment change.
- Sol 6.2 review of commit 2 failed (provider safety filter); Claude CLI review failed (subscription). Sonnet medium reviewer agent on commits 2 and 3: no findings.,Dedupe: playsMedia now used by opensInline, contentHeaders and the app file route; app typecheck and 109 library and share tests pass; core 128 pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T17:03:58.8968052+05:00 — Task claimed.
- 2026-12-07T17:15:53.8064031+05:00 — Merging on green check job per owner; Preview, e2e and MCP Inspector not waited for.
- 2026-12-07T12:43:13Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- **Video and audio play on phones.** Safari (iPhone and Mac) draws its player controls with script. The file view's sandbox had no `allow-scripts`, so tapping Play did nothing. Video and audio file views now add `allow-scripts` to the sandbox, on both the CSP and the frame. The CSP keeps `default-src 'none'` with no `script-src`, so no page script can run, and there is still no `allow-same-origin`. Every other file view keeps the scriptless sandbox (D974).
- **The first frame shows before Play on iPhone.** Safari on iPhone ignores `preload="metadata"`, so the box stayed empty. The video address now ends in `#t=0.001`, which makes Safari load and show the first frame. The browser never sends the fragment, so the file route, the one-use link and Download are unchanged.
- **No blank box while the preview loads.** The Library drawer keeps its skeleton over the preview frame until the frame has loaded. A new preview link starts with the skeleton again.
- **Full screen works.** The drawer's preview frame and the share viewer's frame now allow full screen. The button was grey before.
- **One video or audio check.** `playsMedia` now answers "video or audio" for `opensInline`, the player CORS header in the share headers and the app's file route. Behaviour is unchanged.
- No custom player or controls: the browser's own controls.

Chrome draws its controls without page script, which is why desktop Chrome played fine.

## How to test
1. On an iPhone (Safari), open Library and pick a video. The drawer shows a skeleton, then the video's first frame.
2. Tap Play. It plays.
3. Tap the full screen button. It goes full screen (desktop Chrome too).
4. Make a share link for the video and open it on the phone. It shows the first frame and plays.

## Checks run
- `packages/core`: typecheck; share, share-fileview and library tests (128 passed)
- `apps/public`: `test/share.test.ts` (21 passed)
- `apps/app`: typecheck; library and share tests (109 passed)
- `apps/web`: typecheck
- Biome on the changed files

Not run: full `pnpm check` and e2e locally, and a test on a real iPhone. CI runs the full suite.

## Reviews
- Sol (gpt-6.1-sol, medium), read-only, on the sandbox commit: no findings.
- Sonnet (medium), read-only, on the first frame, skeleton and `playsMedia` commits: no findings.

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- engineering-memory:change-description:end -->
