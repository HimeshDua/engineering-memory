<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-D1-WRITES",
  "title": "Fewer D1 writes from Plunk, Composio and cron backstops",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/d1-write-load",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-d1-writes",
  "claimId": "075efbe4-9a16-4809-b1d1-79ffb3a7e686",
  "startedAt": "2026-12-14T16:58:56.6576120+05:00",
  "updatedAt": "2026-12-14T12:51:08Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "728",
    "url": "https://github.com/marzigo/marzigo/pull/728",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/d1-write-load",
    "title": "Infra savings: fewer D1 writes from Plunk, catalog syncs and backstops (D1120, D1121)",
    "updatedAt": "2026-12-14T12:51:08Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-D1-WRITES: Fewer D1 writes from Plunk, Composio and cron backstops

## Summary
<!-- engineering-memory:summary:start -->
Marzigo writes about three quarters fewer D1 rows: Plunk reconcile and the catalog syncs write only what changed, and the email backstops run every 5 minutes while due campaigns still send every minute.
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
- D1120: Plunk walks each project every 30 minutes and saves its cursor when it moves and every 10 pages; Composio and Zernio syncs upsert only changed rows and remove by seen ids; staging Composio runs weekly.
- D1121: email recovery backstops, pending suppressions, form confirmations and secret rotation every 5 minutes; core 0095 adds plunk_automation.trigger_type; a runbook step clears trigger types after the 0095 release and after a cmo-app rollback.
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
- Write-count tests: Plunk 5 rows a minute to 2 per 30 minutes, Composio 16 to 0 when unchanged; Opus high review: no P1 or P2; cursor test fails on the old code.
- After rebase on 78c489afe: jobs 24, email 266, db 68 tests passed; jobs tsc 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:58:56.6576120+05:00 — Task claimed.
- 2026-12-14T16:58:57.1562539+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:45:22.8254727+05:00 — Local branch infra/d1-write-load ready for a draft PR; merges first of the three D1 branches (core 0095); run the trigger_type reset once after its release.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Merge order
First of the three D1 branches: core migration 0095 here, then `infra/d1-sweeps` (0096), then `infra/d1-page-queries` (0097). Each later branch rebases and regenerates its journal entry and snapshot (hard rule 11).

## Why
Production core wrote about 522k rows a day, mostly Plunk reconcile and catalog syncs rewriting unchanged rows, plus backstops that ran every minute (infra audit CF-01, CF-06, CF-10, D1-07).

## What changed
- Plunk reconcile walks each project every 30 minutes and saves its cursor when it moves, and every 10 pages on long lists.
- Composio and Zernio catalog syncs upsert only new or changed rows and remove by comparing the ids they saw. Staging copies Composio weekly.
- Email recovery backstops, pending suppressions, form confirmations and webhook secret rotation run every 5 minutes. Due scheduled campaigns still send every minute. Consent checks are unchanged.
- Core 0095 adds a nullable `plunk_automation.trigger_type`, so the schedule cron reads only schedule automations.
- D1120, D1121.

## How to test
- Write-count tests: a 3-page Plunk walk writes 2 rows per 30 minutes instead of 5 a minute; an unchanged Composio catalog writes 0 rows instead of 16.
- apps/app email, apps/jobs cron and catalog, and packages/db tests pass.

## After release
Run once after the release that carries 0095 (and after any cmo-app rollback past it):
`UPDATE plunk_automation SET trigger_type = NULL` (Releases step 3 in `docs/runbooks/production.md`).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844668&installation_model_id=444514&pr_number=728&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F728&variant=prove_it_works&signature=5e618b0d1b5b96626eaeb8df1116259f485a07c5f55a95a54da3e5d71945b3a4"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/728?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
