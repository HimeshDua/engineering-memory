<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "EXTRACTED-INSURANCE-HEADER",
    "title":  "Brand gradient for extracted insurance card header",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/extracted-insurance-header",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\extracted-insurance-header",
    "claimId":  "83c2eb2b-2692-40a2-99f9-7ea96613b55b",
    "startedAt":  "2026-09-25T23:49:35.5270900+05:00",
    "updatedAt":  "2026-09-25T19:04:00Z",
    "completedAt":  "2026-09-25T19:04:00Z",
    "fixCount":  1,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Small UI contrast fix on the intake Extracted Data insurance header, requested by the user for a demo; unrelated to the other work.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "95",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/95",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "fix/extracted-insurance-header",
                          "title":  "fix(intakes): keep the extracted insurance header readable",
                          "updatedAt":  "2026-09-25T19:04:01Z",
                          "mergedAt":  "2026-09-25T19:04:00Z",
                          "closedAt":  "2026-09-25T19:04:00Z"
                      }
}
engineering-memory:metadata:end -->

# EXTRACTED-INSURANCE-HEADER: Brand gradient for extracted insurance card header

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
1. 2026-09-25: The insurance header on the intake Extracted Data tab faded from solid from-success, hiding its title. Switched to from-brand-soft to-transparent (the ID card pattern), brand-soft icon tile, brand-deep badge text. Commit 8c65c2422; PR 95 against stage. Biome check only; not browser-verified.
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
- 2026-09-25T23:49:35.5270900+05:00 — Task claimed.
- 2026-09-25T19:04:00Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

On an intake's **Extracted Data** tab, the **Insurance Card Information** header started from solid success green, so its dark title was hard to read.

The header now uses a light brand gradient (`brand-soft` fading to transparent), the same pattern as the ID Card header. The icon tile and the **AI Extracted** badge use brand colors too. Dark mode uses the same token at reduced strength, and the colors come from existing tokens, with no literals.

## How it was checked

- Biome passes on the changed file.
- Class-only change; not yet checked in the browser.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/95?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792954247&installation_model_id=432349&pr_number=95&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F95&signature=7619fea5bff2dbc5086bfb448bbc405cc97cbb477b00b7ae54bc510a20b2c8bf"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
