<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-CONSENT-TEMPLATE-DELETE-PR-20260904",
  "title": "Open consent template deletion pull request",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-template-deletion-references",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix-consent-template-deletion-references",
  "claimId": "5ed81016-f3b8-458e-86d6-6cb8ff7ea263",
  "startedAt": "2026-09-04T17:29:44.1342382+05:00",
  "updatedAt": "2026-12-31T23:30:20.0157047+05:00",
  "completedAt": "2026-09-04T17:30:53.7260311+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Delivery-only follow-up to the completed implementation, cleanup, and commit records. It owns pushing the existing commit and opening the user-requested PR against dev.",
  "changeRequest": {
    "provider": "github",
    "id": "59",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/59",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/consent-template-deletion-references",
    "title": "Fix referenced consent template deletion flow",
    "updatedAt": "2026-09-07T17:52:05Z",
    "mergedAt": "2026-09-07T17:52:04Z",
    "closedAt": "2026-09-07T17:52:04Z"
  }
}
engineering-memory:metadata:end -->

# SUMMIT-CONSENT-TEMPLATE-DELETE-PR-20260904: Open consent template deletion pull request

## Summary
<!-- engineering-memory:summary:start -->
When a consent template cannot be deleted, staff now see which intake packets use it, with a link to each, instead of a raw error; packets keep the name of an archived template.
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
- 2026-09-04T17:29:44.1342382+05:00 — Task claimed.
- 2026-09-04T17:29:48.7114916+05:00 — Task rebound: Bind the PR delivery record to the existing committed feature branch and worktree.
- 2026-09-04T17:30:49.5498430+05:00 — PR 59 is open against dev. Local and remote branch tips match and the worktree is clean.
- 2026-09-04T17:30:53.7260311+05:00 — Task closed as completed: The requested branch was pushed and PR 59 was opened and verified against dev.
- 2026-12-29T22:27:03.5685174+05:00 — Change request state refreshed: open to merged.
- 2026-12-31T23:30:20.0157047+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary
- explain when consent template deletion is blocked and list each referencing intake packet with its status and edit link
- preserve archived consent template names for existing packet references while keeping archived templates unavailable for new additions
- share blocker detection between the advisory query and authoritative delete mutation, preserving the existing `FK_REFERENCED` protection
- replace raw Convex deletion errors with friendly retry guidance

## Verification
- scoped TypeScript diagnostics passed for all 7 changed production files
- Biome passed all 10 changed files
- 99 targeted tests passed across the 3 edited test files
- `git diff --check` passed

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/59"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1791117013&installation_model_id=432349&pr_number=59&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F59&signature=4cd4a8ad934e27527ffa2e1170eb13da6395bc5d1303087235f7e1baa9a09bd0"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
