<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CONNECT-RETURNS",
  "title": "Composio, Slack and Google data returns show the real state",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/connect-returns",
  "worktree": "/home/hems/projects/marzigo/.worktrees/connect-returns",
  "claimId": "71337647-932d-4995-8c5e-d22c0a6a8e25",
  "startedAt": "2026-12-10T04:35:46.5785819+05:00",
  "updatedAt": "2026-12-10T00:44:48Z",
  "completedAt": "2026-12-10T00:44:48Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fixes from the PR 676 UX review, separate files from other work",
  "changeRequest": {
    "provider": "github",
    "id": "679",
    "url": "https://github.com/marzigo/marzigo/pull/679",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/connect-returns",
    "title": "Connections: returns show the real state (Composio, Slack, Google data, retired Google apps)",
    "updatedAt": "2026-12-10T00:44:51Z",
    "mergedAt": "2026-12-10T00:44:48Z",
    "closedAt": "2026-12-10T00:44:48Z"
  }
}
engineering-memory:metadata:end -->

# CONNECT-RETURNS: Composio, Slack and Google data returns show the real state

## Summary
<!-- engineering-memory:summary:start -->
Composio, Slack and Google data returns say connected only when the account really is; Check connection replaces a dead reload; retired Google Docs, Sheets and Slides drop a Reconnect that always failed.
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
- tsc web, app, core and tests pass; biome clean; vitest web 12, app 85, core 50 passed,Codex Sol medium review: 4 findings, all fixed,PR 679 check job passed; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T04:35:46.5785819+05:00 — Task claimed.
- 2026-12-10T04:50:29.8130280+05:00 — Task resumed.
- 2026-12-10T00:44:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users
- **Composio apps and Slack:** a return no longer says "connected" while Composio is still starting the account. The screen says it is still finishing and asks again, up to six times 2.5 seconds apart. If the account never turns active, it says to connect again from Connections (D1013).
- **Google Analytics and Search Console:** after the return's checks run out, a "Check connection" button runs them again. Before, the page said to reload, but a reload could never resume the check (D1014).
- **Old Google Docs, Sheets and Slides accounts** (retired in D847): no Reconnect that always fails. They say the product is no longer offered, and Disconnect stays (D1015).

## How it works
- `POST /api/composio/sync` answers `pending: true` when an account is not active yet. `finishComposio` in `lib/mailbox.ts` retries, then answers a problem, never a success.
- `connections/service.ts` sets no `connectPath` and a clear issue for retired Google product rows.

## Review fixes
- A return that names an account is connected only on a positive match in this business; otherwise it says to connect again (D1033).
- Retries stop when you leave the page, with no late toast or redirect (D1034).
- Check connection keeps its account after a failed try.
- Drive-based Docs, Sheets and Slides cards drop Reconnect too (D1035).

## Checks run
- `tsc` for `apps/web`, `apps/app`, `packages/core` and `tests`: pass
- Biome on the changed files: pass
- Vitest: web `mailbox.test.ts` 12, app `google/composio.test.ts` and `test/mailbox` 85, core `connections` and `workspace` 50, all pass
- Codex Sol review: 4 findings, all fixed
- e2e not run locally.

Follow-up from the #676 UX review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/679?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
