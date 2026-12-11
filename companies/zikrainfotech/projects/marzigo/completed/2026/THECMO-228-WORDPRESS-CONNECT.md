<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-WORDPRESS-CONNECT",
  "title": "WordPress connect button does nothing",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-228-wordpress-connect",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-thecmo-228-wordpress-connect",
  "claimId": "2d230974-9ac1-42d4-87ff-5112b36cb2ce",
  "startedAt": "2026-12-10T22:33:47.1417440+05:00",
  "updatedAt": "2026-12-10T22:18:18Z",
  "completedAt": "2026-12-10T22:18:18Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228 audit 2026-12-10; separate problem and branch",
  "changeRequest": {
    "provider": "github",
    "id": "701",
    "url": "https://github.com/marzigo/marzigo/pull/701",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-228-wordpress-connect",
    "title": "THECMO-228: Pin the WordPress link in the blog not-connected refusal",
    "updatedAt": "2026-12-10T22:20:36Z",
    "mergedAt": "2026-12-10T22:18:18Z",
    "closedAt": "2026-12-10T22:18:18Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-WORDPRESS-CONNECT: WordPress connect button does nothing

## Summary
<!-- engineering-memory:summary:start -->
A test now pins the WordPress connect link in the blog tools' not-connected answer; the reported dead button was already fixed on main by D856 and PR 678.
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
- 2026-12-10T22:33:47.1417440+05:00 — Task claimed.
- 2026-12-10T22:18:18Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- A test only. `packages/core/test/store-blog.test.ts` now pins the WordPress link in the blog tools' "not connected" refusal.
- A progress line records that the underlying bug was already fixed on main by D856 (the WordPress tile opens its step under the tile). No code change and no new decision.

## Why
The THECMO-228 production report said a business could not find where to connect WordPress from the blog refusal. The fix was already on main, so this keeps it from regressing.

## How to test
- `packages/core`: `pnpm exec vitest run test/store-blog.test.ts` (27 passed)
- Typecheck: `tsc --noEmit -p test` in `packages/core` (clean)
- `pnpm contracts`: no drift

## Merge notes
Merged `origin/main`. The only conflict was `docs/progress.md` (took main's, re-added this branch's line).

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/701?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
