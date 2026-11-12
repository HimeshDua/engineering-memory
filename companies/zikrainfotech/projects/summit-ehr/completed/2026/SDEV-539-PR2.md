<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-PR2",
  "title": "Resolve GitHub issues 692 and 715",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-admin-dashboard-cards",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-pr2",
  "claimId": "2d46fe21-e9a8-4be4-98ff-077658b876fa",
  "startedAt": "2026-11-12T15:40:57.1875912+05:00",
  "updatedAt": "2026-11-12T11:30:56Z",
  "completedAt": "2026-11-12T11:30:56Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up record for SDEV-539: its record closed when PR 731 merged; this tracks PRs 737 and 738",
  "changeRequest": {
    "provider": "github",
    "id": "738",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/738",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-admin-dashboard-cards",
    "title": "fix(web): cap the admin dashboard's Clinic setup list so the bottom cards keep their height",
    "updatedAt": "2026-11-12T11:30:58Z",
    "mergedAt": "2026-11-12T11:30:56Z",
    "closedAt": "2026-11-12T11:30:56Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-539-PR2: Resolve GitHub issues 692 and 715

## Summary
<!-- engineering-memory:summary:start -->
Patient portal shows the whole clinic name with a sidebar that stays put; the admin dashboard bottom cards keep a sane height with a scrolling Clinic setup list.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue 692: portal clinic name cut off and the whole page scrolled the sidebar away. GitHub issue 715: admin dashboard bottom three cards had no max height.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
692: brand link had no width cap so the name clipped; the org layout banner sat above an h-svh shell, so the page overflowed. 715: Clinic setup list had no height cap, stretching the shared grid row and the flex-1 charts.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Linked to PR 738; PR 737 is tracked in fixes. Reconcile may close this record when 738 merges even if 737 is still open.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 737 (fix/sdev-539-portal-clinic-name): sidebar clinic name wraps to two lines; banner only on sign-in and signed-out pages.
2. PR 738 (fix/sdev-539-admin-dashboard-cards): Clinic setup list capped at 25rem and scrolls; newest live clinic line pinned below.
3. PR 737 review (abdullahz360): refused portal screen names the clinic again via a PortalClinicName context from the org layout (0798f8221).
4. PR 738 review (abdullahz360): at xl the setup list fills the chart cards' height (relative flex-1 + absolute inset-0 scroll, min-h-48); below xl no cap or inner scroll; fill is opt-in for the bottom row only (a8c3b8d4a).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 692: biome, web tsc, portal shell/routing/states/ssr tests (17 pass). 715: biome, web tsc, dashboard-loading test (13 pass). User checked both on :3000 and supplied after shots.
- Review fixes: 737 biome, web tsc, portal shell/states/routing tests (16 pass, refused case now asserts the clinic name); 738 biome, web tsc, dashboard-loading test (13 pass). Not re-checked in a browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T15:40:57.1875912+05:00 — Task claimed.
- 2026-11-12T15:41:27.6462638+05:00 — Follow-up to SDEV-539, which closed when PR 731 merged. Real worktree is .worktrees/sdev-539-github-issues; the recorded one is a placeholder.
- 2026-11-12T15:41:30.7882231+05:00 — Portal screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-portal-before.png, -portal-before-2.png, -portal-after.png
- 2026-11-12T15:41:33.8825798+05:00 — Dashboard screenshots: before is the image in issue 715; after C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-dashboard-after.png and -dashboard-after-2.png (full page with personal emails, kept out of the PR)
- 2026-11-12T15:42:57.7200065+05:00 — Added an Issue section to PR 737 (issue 692), PR 738 (issue 715) and merged PR 731 (issue 693); each notes the issue needs a manual close because the PRs target dev.
- 2026-11-12T15:43:00.7303982+05:00 — Handoff: PRs 737 and 738 open, CI not checked; issues 692, 693 and 715 still open on GitHub until closed by hand.
- 2026-11-12T16:21:47.9074201+05:00 — All three review threads answered on GitHub; PR 737 and 738 descriptions updated to match. The :3000 preview container still has the earlier 738 version.
- 2026-11-12T11:30:56Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The admin dashboard's bottom row keeps a sensible height: the Clinic setup list scrolls instead of stretching the booking and intake charts.

## Issue

Fixes #715: Admin Dashaboard UI Issue. Part of SDEV-539.

This PR merges into `dev`, so GitHub will not close #715 on merge. Close it by hand once the fix ships.

## Screenshots

| Before | After |
|---|---|
| <img width="420" alt="Dashboard before: bottom row stretched by a long Clinic setup list" src="https://github.com/user-attachments/assets/35561e67-8211-44fd-85e4-d33d24fe2361" /> | <img width="420" alt="Dashboard after: Clinic setup list scrolls, charts keep their height" src="https://github.com/user-attachments/assets/ee593d3c-0795-4c1f-8640-6362847c5026" /> |

## What changed

- How patients book, Intake packets and Clinic setup share one grid row. The setup list grew with every clinic, the row stretched to match, and the two chart cards filled the extra height, so their charts ballooned.
- At `xl`, where the three cards share a row, the Clinic setup list now fills whatever height the chart cards set and scrolls inside it, so it never sets the row's height. The "Newest live clinic" line stays pinned below the list.
- Below `xl` the card stands alone and keeps its full height, so phones and tablets scroll the page with no inner scroll box.

## Review notes

- One file: `SetupPanel` in `(admin)/admin/page.tsx`. Most of the diff is re-indentation from wrapping the rows in the scroll container.
- The list sits in a `relative flex-1` wrapper with the list `absolute inset-0 overflow-y-auto` at `xl`, with a `min-h-48` floor. The fill is opt-in (`fill`), used only in the bottom row: when no clinic has visits yet the panel sits in the side column, where nothing sets a height, so it keeps its natural height.
- "Open list" in the panel header still goes to the full setting-up list on the Clinics page.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797071916&installation_model_id=432349&pr_number=738&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F738&signature=27eb1e297cc7783cfe29d9ddcd9d18cfbaa65decf437f03d9e400c9eb34a8328"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/738?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
