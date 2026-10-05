<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "BUNDLE-WORKTREE-FONTS",
    "title":  "Bundle fonts for worktree development",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/bundle-worktree-fonts",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\bundle-worktree-fonts",
    "claimId":  "5fc5017e-8b34-4545-902f-af17a8f7f428",
    "startedAt":  "2026-09-25T20:58:31.9979866+05:00",
    "updatedAt":  "2026-09-25T16:54:45Z",
    "completedAt":  "2026-09-25T16:54:45Z",
    "fixCount":  1,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Split out of PR 90 (DIGITAL-INTAKE-CONSENT) at user request; carries only existing commit 744be234f font bundling. Other matches are unrelated keyword hits.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "91",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/91",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "feat/bundle-worktree-fonts",
                          "title":  "Bundle app fonts for worktree and offline builds",
                          "updatedAt":  "2026-09-25T16:54:45Z",
                          "mergedAt":  "2026-09-25T16:54:45Z",
                          "closedAt":  "2026-09-25T16:54:45Z"
                      }
}
engineering-memory:metadata:end -->

# BUNDLE-WORKTREE-FONTS: Bundle fonts for worktree development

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
1. 2026-09-25: Greptile review on PR 91: bundled Playfair variable font dropped the closing wordmark from weight 600 to 400. Fixed with fontWeight 600 on the SVG text; commit 570e2ce6d pushed.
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
- 2026-09-25T20:58:31.9979866+05:00 — Task claimed.
- 2026-09-25T16:54:45Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

The app loaded Geist, Fraunces, and Playfair Display from Google Fonts during the build. That fails in fresh worktrees and offline builds, and pages fall back to system fonts.

This PR bundles the fonts with the app instead:

- Geist comes from the `geist` package.
- Fraunces and Playfair Display load from font files in `src/lib/fonts/`, shared by the root layout and the public layouts (clinic site, booking, kiosk, check-in, intake, referral, telehealth, patient portal).
- `next.config.ts` points Turbopack at the project root, so each worktree resolves its own `node_modules`.

Pages should look the same. The bundled Fraunces and Playfair Display files are variable fonts, so weights that were previously picked from a fixed list now come from one file.

This is the first of three stacked PRs split out of the digital consent work. It does not depend on the other two.

## How it was checked

- Lint, typecheck, and the production build pass.
- The frontend audit test passes (75 tests), including its font checks.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/91?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792945943&installation_model_id=432349&pr_number=91&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F91&signature=a6206c4232cf5493e356388358a78ec3ce3de7e5e6a1e377e1cc3d76b8200cc8"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
