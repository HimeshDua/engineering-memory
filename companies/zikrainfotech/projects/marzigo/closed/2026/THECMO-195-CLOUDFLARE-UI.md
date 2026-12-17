<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-195-CLOUDFLARE-UI",
  "title": "Clarify connected connector and Cloudflare token screens",
  "status": "superseded",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/cloudflare-connected-preview",
  "worktree": "/home/hems/.codex/worktrees/cloudflare-connected-preview/marzigo",
  "claimId": "832eed99-f3d4-4872-bf50-a5de7f677ea6",
  "startedAt": "2026-12-09T16:15:06.6305082+05:00",
  "updatedAt": "2026-12-17T22:37:14.6401667+05:00",
  "completedAt": "2026-12-17T22:37:14.6401667+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Isolated local connector state and token layout change. The dedupe PR and remaining UI refresh branches stay untouched.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-195-CLOUDFLARE-UI: Clarify connected connector and Cloudflare token screens

## Summary
<!-- engineering-memory:summary:start -->
Connected app overviews show their linked accounts with Manage, and Cloudflare setup brings the token form up to the top.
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
- Cloudflare e2e 19 passed, core action tests 6 passed, web typecheck and targeted Biome passed. Browser verified the seeded screens at desktop and 375 px in light and dark, with Manage, Instagram multi-account actions and Google Analytics reconnect. Broader Connections runs stopped at two existing view and grid assertions.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T16:15:06.6305082+05:00 — Task claimed.
- 2026-12-09T16:27:28.8323463+05:00 — Local preview is running with fictional connected and disconnected businesses. Before and after screenshots are archived locally.
- 2026-12-09T16:38:17.9671716+05:00 — Removed repeated branding, app description and summary chips from the connected overview. Verified the compact seeded screen at desktop and 375 px, and archived its screenshot locally.
- 2026-12-17T22:37:14.6401667+05:00 — Task closed as superseded: Codex branch and worktree are gone, never pushed, no PR; connection pages were redesigned in PR 665 (THECMO-212).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
