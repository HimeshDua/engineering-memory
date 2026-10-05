<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "DIGITAL-CONSENT-DOCS",
    "title":  "Document digital consents",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "docs/digital-consents",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\digital-consent-docs",
    "claimId":  "59986b3f-a4d6-45f4-8735-b11424a70e45",
    "startedAt":  "2026-09-25T22:12:41.1059415+05:00",
    "updatedAt":  "2026-09-25T17:49:15Z",
    "completedAt":  "2026-09-25T17:49:15Z",
    "fixCount":  0,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Repo rules forbid docs in feature PRs, so the documentation changes from PRs 92 and 93 move into a docs PR stacked on 93.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "94",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/94",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "docs/digital-consents",
                          "title":  "docs: document digital consents",
                          "updatedAt":  "2026-09-25T17:49:15Z",
                          "mergedAt":  "2026-09-25T17:49:15Z",
                          "closedAt":  "2026-09-25T17:49:15Z"
                      }
}
engineering-memory:metadata:end -->

# DIGITAL-CONSENT-DOCS: Document digital consents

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
- 2026-09-25T22:12:41.1059415+05:00 — Task claimed.
- 2026-09-25T17:49:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

Documentation for digital consents, moved out of #92 and #93 because the repository keeps docs in `docs:` PRs.

- **Consent template guide:** writing and publishing digital consents, how Accept all works, and how signing dates are filled.
- **Patient intake guide:** what patients see when they review and accept consents.
- **Intake wizard reference:** the Accept all rules. Only statements the patient has not answered are checked, and only signing dates get today's date; other dates such as a date of injury are left alone. A minor without guardian details can accept optional-signature sections.
- **Intake management reference:** clinic co-signing and signed copies, with replaced copies labeled in the Consents tab.
- **CLAUDE.md:** the project map no longer lists the removed PDF field placement and signature stamping code.

Stacked on #93. Merge after it.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/94?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792949096&installation_model_id=432349&pr_number=94&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F94&signature=825a89b780d1b9665798f1781585b77e61567d97132a10387a9e1e50681b7b7b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
