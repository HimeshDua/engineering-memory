<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "FIX-CONVEX-ERROR-DATA",
  "title": "Show ConvexError data messages in production toasts",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/convex-error-data-messages",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/convex-error-data-messages",
  "claimId": "b988081e-d756-4ead-a373-dd692aa97871",
  "startedAt": "2026-10-09T14:31:48.2140535+05:00",
  "updatedAt": "2026-10-09T09:35:24Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only src/lib/errors.ts; PR 62 edits clinical record dialogs, not the shared error helper",
  "changeRequest": {
    "provider": "github",
    "id": "131",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/131",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/convex-error-data-messages",
    "title": "fix(errors): show ConvexError data messages in production toasts",
    "updatedAt": "2026-10-09T09:35:24Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# FIX-CONVEX-ERROR-DATA: Show ConvexError data messages in production toasts

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Production intake packet delete showed only a generic toast; the real FK_REFERENCED reason was hidden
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
- 2026-10-09T14:31:48.2140535+05:00 — Task claimed.
- 2026-10-09T14:34:13.7921594+05:00 — Root cause: Convex prod redacts ConvexError message to Server Error; extractErrorMessage read only message, never error.data,Fix: extractErrorMessage reads error.data (string or .message) first; test in src/lib/errors.test.ts,Checks: bun test errors.test.ts, biome, tsc pass; pushed fix/convex-error-data-messages, no PR yet
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Problem

On production, deleting an intake packet that is still in use showed only "Failed to delete packet". The real reason (for example, "Intake packet is the default for 2 appointment type(s)") was hidden.

## Root cause

- In production, Convex redacts the `message` of every error to `Server Error`.
- For a `ConvexError`, the real payload survives only on `error.data`.
- `extractErrorMessage` read only `error.message`, so it fell back to the generic text.
- Locally the message keeps the full payload, so the bug never showed in dev.

## Fix

`extractErrorMessage` (`src/lib/errors.ts`) now reads `error.data` first: a string payload, or `data.message`. If there's nothing there, it falls back to the old message parsing.

This fixes every toast that uses `extractErrorMessage` or `describeErrorMessage`, not only packet delete.

## Checks

- `bun test src/lib/errors.test.ts`: 11 pass, including a new test for a redacted production error.
- Biome and typecheck clean for the changed files.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/131?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794130522&installation_model_id=432349&pr_number=131&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F131&signature=af404818c9dcc9225d896166a1b1e160940ba2a5c669a9fe621733df9406226d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
