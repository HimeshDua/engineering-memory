<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-KLAVIYO",
  "title": "Klaviyo connected but every read fails",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-228-klaviyo",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-thecmo-228-klaviyo",
  "claimId": "faafdaba-cf8c-478d-ac2e-b1ffc727a1c1",
  "startedAt": "2026-12-10T22:33:02.5373650+05:00",
  "updatedAt": "2026-12-10T22:36:06Z",
  "completedAt": "2026-12-10T22:36:06Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228 audit 2026-12-10; separate problem and branch",
  "changeRequest": {
    "provider": "github",
    "id": "700",
    "url": "https://github.com/marzigo/marzigo/pull/700",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-228-klaviyo",
    "title": "THECMO-228: Show the app's own reason when apps.run refuses a call",
    "updatedAt": "2026-12-10T22:45:08Z",
    "mergedAt": "2026-12-10T22:36:06Z",
    "closedAt": "2026-12-10T22:36:06Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-KLAVIYO: Klaviyo connected but every read fails

## Summary
<!-- engineering-memory:summary:start -->
When an app like Klaviyo refuses a call, the AI now sees the app's own reason, with any secrets removed, so it can fix the call or ask the owner to reconnect instead of retrying blindly.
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
- 2026-12-10T22:33:02.5373650+05:00 — Task claimed.
- 2026-12-10T22:36:06Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- A refused `apps.run` call now keeps the app's own reason in `untrusted_vendor_reply` (400 characters at most, supplier name removed).
- A refusal that names a missing scope now says to reconnect and accept every permission.
- An unknown field gets the exact flat or bracket name from the schema.
- Decision D1065 and a progress line.

## Why
In production 47 Klaviyo calls failed with "could not use that request", and the AI could not see why. It could not fix or explain the call.

## How to test
- `packages/adapters`: `pnpm exec vitest run test/composio-apps.test.ts` (25 passed)
- `packages/core`: `pnpm exec vitest run test/apps.test.ts` (17 passed)
- Typecheck: `tsc --noEmit` in `packages/core`, `packages/adapters`, `apps/app` (clean)
- `pnpm contracts`: no drift (272 tools, 42 generated files)

## Merge notes
Merged `origin/main`. Conflicts only in `docs/decisions.md` and `docs/progress.md` (took main's, re-added this branch's lines). D1065 is free on every `origin/*` branch. `pnpm contracts:write` had nothing to change.

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/700?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
