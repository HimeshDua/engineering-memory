<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-UNSUPPORTED-OPTIONS",
  "title": "Stop AI retrying options a connection cannot use",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-228-unsupported-options",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-thecmo-228-unsupported-options",
  "claimId": "2d3258ba-fde4-4cf3-8131-ca2cc75371d9",
  "startedAt": "2026-12-10T22:32:17.4059104+05:00",
  "updatedAt": "2026-12-10T22:53:28Z",
  "completedAt": "2026-12-10T22:53:28Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228 audit 2026-12-10; separate problem and branch",
  "changeRequest": {
    "provider": "github",
    "id": "699",
    "url": "https://github.com/marzigo/marzigo/pull/699",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-228-unsupported-options",
    "title": "THECMO-228: Tell AI apps which Google options the older connection refuses",
    "updatedAt": "2026-12-10T22:58:39Z",
    "mergedAt": "2026-12-10T22:53:28Z",
    "closedAt": "2026-12-10T22:53:28Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-UNSUPPORTED-OPTIONS: Stop AI retrying options a connection cannot use

## Summary
<!-- engineering-memory:summary:start -->
The AI now knows which Google connection each business has and which exact options it refuses, so it stops wasting calls on Search Console and Analytics options that fail.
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
- 2026-12-10T22:32:17.4059104+05:00 — Task claimed.
- 2026-12-10T22:53:28Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- A business on the older Google connection now learns, before the call, which options that connection refuses. `marzigo_start` `google_defaults.analytics` and `.search_console` carry `connection` (`older` or `google_sign_in`). On the older one they also carry `not_available` and an `options_note`.
- The tool descriptions for those options point to that note.
- The refused list lives once in `OLDER_CONNECTION_UNAVAILABLE`. A test ties it to `accountOnlyArgs`, so the two cannot drift.
- Decision D1064 and a progress line. Contracts regenerated.

## Why
In production AI apps kept sending Google options the older connection refuses, got the same refusal again, and retried. The note tells them once, up front, to leave those options out.

## How to test
- `packages/core`: `pnpm exec vitest run test/google-data-state.test.ts` (13 passed)
- `packages/catalog`: `pnpm exec vitest run test/google-older-connection.test.ts test/contracts.test.ts` (1695 passed)
- `apps/app`: `pnpm exec vitest run test/google/account-route.test.ts` (20 passed)
- Typecheck: `tsc --noEmit` in `packages/core`, `packages/catalog`, `apps/app` (clean)
- `pnpm contracts`: no drift (272 tools, 42 generated files)

## Merge notes
Merged `origin/main`. Conflicts only in `docs/decisions.md` and `docs/progress.md` (took main's, re-added this branch's lines). D1064 is free on every `origin/*` branch. `pnpm contracts:write` had nothing to change.

## Follow-ups
- No repeat-refusal counter. It needs per-business state in `callTool()`, which this card does not touch. The note already says to leave the options out of every call.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/699?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
