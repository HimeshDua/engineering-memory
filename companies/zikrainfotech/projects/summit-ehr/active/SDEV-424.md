<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-424",
  "title": "Responsive Signin",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "sdev-424-responsive-signin",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-424-responsive-signin",
  "claimId": "d04fcec7-e86e-4ee3-839b-dfd5e083dc08",
  "startedAt": "2026-10-21T15:52:08.5604582+05:00",
  "updatedAt": "2026-10-21T11:14:30Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket: viewport-height fit of the merged SDEV-411 auth layout; no other open work touches auth-layout",
  "changeRequest": {
    "provider": "github",
    "id": "404",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/404",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "sdev-424-responsive-signin",
    "title": "SDEV-424: fit the sign-in page on short screens without scrolling",
    "updatedAt": "2026-10-21T11:14:30Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-424: Responsive Signin

## Summary
<!-- engineering-memory:summary:start -->
The sign-in and password pages now fit on short laptop screens and zoomed-in browsers without scrolling.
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
- 2026-10-21T15:52:08.5604582+05:00 — Task claimed.
- 2026-10-21T15:53:37.2983055+05:00 — Root cause: auth layout used fixed lg spacing (pt-10, pb-9vh, mb-10, gap-7); at ~800px tall or less the left column grew past the viewport and the stage stretched with it
- 2026-10-21T15:53:40.6258143+05:00 — Fix: lg + max-height 860px variant (same breakpoint the stage already uses) tightens main/inner padding, logo margin and step gap; ~150px saved
- 2026-10-21T15:53:43.6731699+05:00 — Checks: biome lint + format on auth-layout.tsx, auth-experience tests 9/9 pass; no browser check yet
- 2026-10-21T15:54:11.4233345+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-424-before.png
- 2026-10-21T16:12:55.6022879+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-424-after.png
- 2026-10-21T16:13:00.9835797+05:00 — Browser check by user on :3006 preview (web 3006, proxies 4315/8108): page, footer and stage caption fit in one view
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
On a short laptop screen or a zoomed-in browser, the sign-in page no longer scrolls. The form, test accounts, footer and the Summi stage caption now fit in one view. Taller screens look exactly as before.

The same fix covers the forgot-password, reset-password and set-password pages, because they share `AuthLayout`.

## What changed

- `components/auth/auth-layout.tsx` only. On `lg` screens 860px tall or less, a height media variant tightens the vertical spacing:
  - page padding: top 24 → 12px, bottom 24 → 16px
  - centring padding: top 40px and bottom 9vh → 8px each
  - space under the logo: 40 → 24px
  - gap between heading, form and test accounts: 28 → 20px
- That saves about 150px, so the page fits down to about 650px of viewport height.

## Review notes

- The 860px breakpoint is the one `auth-stage.tsx` already uses to shrink Summi, so both halves change together.
- Text, inputs and buttons keep their size. Below about 650px tall (150%+ zoom), a small scroll is still possible, by choice.
- Below `lg` (tablets and phones), nothing changes.

## Verification

- `biome lint` and `biome format` on `auth-layout.tsx`: clean.
- `bun test src/components/auth/__tests__/auth-experience.test.tsx`: 9 pass, 0 fail.
- Checked in the browser on a local preview of this branch at the zoom from the ticket. The whole page fits with no scroll.
- `make check` was not run locally. CI runs it.

## Architecture and security impact

None. This is a CSS-only layout change, with no data, auth or API change.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/404?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795173270&installation_model_id=432349&pr_number=404&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F404&signature=be6421b20a3d116c946b2ff4cf39088b101f4b8e92676b95b871b3df012215aa"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
