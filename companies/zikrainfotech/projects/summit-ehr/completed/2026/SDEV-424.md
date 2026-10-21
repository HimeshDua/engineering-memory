<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-424",
  "title": "Responsive Signin",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "sdev-424-responsive-signin",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-424-responsive-signin",
  "claimId": "d04fcec7-e86e-4ee3-839b-dfd5e083dc08",
  "startedAt": "2026-10-21T15:52:08.5604582+05:00",
  "updatedAt": "2026-10-21T11:31:17Z",
  "completedAt": "2026-10-21T11:31:17Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket: viewport-height fit of the merged SDEV-411 auth layout; no other open work touches auth-layout",
  "changeRequest": {
    "provider": "github",
    "id": "404",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/404",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "sdev-424-responsive-signin",
    "title": "SDEV-424: fit the sign-in page on short screens without scrolling",
    "updatedAt": "2026-10-21T11:31:21Z",
    "mergedAt": "2026-10-21T11:31:17Z",
    "closedAt": "2026-10-21T11:31:17Z"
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
On medium-height or zoomed-in screens, both halves of the sign-in page overflowed and the page scrolled
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
AuthLayout used fixed lg vertical spacing (pt-10, pb-9vh, logo mb-10, gap-7); under about 800px tall the left column outgrew the viewport and the stage stretched with it
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Use one height breakpoint, lg plus max-height 860px, matching the breakpoint auth-stage.tsx already uses
- Keep text, inputs and buttons full size; below about 650px tall a small scroll is accepted
- Leave tablet and phone layouts unchanged
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. auth-layout.tsx: tighter page padding, centring padding, logo margin and step gap on short lg screens (about 150px saved)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/auth/auth-layout.tsx; sign-in, forgot-password, reset-password and set-password pages
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome lint and format on auth-layout.tsx: clean
- auth-experience.test.tsx: 9 pass, 0 fail
- User browser check on the :3006 preview at the ticket zoom: page fits with no scroll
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
- 2026-10-21T16:22:07.2473869+05:00 — PR #404 opened against dev; pushed branch sdev-424-responsive-signin
- 2026-10-21T16:22:09.6018397+05:00 — PR description trimmed to reviewer needs: removed Verification, empty impact section and codesmith footer
- 2026-10-21T16:22:11.9854271+05:00 — Before/after screenshots embedded in the PR body in a side-by-side table
- 2026-10-21T16:23:16.7256928+05:00 — Handoff: awaiting review on PR 404; local preview still runs on port 3006 (docker compose down in the worktree .tmp/signin-web stops it)
- 2026-10-21T16:33:23.0492024+05:00 — PR 404 merged into dev on 2026-10-21; before/after screenshots archived
- 2026-10-21T11:31:17Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
On a short laptop screen or a zoomed-in browser, the sign-in page no longer scrolls. The form, test accounts, footer and the Summi stage caption now fit in one view. Taller screens look exactly as before.

The same fix covers the forgot-password, reset-password and set-password pages, because they share `AuthLayout`.

## Screenshots

Same zoomed-in laptop view, before and after.

| Before: the page scrolls and the stage caption is cut off | After: everything fits in one view |
|---|---|
| <img alt="Sign-in page before: it scrolls" src="https://github.com/user-attachments/assets/9694582f-1900-40de-bd20-3f4a379346fc" /> | <img alt="Sign-in page after: it fits" src="https://github.com/user-attachments/assets/a1ad9a8c-98a6-4a47-aabe-dc89ecf92d19" /> |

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


<!-- engineering-memory:change-description:end -->
