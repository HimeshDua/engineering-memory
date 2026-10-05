<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "REMOVE-PUBLIC-SURFACE",
    "title":  "Remove public surfaces sidebar group navigation and tests",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "remove/public-surface",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktree\\remove\\public-surface",
    "claimId":  "238ffd7a-d7f4-45f4-ba06-01ef9ee28486",
    "startedAt":  "2026-08-18T18:09:08.7123155+05:00",
    "updatedAt":  "2026-08-20T11:02:02Z",
    "completedAt":  "2026-08-20T11:02:02Z",
    "fixCount":  3,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct from PR #3: that PR changes color tokens on public booking and check-in surfaces; this task only removes the Public Surfaces sidebar group, its navigation entries, and their focused tests.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "4",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/4",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "remove/public-surface",
                          "title":  "Remove public surfaces from sidebar navigation",
                          "updatedAt":  "2026-08-20T11:02:02Z",
                          "mergedAt":  "2026-08-20T11:02:02Z",
                          "closedAt":  "2026-08-20T11:02:02Z"
                      }
}
engineering-memory:metadata:end -->

# REMOVE-PUBLIC-SURFACE: Remove public surfaces sidebar group navigation and tests

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The staff sidebar exposed a PUBLIC SURFACES group with Patient Portal, Kiosk, and Public Clinic launchers that should no longer appear in desktop or mobile navigation.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Kept public patient routes and Scheduling > Kiosk settings intact; scope is staff navigation only.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Removed Patient Portal, Kiosk, and Public Clinic from navSections and deleted their external-launch contract.
2. 2. Removed launcher-only sidebar/mobile queries, visibility fields, external rendering, and command-palette filtering.
3. 3. Removed obsolete launcher tests and updated the nav shape contract to PRIMARY, CLINICAL, and INSIGHTS.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/components/layout/nav-config.ts; app-sidebar.tsx; mobile-nav.tsx; command-palette.tsx; layout nav and command-palette tests.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test src/components/layout/__tests__: 94 pass, 0 fail.
- Biome check on seven touched files passed; git diff --check passed; focused stale-reference search returned no matches.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-18T18:09:08.7123155+05:00 — Task claimed.
- 2026-08-18T18:15:02.3177448+05:00 — Implementation complete and left uncommitted on remove/public-surface for local review.
- 2026-08-20T11:02:02Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

- remove the Public Surfaces group from desktop and mobile staff navigation
- remove Patient Portal, Kiosk, and Public Clinic launcher-specific visibility and external-link plumbing
- remove obsolete launcher tests while keeping the public routes and settings pages available

## Verification

- bun test src/components/layout/__tests__ (94 passed, 0 failed)
- Biome check on the seven touched files
- git diff --check origin/dev...HEAD

## Not run

- typecheck
- build
- browser validation

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/4"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1789654216&installation_model_id=432349&pr_number=4&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F4&signature=3dacb6e8564f21c0cb9c843b971846f5b32deac38e84561b4d25f3f6f6cbbb89"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
