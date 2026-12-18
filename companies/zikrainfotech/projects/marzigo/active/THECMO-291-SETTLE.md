<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-SETTLE",
  "title": "THECMO-291 (C): remove the Zernio v1 settle fallback",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "claude/zernio-v2-settle-cleanup-478833",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-settle-cleanup-478833",
  "claimId": "ee4d4121-3e0e-4403-8fdb-5d4baea7e9bd",
  "startedAt": "2026-12-18T15:20:38.0423215+05:00",
  "updatedAt": "2026-12-18T17:34:10.7594068+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier THECMO-215 tasks moved features to v2; this removes only the v1 settle fallback, a separate unit (wave 3 PR C)",
  "changeRequest": {
    "provider": "github",
    "id": "803",
    "url": "https://github.com/marzigo/marzigo/pull/803",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/zernio-v2-settle-cleanup",
    "title": "THECMO-291 (C): remove the Zernio v1 settle fallback",
    "updatedAt": "2026-12-18T12:28:03Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-291-SETTLE: THECMO-291 (C): remove the Zernio v1 settle fallback

## Summary
<!-- engineering-memory:summary:start -->
Post settling no longer calls Zernio v1; old unknown rows without an external id stay unknown. Merge on or after 2026-12-23 after a production count of 0.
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
- 2026-12-18T15:20:38.0423215+05:00 — Task claimed.
- 2026-12-18T15:20:38.6886841+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T15:20:47.4219732+05:00 — Task rebound: Session worktree exists; planned path was never created
- 2026-12-18T15:34:37.3785105+05:00 — Change-request branch mismatch accepted: Local branch renamed to feat/zernio-v2-settle-cleanup before the first push
- 2026-12-18T17:34:10.7594068+05:00 — #803 stacked on #805 and #804, both merged; main merged in at 9601e8dae,Marked ready; check job, Preview, MCP Inspector and e2e all pass on 9601e8dae,Merge on or after 2026-12-23 only, after Himesh runs the production count query in the PR body and gets 0
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #805 (which is stacked on #804). Merge #804, then #805, then this one, on or after 2026-12-23.

**Merge on or after 2026-12-23 only**, after the production query below answers 0.

## What changed
Post settling makes no Zernio v1 call. Removed: the v1 list fallback in `settle.ts`, `packages/adapters/zernio/posts-v1-settle.ts` and its export, the v1-only limits (`pagesPerOrg`, `pageSize`, `marginMs`), the v2 row mark (`V2_ROW_MARK`, only there to skip the fallback), the `GET /v1/posts` test fake and its fixtures, and the tests only they used. All v2 paths and shared limits stay.

A row with no `externalId` that is still `unknown` is not looked for. Past the 7 day limit it stays `unknown` with the plain "could not confirm" last error: never marked failed, never sent again. A new test pins this, and it passed before the delete.

D1285 in `docs/decisions.md`, one line in `docs/progress.md`.

## Merge on or after 2026-12-23 only
v2 posts went live with v0.2.99 on 2026-12-16. A row a v1 create left is only looked for during 7 days, so by 2026-12-23 none is left to find.

### Before merge
Run on production, read only. The merge is safe only when it answers 0:

```sql
SELECT COUNT(*) AS young_unknown_without_external_id
FROM scheduled_job
WHERE status = 'unknown'
  AND executor = 'zernio'
  AND tool = 'social.post'
  AND vendor_ref IS NULL
  AND json_extract(args_json, '$.zernio_api') IS NULL
  AND created_at > (CAST(strftime('%s', 'now') AS INTEGER) - 7 * 24 * 3600) * 1000;
```
Rows made by a v2 create carry `zernio_api = "v2"` in `args_json` and have the key as `externalId`, so they are excluded. A non-zero answer means a v1-left row can still be settled today: wait and rerun.

## How to test
- `pnpm test --filter @cmo/core` (file `settle-unknown-posts.test.ts`), `@cmo/adapters` (`zernio-own-posts.test.ts`), `apps/app` `test/tools/social.test.ts`.
- `rg -n "/v1/|listOwnPostsV1|V1_OWN_POSTS" packages/core/src/social packages/adapters/zernio` finds no settle code.

## Follow-ups
- PR A's v1 guard test is not on `main` yet. When it lands, remove its allowlist entries marked `removedBy: "C"` here.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800182004&installation_model_id=444514&pr_number=803&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F803&variant=show_it_working&signature=f9c7dcb9860aabc2e2d30064218b394e3fb44df3645c8e86e07309033f4ee08b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/803?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
