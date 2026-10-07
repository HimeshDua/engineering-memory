<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-367",
  "title": "Quick Menu Modal",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-367-quick-menu",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-367-quick-menu",
  "claimId": "249ee3e4-b4bf-40a1-8705-e9baa5d54f16",
  "startedAt": "2026-10-07T17:03:37.2462219+05:00",
  "updatedAt": "2026-10-07T17:16:38.4906078+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Header quick menu restyle only; other PRs and SDEV-361 do not touch quick-navigation-menu",
  "changeRequest": null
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
Not created yet.
<!-- engineering-memory:change-description:end -->
