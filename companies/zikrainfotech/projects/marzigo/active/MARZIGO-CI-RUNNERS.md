<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-CI-RUNNERS",
  "title": "Move Marzigo CI from Blacksmith to AWS runners",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ci/aws-runners",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/ci-aws-runners",
  "claimId": "fa64ca00-aff0-41a5-ac68-e01a2f12aa21",
  "startedAt": "2026-12-02T15:31:08.0052942+05:00",
  "updatedAt": "2026-12-17T22:37:17.1702946+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 535 and 537 are video skills and website edits; this task only touches CI workflows and a new AWS runner stack",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-CI-RUNNERS: Move Marzigo CI from Blacksmith to AWS runners

## Summary
<!-- engineering-memory:summary:start -->
Marzigo CI can move from Blacksmith to cheaper one-job AWS EC2 runners by setting one repo variable; off until the stack is deployed.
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
- 2026-12-02T15:31:08.0052942+05:00 — Task claimed.
- 2026-12-02T15:40:35.7261010+05:00 — Built infra/ci-runners CDK stack (3 runner classes in one table, no NAT/ingress, GitHub-only webhook, email alerts) and CI_RUNNERS switch in ci, preview-cleanup, e2e-nightly; release.yml stays on Blacksmith; D853.
- 2026-12-02T15:40:37.8618553+05:00 — Checks: tsc, 9 vitest tests, env-agnostic cdk synth, biome, YAML parse. Codex review: one real issue (preview cleanup on spot), fixed; preview and PR e2e kept on spot by choice.
- 2026-12-02T15:40:39.9351568+05:00 — Open: Sami picks the AWS account and alert email; owner approval for the new CDK libraries; not pushed, no PR.
- 2026-12-02T16:16:32.5915496+05:00 — On hold 2026-12-02: owner said the migration is not happening now. Branch ci/aws-runners kept locally, unpushed.
- 2026-12-17T22:37:17.1702946+05:00 — Still on hold. Checked 2026-12-17: branch ci/aws-runners and its worktree no longer exist in the local repo or on origin, so the built stack is not recoverable from git here.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
