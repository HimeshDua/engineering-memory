<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-214",
  "title": "Fix the Wallet card on Get started credits",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-214-wallet-card",
  "worktree": "/home/hems/projects/marzigo",
  "claimId": "1f42cec0-4aa4-471b-b1a2-22b9d94f4628",
  "startedAt": "2026-12-09T19:21:30.4810641+05:00",
  "updatedAt": "2026-12-09T19:25:22.1275896+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "PR 664 (THECMO-211) edits other lines of credits.tsx and illustrations.tsx; 665 and 666 touch no wallet card code. This fixes the wallet total line and the blank post price only.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-214: Fix the Wallet card on Get started credits

## Summary
<!-- engineering-memory:summary:start -->
The Get started wallet card now explains its total ($5.00 now + $50.00) and shows the free post price before Instagram is connected.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Wallet card showed $55 for a $50 pack with no reason (the $5 starter credit), and the Spring post price was blank.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
credits.tsx read tool prices only from ready tools; social.post is needs_connection until a social account is connected. Zernio confirms posts have no per-post fee (rate card $0).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Price lookup ignores connection state and skips only off and coming_soon tools.
2. WalletPreview takes a breakdown line under the total.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest getting-started.test.tsx 27 passed and fails with the fix removed; web tsc clean; biome clean on 4 files. No e2e or browser check run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T19:21:30.4810641+05:00 — Task claimed.
- 2026-12-09T19:22:19.1323421+05:00 — Task rebound: Desktop session works in the main checkout; the planned worktree was never created.
- 2026-12-09T19:25:01.3327820+05:00 — Committed 4c5f1ea3d on fix/thecmo-214-wallet-card; not pushed, no PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
