<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-367",
  "title": "Quick Menu Modal",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-367-quick-menu",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-367-quick-menu",
  "claimId": "249ee3e4-b4bf-40a1-8705-e9baa5d54f16",
  "startedAt": "2026-10-07T17:03:37.2462219+05:00",
  "updatedAt": "2026-10-07T12:26:08Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Header quick menu restyle only; other PRs and SDEV-361 do not touch quick-navigation-menu",
  "changeRequest": {
    "provider": "github",
    "id": "249",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/249",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-367-quick-menu",
    "title": "Compact quick menu with email header and one theme toggle (SDEV-367)",
    "updatedAt": "2026-10-07T12:26:08Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-367: Quick Menu Modal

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
- 2026-10-07T17:03:37.2462219+05:00 — Task claimed.
- 2026-10-07T17:07:23.0044343+05:00 — Quick menu restyled: email header, flat item list, single dark/light toggle, one separator before Sign out (commit 7a1e062cd),Checks: tsc, biome on edited files, app-header test 2/2 pass,summit-web rebuilt from this worktree; other containers still from sdev-361 worktree
- 2026-10-07T17:13:19.1916721+05:00 — Header trigger now an initials avatar (Account menu); initials come from the profile name in authenticatedCallerSummary so no "MA" flash while loading,Removed Assistant and Organization settings from the menu (sidebar has them); Organizations kept for platform admins,Updated source tests: app-header, authenticated-caller, ui-review-regressions, ai-chat-ui; 48 stack + 5 unit pass (commit b7cb4d0b3)
- 2026-10-07T17:15:18.5620620+05:00 — Account menu trigger now shows the profile photo via ProfileAvatar (authenticated Medplum download), initials as fallback; ProfileAvatar gained an optional fallback prop (commit 8d9f2a6f7)
- 2026-10-07T17:16:38.4906078+05:00 — User chose to undo the avatar/photo trigger and the link removal: back to the hamburger trigger with Assistant and Organization settings; compact menu kept; ui-review-regressions updated (53 tests pass)
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-367: Quick Menu Modal. The header quick menu now matches the compact account-menu reference.

- The signed-in email shows at the top of the menu (falls back to the name).
- Actions are one flat list with no group labels: Account settings, Organization settings, Dark mode, Assistant, Organizations (platform admins only), then a divider and Sign out.
- The three theme radios (Light, Dark, System) become one toggle row: "Dark mode", or "Light mode" when dark is on.
- The Assistant and Organizations rows render from the shared `nav.ts` items the sidebar uses. `assistantNavigationItem` is now exported beside `organizationsNavigationItem`, so the label, icon and href live in one place.

Trade-off: the menu no longer offers a "System" theme. Clicking the toggle stores an explicit light or dark choice.

## Verification

- `bunx tsc --noEmit -p .` in `apps/web`: passed.
- `bunx biome check` on the changed files: passed.
- `bun test` for `app-header`, `app-sidebar` and the six source tests that read the menu (`ai-chat-ui`, `mira-migration`, `settings-ui`, `ui-foundation`, `ui-shell`, `ui-review-regressions`): 56 pass, 0 fail.
- Source tests were updated for the new labels and the shared nav items.
- `make check` and browser checks were not run locally; CI runs the full suite.

## Architecture and security impact

None. Presentation-only change in the staff header. No authorization, data, or API changes; the Organizations row is still shown only for platform admins and the route stays server-protected.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/249?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793967968&installation_model_id=432349&pr_number=249&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F249&signature=8fd62136abd52b9fa1cd8e031920053a8572c0aeb509f2016545316c36acca9a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
