<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-201",
  "title": "Fix video not showing for mobile",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/library-video-mobile",
  "worktree": "/home/hems/projects/marzigo/.worktrees/library-video-mobile",
  "claimId": "c7ee909c-7549-4732-8cdb-321f25592d23",
  "startedAt": "2026-12-07T17:03:58.8968052+05:00",
  "updatedAt": "2026-12-07T17:13:12.1583301+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 630 is the skill map login; this is Library video playback in the preview frame",
  "changeRequest": {
    "provider": "github",
    "id": "631",
    "url": "https://github.com/marzigo/marzigo/pull/631",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/library-video-mobile",
    "title": "THECMO-201: Fix video not playing on mobile in the Library",
    "updatedAt": "2026-12-07T12:08:46Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-201: Fix video not showing for mobile

## Summary
<!-- engineering-memory:summary:start -->
Library and share-link videos play on phones (Safari) and the full screen button works.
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
- Sol (gpt-6.1-sol, medium) read-only review: no findings; marked PR 631 ready.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T17:03:58.8968052+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- **Video and audio play on phones.** Safari (iPhone and Mac) draws its player controls with script. The file view's sandbox had no `allow-scripts`, so tapping Play did nothing. Video and audio file views now add `allow-scripts` to the sandbox, on both the CSP and the frame. The CSP keeps `default-src 'none'` with no `script-src`, so no page script can run, and there is still no `allow-same-origin`. Every other file view keeps the scriptless sandbox (D974).
- **Full screen works.** The Library drawer's preview frame and the share viewer's frame now allow full screen. The player's full screen button was grey before.
- No custom player or controls: the browser's own controls.

Chrome draws its controls without page script, which is why desktop Chrome played fine.

## How to test
1. On an iPhone (Safari), open Library, pick a video, tap Play in the drawer. It plays.
2. Tap the full screen button. It goes full screen (desktop Chrome too).
3. Make a share link for the video and open it on the phone. It plays.

## Checks run
- `packages/core`: typecheck, `test/share.test.ts`, `test/share-fileview.test.ts`
- `apps/public`: `test/share.test.ts`; `apps/app`: `test/share/share.test.ts`; `apps/web`: typecheck
- Biome on the changed files

Not run: full `pnpm check`, e2e, and a test on a real iPhone. The cause comes from how Safari runs its media controls; it still needs a check on a real phone on the Preview.

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799237325&installation_model_id=444514&pr_number=631&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F631&variant=test_this_pr&signature=9ffe34a7ccc88e77097c72b74c86bce65cc9fbc1a59bfe933d377ae14f568b67"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-light.svg"><img alt="Test this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark-3x.png" width="114" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/631?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
