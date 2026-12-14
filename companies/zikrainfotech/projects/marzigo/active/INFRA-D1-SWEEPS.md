<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-D1-SWEEPS",
  "title": "Indexed D1 sweeps for holds, forms, dreams and notifications",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/d1-sweeps",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-d1-sweeps",
  "claimId": "c2d016c1-cb1e-4dd6-b443-f162269a7e45",
  "startedAt": "2026-12-14T16:59:12.6226659+05:00",
  "updatedAt": "2026-12-14T12:51:44Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "729",
    "url": "https://github.com/marzigo/marzigo/pull/729",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/d1-sweeps",
    "title": "Infra savings: timed sweeps read only due rows (D1122, D1123)",
    "updatedAt": "2026-12-14T12:51:44Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-D1-SWEEPS: Indexed D1 sweeps for holds, forms, dreams and notifications

## Summary
<!-- engineering-memory:summary:start -->
Timed D1 sweeps now read rows in proportion to the work due, so each run reads a handful of rows instead of whole tables.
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
- D1122: organization.dream_bucket (filled lazily, indexed) so the memory review reads a sixtieth of businesses a minute; an unpaid due business gets a skipped run row and no Workflow; pay check now runs before the size check (accepted).
- D1123: unknown-call sweep starts from unknown_call (CROSS JOIN); follow-up sweeps use their index; partial index notification_accepted_idx; core migration 0096.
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
- Same-rows tests compare each new query with the old one; rows read: unknown-call 309 to 8, follow-up 214 to 5, dream 124 to 8, alerts 308 to 8; Opus high review: no P1, plan test now reads the exported DREAM_BUCKET_SQL.
- After rebase on 78c489afe: core 55, jobs 31, db 64 tests passed, jobs tsc 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:59:12.6226659+05:00 — Task claimed.
- 2026-12-14T16:59:13.2439977+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:43:52.8349798+05:00 — Local branch infra/d1-sweeps ready for a draft PR; merge after infra/d1-write-load (core 0095), then regenerate 0096's journal entry and snapshot.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Merge order
After `infra/d1-write-load` (core 0095). Then rebase and regenerate core 0096's journal entry and snapshot (hard rule 11).

## Why
The timed sweeps read whole tables every minute to find a few due rows (infra audit D1-01, D1-04, D1-08, CF-04, CF-06, CFR-10).

## What changed
- The unknown-call sweep starts from `unknown_call` (CROSS JOIN), so it reads unsent rows only.
- Form follow-up sweeps use their index; new `form_follow_up_retry_idx`.
- New `organization.dream_bucket`, filled by the cron the first time it reads a business, so the memory review reads about a sixtieth of businesses each minute.
- A due business whose wallet cannot pay gets the day's skipped run with the same reason, and no Workflow starts.
- New partial index `notification_accepted_idx`.
- Core migration 0096. D1122, D1123.

## How to test
- `packages/core/test/sweep-plans.test.ts` compares each new query with the old one on the same rows, and checks the query plan.
- Rows read: unknown-call 309 to 8, follow-up 214 to 5, memory review 124 to 8, alerts 308 to 8.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844703&installation_model_id=444514&pr_number=729&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F729&variant=show_it_working&signature=8feb4ba57f50951f41a5720132fc6f4bcf0c616b6e183d5d6c139490373fe418"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/729?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
