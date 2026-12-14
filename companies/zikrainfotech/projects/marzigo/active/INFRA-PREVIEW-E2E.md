<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-PREVIEW-E2E",
  "title": "Core e2e set on PRs and lighter Preview steps",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/preview-e2e-trim",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-preview-e2e",
  "claimId": "521c9e45-8b2c-4382-ae94-ffee9d952fce",
  "startedAt": "2026-12-14T16:57:52.0591583+05:00",
  "updatedAt": "2026-12-14T12:47:45Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "723",
    "url": "https://github.com/marzigo/marzigo/pull/723",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/preview-e2e-trim",
    "title": "Infra savings: pull request e2e runs a core set plus the touched areas (D1114, D1115)",
    "updatedAt": "2026-12-14T12:47:45Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-PREVIEW-E2E: Core e2e set on PRs and lighter Preview steps

## Summary
<!-- engineering-memory:summary:start -->
Pull request e2e runs a core set plus the areas a change touches, so a typical PR runs about 27 e2e files instead of 58 and no PR runs the full suite by default.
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
- D1114/D1115: core e2e set in scripts/e2e-select.ts with the full-e2e label check inside selectE2e; Playwright browser cache; Preview catalog index build; CI no longer runs the Preview wallet repair.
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
- Replay of 160 past PRs: full-suite PRs 56 to 0, mean e2e files 57.8 to 26.9; e2e-select unit test; tsc -p packages/testing exit 0; Sonnet review no findings.
- Rebased on main 78c489afe; own diff identical.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:57:52.0591583+05:00 — Task claimed.
- 2026-12-14T16:57:52.6358121+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:40:47.8715685+05:00 — Local branch infra/preview-e2e-trim ready for a draft PR; follow-ups GH-06 nightly dispatch (needs a token) and e2e sharding.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why
Pull request e2e ran about 58 files on average, and 56 of 160 recent pull requests ran the full suite (infra audit PRP-03 and related).

## What changed
- `scripts/e2e-select.ts` runs a small core set plus the areas a change touches. The `full-e2e` label check moved into `selectE2e`, with a unit test in `packages/testing/test/e2e-select.test.ts`.
- Playwright browsers are cached.
- The Preview builds its own catalog search index.
- CI no longer runs the Preview wallet repair; `scripts/reconcile-preview-wallets.sql` is removed and the wallet split runbook says so.
- D1114, D1115.

## How to test
- A replay of the last 160 pull requests through the new selector: full-suite runs went from 56 to 0, and mean e2e files from 57.8 to 26.9.
- `tsc --noEmit -p packages/testing` passes; the selector unit test passes.

## Follow-ups
- GH-06: dispatch the nightly from cmo-jobs (needs a new GitHub token).
- Shard the remaining e2e files.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844465&installation_model_id=444514&pr_number=723&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F723&variant=show_it_working&signature=9c2cb05d3160c128acb1e803a06e45650991aea0418b2549c4459ab5e44d1194"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/723?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
