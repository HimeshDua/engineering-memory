<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-AUTO-REPORT",
  "title": "Automatic bug reports for site_status crashes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-228-auto-report",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-thecmo-228-auto-report",
  "claimId": "0c21aea1-f46e-4fc4-bcf0-f8e9fbd917df",
  "startedAt": "2026-12-10T22:28:33.3105719+05:00",
  "updatedAt": "2026-12-10T23:34:47Z",
  "completedAt": "2026-12-10T23:34:47Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228 audit 2026-12-10; separate problem and branch",
  "changeRequest": {
    "provider": "github",
    "id": "697",
    "url": "https://github.com/marzigo/marzigo/pull/697",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-228-auto-report",
    "title": "THECMO-228: File an automatic report for every thrown tool error",
    "updatedAt": "2026-12-10T23:40:47Z",
    "mergedAt": "2026-12-10T23:34:47Z",
    "closedAt": "2026-12-10T23:34:47Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-AUTO-REPORT: Automatic bug reports for site_status crashes

## Summary
<!-- engineering-memory:summary:start -->
Marzigo's own crashes now always file a support report labeled with the likely cause, and a GitHub outage or access problem in the website tools gives a plain message instead of an internal error.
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
- 2026-12-10T22:28:33.3105719+05:00 — Task claimed.
- 2026-12-10T23:34:47Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `callTool()` now files an automatic report for every error that reaches its handler catch. Before, `reportFault` skipped errors shaped like a vendor's or the customer's. A GitHub adapter error thrown out of the site tools left no report, and the caller read "failed inside Marzigo".
- The report context now says when the error looked like a vendor's or the customer's.
- The site tools tell a thrown GitHub adapter error (a dropped connection, a refused token) as a `SiteProblem` outage in place of letting it crash. Check-run replies of an odd shape read as "no build yet".
- Decision D1061 and a progress line.

## Why
In production the site tools threw a GitHub error and no one got a report. The owner saw a plain failure with nothing filed.

## How to test
- `packages/core`: `pnpm exec vitest run test/support.test.ts test/site/site.test.ts` (117 passed)
- `apps/app`: `pnpm exec vitest run test/github/site-tools.test.ts` (30 passed)
- Typecheck: `tsc --noEmit` in `packages/core` and `apps/app` (clean)
- `pnpm contracts`: no drift

## Merge notes
Merged `origin/main`. Conflicts only in `docs/decisions.md` and `docs/progress.md`; took main's files and re-added this branch's lines. D1061 is free on every `origin/*` branch.

## Follow-ups
- This PR and the site search PR (#696) both edit `packages/core/src/site/service.ts` and `site.test.ts`. The second one to merge needs a merge of main first.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/697?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
