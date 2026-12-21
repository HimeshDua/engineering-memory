<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-300-ACTIVITY",
  "title": "THECMO-300 (B): Activity step outcomes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/activity-outcomes",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/activity-outcomes",
  "claimId": "2a292f6b-12a1-4387-847e-283dd0d2cb5a",
  "startedAt": "2026-12-21T18:22:33.0493216+05:00",
  "updatedAt": "2026-12-21T14:04:44Z",
  "completedAt": "2026-12-21T14:04:44Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "web-only Activity outcome grouping; no other open Activity task",
  "changeRequest": {
    "provider": "github",
    "id": "822",
    "url": "https://github.com/marzigo/marzigo/pull/822",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/activity-outcomes",
    "title": "THECMO-300 (B): Activity shows whose problem a step was",
    "updatedAt": "2026-12-21T14:04:46Z",
    "mergedAt": "2026-12-21T14:04:44Z",
    "closedAt": "2026-12-21T14:04:44Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-300-ACTIVITY: THECMO-300 (B): Activity step outcomes

## Summary
<!-- engineering-memory:summary:start -->
Activity now says whose problem a step was: Needs you, fixed by the AI (hidden behind one line), the AI request, service problem, or failed.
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
- 2026-12-21T18:22:33.0493216+05:00 — Task claimed.
- 2026-12-21T18:22:33.8497450+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T19:04:57.5172227+05:00 — PR 822 merged 14:04 UTC (b238294a8) after check, Preview, MCP Inspector and e2e passed; review fixed an action code hidden as fixed by the AI (804d6a379)
- 2026-12-21T14:04:44Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-300 (part B: failure types in Activity). Decision D1319.

## Why
Activity marks every step that did not work as failed. In production over the last 30 days, 78 percent of those were the AI's own request or the owner's setup (missing connection, credits), not failures. Owners could not see what needed them.

## What changed
- One pure function, `stepOutcome` (`apps/web/src/lib/activity-outcome.ts`), gives each step that did not work one outcome from fields the rows already carry (`errorCode`, `whoseError`, the rest of its run):
  - **Needs you:** an action code (`ACTION_CODES`, moved here). Shows its Reconnect or Add credits link.
  - **Fixed by the AI:** the AI's request, and a later call of the same tool in the run worked. Hidden behind one line, "N steps fixed by the AI", that opens on click (`aria-expanded`).
  - **The AI's request was not accepted:** no later fix. Stays visible.
  - **Service problem:** the vendor broke.
  - **Did not work:** Marzigo's own errors and anything unplaced.
- Only real failures and service problems count toward a run's Failed and "N steps did not work". A run whose only errors the AI fixed reads as done.
- An action code always wins over a later fix: rows carry no arguments, so a later call of the same tool cannot prove the owner's step was fixed.

## Scope
Web only. No server, schema or stored status change. The "Did not work" filter and the overview count are unchanged. `activity-words.ts` is untouched (PR A adds one line there).

## How to test
1. Open Activity for a business with a run where a social post failed for a missing account: it reads "Needs you" with Reconnect.
2. A run where `zernio_run` failed with a bad input and then worked: the failed step sits behind "1 step fixed by the AI".

## Verification
- `npx vitest run` in apps/web: 854 tests passed (builder); after the review fix, the 3 Activity test files pass 101 of 101.
- `npx tsc --noEmit -p apps/web` and `npx tsc -p tests`: clean. Biome: 0 errors on changed files.
- Independent review (Opus high): one bug (an action code hidden as fixed by the AI) fixed in 804d6a379.
- New e2e `tests/activity/outcomes.e2e.ts` (375 px, both themes, axe): not run locally; CI runs it on the Preview.

## Follow-ups
- Staff console grouping.
- The step sheet opened without its fold can fall back to "The AI's request was not accepted" for a fixed step (review nit).
- Design approval step skipped at the owner's request (build and merge today).

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/822?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
