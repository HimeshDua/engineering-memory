<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "NIGHTLY-DEPLOY-CLASH",
  "title": "Nightly e2e: staging deploys and the nightly run take turns",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/nightly-deploy-clash",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/nightly-deploy-clash",
  "claimId": "41d1dce4-5032-4794-a9ad-f0c626d53254",
  "startedAt": "2026-12-23T16:19:34.3298991+05:00",
  "updatedAt": "2026-12-23T11:46:41Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 847 (merged) fixed test code only; no open PR edits e2e-nightly.yml or the deploy-staging job. This task changes only the workflow concurrency and its docs.",
  "changeRequest": {
    "provider": "github",
    "id": "849",
    "url": "https://github.com/marzigo/marzigo/pull/849",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/nightly-deploy-clash",
    "title": "Nightly e2e and staging deploys take turns",
    "updatedAt": "2026-12-23T11:46:41Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# NIGHTLY-DEPLOY-CLASH: Nightly e2e: staging deploys and the nightly run take turns

## Summary
<!-- engineering-memory:summary:start -->
Staging deploys and the nightly browser run take turns, so a merge can no longer break the tests halfway.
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
- 2026-12-23T16:19:34.3298991+05:00 — Task claimed.
- 2026-12-23T16:19:35.2098373+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T16:21:43.2382375+05:00 — Committed locally, not pushed. Checks: both workflow files parse and share the group, docs check, independent review with two low findings fixed. Next: push, draft PR, then prove the wait on GitHub.
- 2026-12-23T16:48:45.6593561+05:00 — Pushed, draft PR 849 open. Decision id is D1374 because another branch took D1373. Live test started: nightly run 51324397685 from the branch, staging deploy of run 51311357706 rerun during it and shown as pending.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A merge to `main` during the nightly e2e run deployed staging in the middle of the tests. For about 30 seconds the new page named build files that some locations did not serve yet, and unrelated tests failed (run 51303142514, attempt 1).

- **Take turns:** the nightly test job and the staging deploy share the concurrency group `deploy-staging`, so one waits for the other.
- **Shorter limits:** the nightly job stops after 25 minutes (was 45) and its test step after 20, so a stuck run cannot hold a deploy for long and still keeps its report. The longest of the last 30 runs took about 16 minutes.
- **Runbook:** `docs/runbooks/e2e-staging.md` says what waits, how to skip the wait, and which commit to release after several merges.

The cost: a merge during the nightly run reaches staging up to about 15 minutes later. Merging, pull request checks and Previews do not wait.

No release note: nothing visible changed. Decision: D1374.

## How to test

1. Start "Nightly e2e on staging" from this branch.
2. While it runs, rerun the "Deploy to staging" job of the newest CI run on `main`.
3. The deploy shows as waiting, and starts when the nightly run ends.

Checked locally: the workflow files parse and name the same group, and `docs:check` passes. `pnpm check` was not run: no application code changed.

## Screenshots

Not needed: nothing visible changed.

## Follow-ups

- During the next release, check whether production also misses build files for a short time after a deploy.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800618400&installation_model_id=444514&pr_number=849&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F849&variant=show_it_working&signature=d37a24f4391c67937cbb0042edb58d42b13bc61b4fabcda702cda2e633e0052d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/849?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
