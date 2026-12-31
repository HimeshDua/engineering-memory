<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-326",
  "title": "Remove the old Zernio v1 secret and webhook",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-326-zernio-v1-cleanup",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-326",
  "claimId": "427f1e1f-44f5-4414-8781-987099268702",
  "startedAt": "2026-12-22T20:45:19.0088339+05:00",
  "updatedAt": "2026-12-31T23:31:48.8014471+05:00",
  "completedAt": "2026-12-22T16:05:27Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only the owner cleanup left after THECMO-291: v1 secret, v1 webhook, the example env line and the runbook. Earlier zernio branches are finished work; no open PR touches these files.",
  "changeRequest": {
    "provider": "github",
    "id": "837",
    "url": "https://github.com/marzigo/marzigo/pull/837",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "chore/thecmo-326-zernio-v1-cleanup",
    "title": "THECMO-326: Remove the old Zernio v1 secret from the example env and runbook",
    "updatedAt": "2026-12-22T16:05:30Z",
    "mergedAt": "2026-12-22T16:05:27Z",
    "closedAt": "2026-12-22T16:05:27Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-326: Remove the old Zernio v1 secret and webhook

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: the old Zernio v1 webhook secret is gone from the example settings and the runbook, so nobody sets it up again.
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
- 2026-12-22T20:45:19.0088339+05:00 — Task claimed.
- 2026-12-22T20:45:26.3003529+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-22T20:48:45.1500024+05:00 — Runbook v1 section corrected on the task branch, commit 5de2b5941, not pushed,Checked: v0.2.103 and v0.2.104 source has no read of the v1 secret or route; production D1 shows events still arriving after the v2-only release (136 up to 2026-12-22 15:34 UTC),Checked: both production Workers still list ZERNIO_WEBHOOK_SECRET; marzigo-app-production also lists the V2 secret,Not checked: unmapped log lines. They are only in Workers Logs; wrangler can only tail live. Owner checks in the dashboard,Waiting on owner: delete the vault secret, then the v1 webhook, and the .dev.vars.example line (agent edits blocked)
- 2026-12-22T20:55:39.7424841+05:00 — Independent Opus review of PR 837: no blocker; 1 medium and 3 low runbook findings fixed in 141c4772b,Checks run locally: docs-entries check passes; full pnpm check not run (docs and example env only),Merge of PR 837 does not finish the ticket: owner still deletes the Infisical secret, then the Zernio v1 webhook, and checks logs for unmapped
- 2026-12-22T16:05:27Z — Change request merged.
- 2026-12-31T23:31:48.8014471+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing changes for users. This is the repo part of removing the old Zernio v1 webhook.

- `.dev.vars.example` no longer lists `ZERNIO_WEBHOOK_SECRET`. No code has read it since v0.2.103. `ZERNIO_WEBHOOK_SECRET_V2` stays.
- `docs/runbooks/zernio-webhooks.md` described the removal order from before the v1 route was removed. It now gives the current order: check the logs, delete the secret, then delete the v1 webhook.
- A progress entry for THECMO-326.

## How to test

- `pnpm docs:check` passes (run locally).
- `.dev.vars.example` still has the `ZERNIO_WEBHOOK_SECRET_V2=` line.

The full `pnpm check` was not run locally: no code changed.

## Screenshots

Not needed: no screen changed.

## Follow-ups

Production steps a person does. Merging this pull request does not do them:

- [ ] `cmo-app` production logs since 2026-12-21 show no `zernio_webhook` line with `"version":2` and `"outcome":"unmapped"`
- [ ] `ZERNIO_WEBHOOK_SECRET` deleted in Infisical production, and both syncs show done
- [ ] v1 webhook deleted in Zernio, v2 webhook still there

## Spec questions

`plan/architecture/env-and-accounts.md` and some backlog cards still name `ZERNIO_WEBHOOK_SECRET`. Left as they are, because `plan/` is not edited during a card.

No release note: nothing visible changed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800546749&installation_model_id=444514&pr_number=837&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F837&variant=show_it_working&signature=aaa1cf41508ef6196a9e70f2c4532c9d9e06ec334c77613d70754040c3b2adf1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/837?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
