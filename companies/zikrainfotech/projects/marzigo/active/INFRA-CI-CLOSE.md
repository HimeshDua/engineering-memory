<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-CI-CLOSE",
  "title": "Cancel CI on PR close and delete Previews in one job",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/ci-close-cleanup",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-ci-close",
  "claimId": "3ca928a4-c13f-4a65-928b-d246f060699d",
  "startedAt": "2026-12-14T16:57:17.4121561+05:00",
  "updatedAt": "2026-12-14T12:47:31Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "722",
    "url": "https://github.com/marzigo/marzigo/pull/722",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/ci-close-cleanup",
    "title": "Infra savings: closing a pull request cancels its CI and deletes its Previews (D1110, D1111)",
    "updatedAt": "2026-12-14T12:47:31Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-CI-CLOSE: Cancel CI on PR close and delete Previews in one job

## Summary
<!-- engineering-memory:summary:start -->
Closing a pull request now cancels its CI run and one cheap ARM job deletes both Previews, so closed PRs stop burning CI minutes.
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
- D1110: preview-cleanup.yml joins the PR's CI concurrency group with cancel-in-progress, so ci.yml stays unchanged (adding closed to ci.yml would cancel main's staging deploy).
- D1111: one ARM job deletes both Previews with npx wrangler at the lockfile version and no pnpm install; set -o pipefail so a real wrangler error fails the job.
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
- Fake npx run: auth error exits 1, not found exits 0, ok exits 0; npx wrangler@4.151.2 runs in a workspace folder without node_modules; Sonnet reviewer found the pipefail gap, fixed.
- Rebased on main 78c489afe; own diff identical before and after.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:57:17.4121561+05:00 — Task claimed.
- 2026-12-14T16:57:18.2133431+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:40:29.9776852+05:00 — Local branch infra/ci-close-cleanup ready for a draft PR; not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why
Closed pull requests kept their CI runs going and their Previews alive. Over 12 days that was 2,524 billed CI minutes after close (infra audit PRP-01, GH-02, PRP-06, GH-08).

## What changed
- `preview-cleanup.yml` joins the pull request's CI concurrency group with `cancel-in-progress`, so closing a pull request cancels its CI run. `ci.yml` is unchanged: adding `closed` there would cancel main's staging deploy, because a merged pull request's closed event runs on `refs/heads/main`.
- One ARM job deletes both Previews with `npx wrangler@<lockfile version>` and no pnpm install. `set -o pipefail` makes a real Wrangler error fail the job.
- CLAUDE.md: mark a pull request ready only after its draft check is green (PRP-07).
- D1110, D1111.

## How to test
- Close a draft pull request that has Previews: its CI run is cancelled, and the cleanup job deletes `pr-N` for app and public.
- Checked locally with a fake `npx`: an auth error exits 1, "not found" exits 0, success exits 0.

## Notes
- Part of the infra savings set (11 branches). `infra/workflow-hardening` merges last.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844450&installation_model_id=444514&pr_number=722&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F722&variant=prove_it_works&signature=c5c6b1a2658033806e53db2a065bda04ea2697c5eda17055d6063668646b4c2d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/722?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
