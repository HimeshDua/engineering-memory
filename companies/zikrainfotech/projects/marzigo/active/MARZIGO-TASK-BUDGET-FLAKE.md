<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-TASK-BUDGET-FLAKE",
  "title": "Make the expired task budget test deterministic",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/task-budget-expiry-flake",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/task-budget-flake",
  "claimId": "0bc274f7-33ac-4e3c-acfb-246cc4445639",
  "startedAt": "2026-12-04T02:03:27.7801623+05:00",
  "updatedAt": "2026-12-03T21:16:49Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 600, 606, 608 and THECMO-187-RUN-POLICY do not touch task-budget.test.ts or the budget draw code",
  "changeRequest": {
    "provider": "github",
    "id": "609",
    "url": "https://github.com/marzigo/marzigo/pull/609",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/task-budget-expiry-flake",
    "title": "Make the expired task budget test deterministic",
    "updatedAt": "2026-12-03T21:16:49Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-TASK-BUDGET-FLAKE: Make the expired task budget test deterministic

## Summary
<!-- engineering-memory:summary:start -->
A core test that failed CI at random now passes every time; no product behavior changed.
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
- 2026-12-04T02:03:27.7801623+05:00 — Task claimed.
- 2026-12-04T02:13:25.1352781+05:00 — Root cause: the test set task_budget.expires_at to Date.now() - 1 after callTool had read its clock, so the reserve guard (expires_at > now) could still see the budget open.,Fix: set expires_at a minute in the past in packages/core/test/approvals/task-budget.test.ts.,Checks: the test file passes (33 of 33); with a 5 ms delay probe the old value fails with status ok and the new value passes; Biome clean.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

One core test, "a budget that expired after the read", failed CI at random (run 47199753282 on PR 602: `expected 'ok' to be 'needs_approval'`).

- `callTool` reads its clock when the call starts. The reserve batch checks `expires_at > now` against that reading.
- The test's hook set `expires_at = Date.now() - 1` later, just before the batch. When 2 ms or more passed between the two, the budget still looked open and the call ran.
- The test now sets `expires_at` a minute in the past. Product code is unchanged.

## How to test

```bash
cd packages/core && pnpm exec vitest run test/approvals/task-budget.test.ts
```

Checked locally: the file passes (33 of 33). With a 5 ms delay added before the update, the old value fails with the CI symptom (`Received: "ok"`) and the new value passes. Biome is clean.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798924609&installation_model_id=444514&pr_number=609&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F609&variant=run_proof_on_this_pr&signature=37803f52f8d429db63764a39d6a545a4e625902e2d506b591e888caf6d94479a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-light.svg"><img alt="Run Proof on this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark-3x.png" width="168" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/609?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
