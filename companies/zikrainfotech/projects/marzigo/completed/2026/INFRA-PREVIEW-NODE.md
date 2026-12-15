<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-PREVIEW-NODE",
  "title": "Preview cleanup job fails at Node setup",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/preview-cleanup-node",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-preview-node",
  "claimId": "8bacf5fb-c073-478e-a5e7-10e201d8482f",
  "startedAt": "2026-12-14T22:32:54.6657194+05:00",
  "updatedAt": "2026-12-15T15:38:50Z",
  "completedAt": "2026-12-15T15:38:50Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fix to merged INFRA-CI-CLOSE (PR 722): its cleanup job fails at setup-node; no open PR touches preview-cleanup.yml",
  "changeRequest": {
    "provider": "github",
    "id": "765",
    "url": "https://github.com/marzigo/marzigo/pull/765",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/preview-cleanup-node",
    "title": "Workflows: turn off setup-node's package manager cache in jobs without pnpm",
    "updatedAt": "2026-12-15T15:38:54Z",
    "mergedAt": "2026-12-15T15:38:50Z",
    "closedAt": "2026-12-15T15:38:50Z"
  }
}
engineering-memory:metadata:end -->

# INFRA-PREVIEW-NODE: Preview cleanup job fails at Node setup

## Summary
<!-- engineering-memory:summary:start -->
The Preview cleanup and release-notes jobs no longer fail at Node setup, so closed PRs delete their Previews and each release saves its GitHub release text.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
All 17 Delete Previews runs since PR 722 merged failed at actions/setup-node with "Unable to locate executable file: pnpm".
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
setup-node v5 turns on its pnpm cache because package.json names pnpm; PR 722 (cleanup) and PR 755 (release notes) run setup-node without installing pnpm.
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
- Both workflow files parse as YAML; workflow-hardening pinned 0 lines,PR 765 CI all green: check job, Preview, e2e, MCP Inspector
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T22:32:54.6657194+05:00 — Task claimed.
- 2026-12-14T22:32:55.4405008+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T22:35:23.4392294+05:00 — Committed b1e6bfe80 on fix/preview-cleanup-node; not pushed. Found 106 closed PRs (337 to 732) with live Previews left by the old close race; waiting for Himesh to approve push and Preview cleanup.
- 2026-12-15T20:28:04.1844034+05:00 — Task resumed.
- 2026-12-15T20:28:42.5773574+05:00 — v0.2.97 deployed fine but Save the release notes failed with the same pnpm lookup; added package-manager-cache false to release.yml release-notes job (commit 2816b435c, local, push waits for owner)
- 2026-12-15T15:38:50Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Two workflow jobs run `actions/setup-node` v5 without installing pnpm. When `package.json` names a package manager, setup-node v5 turns on its package manager cache, looks for pnpm, and fails the step.

- **Delete the pull request's Previews** (`preview-cleanup.yml`) failed on every closed PR.
- **Save the release notes** (`release.yml`) failed after v0.2.97 deployed, so that release has no GitHub release entry yet.

Both now set `package-manager-cache: false`. Neither job installs packages, so nothing else changes.

No release note: nothing visible changed.

## How to test
- Both workflow files parse as YAML; `scripts/workflow-hardening.ts` pinned 0 lines.
- After merge: closing any PR runs the Preview cleanup green, and the next release tag saves its notes.

## Follow-ups
- After merge, the v0.2.97 GitHub release is created by hand from `scripts/release-notes.ts`, since a rerun uses the tag's old workflow.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/765?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
