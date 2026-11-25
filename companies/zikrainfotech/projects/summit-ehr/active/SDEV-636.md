<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-636",
  "title": "Fix Layout Sidebar UI",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-636-collapsed-sidebar",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-636",
  "claimId": "c43a9f0c-50ef-4c41-877a-7ab948485370",
  "startedAt": "2026-11-25T15:18:58.1885072+05:00",
  "updatedAt": "2026-11-25T15:26:50.8545460+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical sidebar tasks are closed. PR 1010 (SDEV-623) touches app-shell/nav/main-menu-state, but this only restyles the collapsed rail in app-sidebar and rail-link; will check merge with 1010.",
  "changeRequest": {
    "provider": "github",
    "id": "1023",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1023",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-636-collapsed-sidebar",
    "title": "fix(sidebar): calmer collapsed rail, icons only with names in tooltips (SDEV-636)",
    "updatedAt": "2026-11-25T10:26:35Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-636: Fix Layout Sidebar UI

## Summary
<!-- engineering-memory:summary:start -->
The collapsed sidebar now shows icons alone on a 60px rail, with page names in tooltips and the expand button at its foot.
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
- 2026-11-25T15:18:58.1885072+05:00 — Task claimed.
- 2026-11-25T15:22:31.7384192+05:00 — Commit e20c26cd1: icon-only collapsed rail, 60px, tooltips, section gaps, expand at foot. Tests (app-sidebar, sidebar-hover, navigation-journey, ui-policy), biome check and tsc pass. Copied to :3000 for review at user request; merges cleanly with PR 1010.
- 2026-11-25T15:24:53.7101263+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-636-before.png
- 2026-11-25T15:25:23.6807996+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-636-after.png (open state: SDEV-636-after-open.png)
- 2026-11-25T15:26:50.8545460+05:00 — PR 1023 opened to dev with before/after screenshots; focus now follows the toggle between states.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-636. The collapsed sidebar looked crowded: each page's name sat under its icon, the rail was 80px wide, and the expand button floated between the logo and Search.

## What changed

- The collapsed rail shows icons alone, at the menu's 16px size, in 36px buttons. The rail is now 60px wide.
- Each page's name moves to a tooltip and stays in the link for screen readers. A count still shows as a dot, and the tooltip names it.
- The expand button sits under the logo, above Search. The open sidebar keeps its toggle where it was.
- Each section keeps a gap where its heading sits when open, so the rail still reads in groups.
- Rail icons use a lighter 1.5 stroke. The current page keeps the full 2 stroke, so it stands out.
- Each state now has its own toggle, so keyboard focus moves to the other toggle after a press.

## Screenshots

| Before | After |
| --- | --- |
| <img width="160" alt="Collapsed sidebar before" src="https://github.com/user-attachments/assets/106599fb-bfad-4949-9ad2-45c68afc3b6d" /> | <img width="160" alt="Collapsed sidebar after" src="https://github.com/user-attachments/assets/8a7f62ad-4a6d-4e3a-ad78-e8cea74e0394" /> |

The open sidebar is unchanged:

<img width="300" alt="Open sidebar" src="https://github.com/user-attachments/assets/5f46234a-968f-4073-8f56-ec7255cc7677" />

## Review notes

- The rail used to name pages on purpose ("never only a tooltip"). With five items and screen-reader names kept, icons plus tooltips felt calmer. Say so if you would rather keep labels.
- `--sidebar-width-icon` in `app-shell.tsx` goes from 5rem to 3.75rem. PR 1010 also edits that file; the two merge cleanly.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798194395&installation_model_id=432349&pr_number=1023&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1023&variant=see_it_in_action&signature=00f729f64c2497257dcc6b04b49da068244676c9e4f0d85b2f8ece3a371b5b2e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-light.svg"><img alt="See it in action" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark-3x.png" width="132" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1023?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
