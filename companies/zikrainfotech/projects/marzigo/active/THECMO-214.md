<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-214",
  "title": "Fix the Wallet card on Get started credits",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-214-wallet-card",
  "worktree": "/home/hems/projects/marzigo",
  "claimId": "1f42cec0-4aa4-471b-b1a2-22b9d94f4628",
  "startedAt": "2026-12-09T19:21:30.4810641+05:00",
  "updatedAt": "2026-12-09T19:45:30.0831032+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "PR 664 (THECMO-211) edits other lines of credits.tsx and illustrations.tsx; 665 and 666 touch no wallet card code. This fixes the wallet total line and the blank post price only.",
  "changeRequest": {
    "provider": "github",
    "id": "668",
    "url": "https://github.com/marzigo/marzigo/pull/668",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-214-wallet-card",
    "title": "THECMO-214: Explain the wallet total and show the free post price",
    "updatedAt": "2026-12-09T14:29:46Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- Codex gpt-6.2-sol medium review found real issues: breakdown precision differed from the total, raw CSS values; both fixed. Rejected: connection note on the post row and aria-hidden pane (pre-existing design).
- CI check job "Typecheck, lint, test and build" passed on 80cba2172 (14m29s).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T19:21:30.4810641+05:00 — Task claimed.
- 2026-12-09T19:22:19.1323421+05:00 — Task rebound: Desktop session works in the main checkout; the planned worktree was never created.
- 2026-12-09T19:25:01.3327820+05:00 — Committed 4c5f1ea3d on fix/thecmo-214-wallet-card; not pushed, no PR.
- 2026-12-09T19:26:48.5666478+05:00 — Pushed and opened draft PR 668.
- 2026-12-09T19:29:55.4826034+05:00 — Pushed review fixes to PR 668.
- 2026-12-09T19:45:30.0831032+05:00 — Merged PR 668 into main with a merge commit at the owner request.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- The Get started wallet card shows how its total adds up under the big number: "$5.00 now + $50.00". The $5 is the sign-up starter credit; before, $55 for a $50 pack looked like a pricing error. The line shows only when the wallet already holds money.
- The "Spring post" row now shows **Free** before Instagram is connected. The step read tool prices only from `ready` tools, and `social.post` is `needs_connection` until a social account is connected. A price does not depend on a connection, so the lookup now skips only `off` and `coming_soon` tools.

Zernio pricing (docs.zernio.com/pricing) confirms posts have no per-post fee; Zernio bills per connected account, which Marzigo charges as `account.connected`. The rate card already has `social.post` at $0.

## How to test
1. Sign in as a new business with the $5 starter credit and no social account connected.
2. Open Get started, Credits step.
3. Pick each pack: the wallet card reads "$5.00 now + $<pack>" under the total, and Spring post shows Free.

Checks run: `vitest src/pages/getting-started.test.tsx` (27 passed; the new assertions fail with the fix removed), web `tsc --noEmit`, Biome on the 4 changed files.

## Screenshots
To add: Credits step after the fix.

## Follow-ups
- No e2e test added; the unit test covers the same text. Add one to `tests/` if review wants it.
- PR 664 (THECMO-211) edits other lines in `credits.tsx` and `illustrations.tsx`; the second to merge may need a small rebase.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799418389&installation_model_id=444514&pr_number=668&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F668&variant=proof_this_pr&signature=e59e2bfb0f3fab6bac187419af2d04bb4a3f38d7c7f6de4b22a3d9a09c0a6789"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/668?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
