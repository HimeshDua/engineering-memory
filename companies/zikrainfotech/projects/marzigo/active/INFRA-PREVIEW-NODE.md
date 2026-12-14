<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-PREVIEW-NODE",
  "title": "Preview cleanup job fails at Node setup",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/preview-cleanup-node",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-preview-node",
  "claimId": "8bacf5fb-c073-478e-a5e7-10e201d8482f",
  "startedAt": "2026-12-14T22:32:54.6657194+05:00",
  "updatedAt": "2026-12-14T22:35:23.4392294+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fix to merged INFRA-CI-CLOSE (PR 722): its cleanup job fails at setup-node; no open PR touches preview-cleanup.yml",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# INFRA-PREVIEW-NODE: Preview cleanup job fails at Node setup

## Summary
<!-- engineering-memory:summary:start -->
Closing a pull request deletes its Previews again; the cleanup job had failed at Node setup on every close since PR 722.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
All 17 Delete Previews runs since PR 722 merged failed at actions/setup-node with "Unable to locate executable file: pnpm".
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
setup-node v5 defaults package-manager-cache to true when package.json has packageManager; PR 722 removed the pnpm install from this job, and its check used a fake npx locally, so the workflow never ran end to end.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. package-manager-cache: false on the cleanup job setup-node step.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- workflow-hardening --check passes; YAML parses.,Ran the job script locally against pr-999999: lockfile wrangler 4.151.2, both Workers report no Preview, exit 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T22:32:54.6657194+05:00 — Task claimed.
- 2026-12-14T22:32:55.4405008+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T22:35:23.4392294+05:00 — Committed b1e6bfe80 on fix/preview-cleanup-node; not pushed. Found 106 closed PRs (337 to 732) with live Previews left by the old close race; waiting for Himesh to approve push and Preview cleanup.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
