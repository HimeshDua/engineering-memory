<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-464",
  "title": "Hide Assistant page",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-464-hide-assistant",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-464-hide-assistant",
  "claimId": "2f8a95a3-6208-4299-97ff-3cdca6990b84",
  "startedAt": "2026-10-27T22:03:15.7760052+05:00",
  "updatedAt": "2026-10-28T11:02:51Z",
  "completedAt": "2026-10-28T11:02:51Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical records only; none touch hiding the /ai Assistant page",
  "changeRequest": {
    "provider": "github",
    "id": "498",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/498",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-464-hide-assistant",
    "title": "SDEV-464: Hide the Assistant page",
    "updatedAt": "2026-10-28T11:02:53Z",
    "mergedAt": "2026-10-28T11:02:51Z",
    "closedAt": "2026-10-28T11:02:51Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-464: Hide Assistant page

## Summary
<!-- engineering-memory:summary:start -->
The Assistant page is hidden: its sidebar, menu and search entries are gone and /ai shows not found.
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
- Layout, stack and ui-foundation tests, typecheck and Biome run on edited files; e2e left to CI. Sol 6.1 review found stale tests, fixed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-27T22:03:15.7760052+05:00 — Task claimed.
- 2026-10-27T22:07:51.2213537+05:00 — PR #498 opened; Sol 6.1 review found stale stack/e2e tests expecting Assistant (real), fixed
- 2026-10-27T22:12:52.1794202+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-464-before.png
- 2026-10-27T22:12:56.8690397+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-464-after.png
- 2026-10-28T11:02:51Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The Assistant page is hidden for a long time, so staff can no longer reach it.

What changed
- The Assistant link is gone from the sidebar, the account menu, and the command palette search.
- Opening `/ai` directly now shows the not-found page.
- The chat code under `app/(staff)/ai` is kept untouched, so bringing the page back later means restoring the nav entry and the page.

Review notes
- The visit "Draft with assistant" buttons in encounters and referrals are a different feature and still work.
- Navigation tests that used the Assistant as their example now use Patients, and the sidebar test checks the link is absent.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/498?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795712737&installation_model_id=432349&pr_number=498&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F498&signature=2a2efcd8b8836461f772035b378e5616a5ced8f65496a888fd40be2df13a98b1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
