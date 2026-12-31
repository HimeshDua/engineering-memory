<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "NIGHTLY-E2E-STAGING-WALLET",
  "title": "Nightly e2e: add-business wallet line on staging",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/nightly-add-business-staging",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/nightly-e2e-fix",
  "claimId": "a485cae6-687e-4889-a767-9894d78b6b9a",
  "startedAt": "2026-12-18T22:30:07.2378181+05:00",
  "updatedAt": "2026-12-31T23:31:10.9145069+05:00",
  "completedAt": "2026-12-18T17:38:45Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier nightly branches are merged (0 ahead of main) and none touch add-business; PR 537 is unrelated website work",
  "changeRequest": {
    "provider": "github",
    "id": "816",
    "url": "https://github.com/marzigo/marzigo/pull/816",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/nightly-add-business-staging",
    "title": "Nightly e2e: add-business expects the sign-up credit on staging",
    "updatedAt": "2026-12-18T17:38:47Z",
    "mergedAt": "2026-12-18T17:38:45Z",
    "closedAt": "2026-12-18T17:38:45Z"
  }
}
engineering-memory:metadata:end -->

# NIGHTLY-E2E-STAGING-WALLET: Nightly e2e: add-business wallet line on staging

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: the nightly staging test now accepts the sign-up credit, which had made it fail every night since 14 December.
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
- 2026-12-18T22:30:07.2378181+05:00 — Task claimed.
- 2026-12-18T22:30:07.9324290+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T22:31:16.3517241+05:00 — Root cause: add-business e2e asserted $0.00 wallet, true on Previews only; staging grants the sign-up credit and all e2e+ addresses share one identity, so the card shows $5.00 granted or on its way,Fix: staging accepts either wallet line; billing balance follows the card; commit a35d7f63e on fix/nightly-add-business-staging,Checks: biome on the test, tsc -p tests (no tests/ errors), docs check; not run against staging (mailbox token is a GitHub secret)
- 2026-12-18T17:38:45Z — Change request merged.
- 2026-12-31T23:31:10.9145069+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The nightly e2e run on staging failed every night since 2026-12-14 on one test: `tests/account/add-business.e2e.ts`, "the switcher creates a separate business".

- The test expected the success card to say "Owner, $0.00 wallet". That is true on Previews only.
- Staging gives every new business the sign-up credit (D531, D674). All `e2e+` test addresses count as one person there, so the person's daily cap often holds the grant.
- On staging the card shows "Owner, $5.00 wallet" or "Owner, $5.00 credit on its way".

The test now:

- accepts either $5.00 line on staging, and still expects $0.00 on Previews;
- checks the billing balance against the card: $5.00 when the credit is in the wallet, else $0.00.

Pull request e2e runs on Previews, so this never showed before merge.

## How to test

- Previews: the pull request e2e for `tests/account` stays green.
- Staging: after merge, run "Nightly e2e on staging" by hand from the Actions tab. The add-business test passes.

## Checks run

- Biome on the test file
- `tsc -p tests`: no errors in `tests/`
- `node scripts/docs-entries.ts check`

## Follow-ups

- Staging has no `OPENAI_CONVERSIONS_API_KEY`, which production has. No test needs it now. Add it to staging only to test conversions there.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/816?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
