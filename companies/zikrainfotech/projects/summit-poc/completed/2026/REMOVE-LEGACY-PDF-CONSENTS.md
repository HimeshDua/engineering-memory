<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "REMOVE-LEGACY-PDF-CONSENTS",
    "title":  "Remove legacy PDF consent code",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/remove-legacy-pdf-consents",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\remove-legacy-pdf-consents",
    "claimId":  "cc467602-30ed-42d5-af1d-00bc01c2b9bb",
    "startedAt":  "2026-09-25T20:58:49.4026785+05:00",
    "updatedAt":  "2026-09-25T17:45:15Z",
    "completedAt":  "2026-09-25T17:45:15Z",
    "fixCount":  0,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Split out of PR 90 (DIGITAL-INTAKE-CONSENT) at user request; stacked on it and carries only deletion of PDF consent code that PR 90 orphans. Other matches are unrelated keyword hits.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "93",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/93",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "feat/remove-legacy-pdf-consents",
                          "title":  "Remove legacy PDF consent code",
                          "updatedAt":  "2026-09-25T17:45:15Z",
                          "mergedAt":  "2026-09-25T17:45:15Z",
                          "closedAt":  "2026-09-25T17:45:15Z"
                      }
}
engineering-memory:metadata:end -->

# REMOVE-LEGACY-PDF-CONSENTS: Remove legacy PDF consent code

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- 2026-09-25T20:58:49.4026785+05:00 — Task claimed.
- 2026-09-25T17:45:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

Removes the old PDF consent system. After #92, consents are written and signed digitally, and none of this code is used anymore:

- The PDF page designer, signature field placement, field toolbar, and PDF preview dialog.
- The PDF signing flow, agreement viewer, and full-name input.
- The editor-to-PDF layout engine, page pagination, field geometry, and consent page document helpers.
- Signature stamping, consent PDF preparation, and signed-document upload.
- The tests for all of the above.

Every deleted file was checked to have no remaining imports in the app, the backend, scripts, or tests.

Two small moves keep things working:

- The reputation report still needs `sanitizeForWinAnsi`, so it now lives in `src/lib/pdf/win-ansi.ts`.
- The rich-text editor and its export button lose options that only the PDF page designer used. Export menu labels and file names are unchanged.

This PR only removes code. It is stacked on #92 and should merge after it.

## How it was checked

- Lint, typecheck, and the production build pass.
- The consent, intake, document, packet, and PDF tests pass.
- The reputation report and rich-text editor changes were checked with typecheck and tests; neither was clicked through in the browser for this PR.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/93?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792946196&installation_model_id=432349&pr_number=93&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F93&signature=01fc1d5bd02a52ca5295f94e3b09f288ac03ac5c56e1f14c8827163fb2990417"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
