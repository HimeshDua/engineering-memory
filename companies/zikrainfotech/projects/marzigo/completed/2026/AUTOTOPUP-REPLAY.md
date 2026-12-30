<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AUTOTOPUP-REPLAY",
  "title": "Start an auto top-up only when the wallet is still low now",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/autotopup-check-balance-now",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/autotopup-balance-now",
  "claimId": "cadb3363-733b-407a-81b9-e21f6438742b",
  "startedAt": "2026-12-30T21:36:13.1546588+05:00",
  "updatedAt": "2026-12-30T17:03:22Z",
  "completedAt": "2026-12-30T17:03:22Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are finished records on other topics; LAUNCH-MONEY fixed the monthly count (D1095), this one checks the balance at the time of the try",
  "changeRequest": {
    "provider": "github",
    "id": "934",
    "url": "https://github.com/marzigo/marzigo/pull/934",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/autotopup-check-balance-now",
    "title": "Auto top-up: check the balance now before charging the saved card",
    "updatedAt": "2026-12-30T17:03:26Z",
    "mergedAt": "2026-12-30T17:03:22Z",
    "closedAt": "2026-12-30T17:03:22Z"
  }
}
engineering-memory:metadata:end -->

# AUTOTOPUP-REPLAY: Start an auto top-up only when the wallet is still low now

## Summary
<!-- engineering-memory:summary:start -->
An old low balance message can no longer charge a customer's saved card when their credits were already topped up.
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
- 2026-12-30T21:36:13.1546588+05:00 — Task claimed.
- 2026-12-30T21:36:14.1637547+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T21:39:20.8887698+05:00 — Root cause: an auto top-up trusted the balance written in the balance.low message, so a dead-letter message sent again by hand after the 1 hour cooldown could charge twice. Fix: the INSERT also checks the balance now (D1463). Independent Codex review found no issue. CI is running.
- 2026-12-30T22:03:11.6272736+05:00 — PR 934: typecheck, lint, build, all unit tests, Preview, MCP Inspector and e2e (13 passed, 19 skipped) green on b94cb9151. Himesh asked to merge once green.
- 2026-12-30T17:03:22Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

An old low balance message can no longer charge a saved card when the wallet already has enough credits.

- Before: an auto top-up trusted the balance written in the `balance.low` message.
- Now: it also checks the wallet's balance at that moment, inside the same INSERT that decides the try (D1463). Money held for running calls counts, as it does in the message.
- A 402 (a call that costs more than the wallet holds) works as before.

## Why

Normal queue retries end long before the 1 hour cooldown, so they were already safe. The gap was a message sent again by hand from the dead-letter folder, as the production runbook describes. After an hour it could start a second top-up, $20 by default. Found by the review of #932. No customer case is known.

## How to test

- `packages/core/test/billing/autotopup.test.ts`: a late message after the top-up landed, ten copies at once above and below the line, held money, a balance exactly on the line, the wallet's own line, and a 402 above the line.
- `apps/jobs/test/notify.test.ts`: a day-old `balance.low` message through the queue consumer starts no try.

No screens changed. No release note: nothing visible changed.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/934?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
