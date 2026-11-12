<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539",
  "title": "Resolve GitHub issues",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-github-issues",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-github-issues",
  "claimId": "fbc61f94-9182-4bd8-a058-1b78be004fc4",
  "startedAt": "2026-11-12T14:45:51.4220081+05:00",
  "updatedAt": "2026-11-12T10:22:27Z",
  "completedAt": "2026-11-12T10:22:27Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Styling-only scale fix in the notification popover; PR 629 touches only acknowledge logic there; other matches are keyword hits",
  "changeRequest": {
    "provider": "github",
    "id": "731",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/731",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-github-issues",
    "title": "fix(web): size the notification popover like other popovers and open it on Unread",
    "updatedAt": "2026-11-12T10:22:30Z",
    "mergedAt": "2026-11-12T10:22:27Z",
    "closedAt": "2026-11-12T10:22:27Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-539: Resolve GitHub issues

## Summary
<!-- engineering-memory:summary:start -->
Notifications match the compact popover size and open on Unread; the portal shows the full clinic name with a fixed sidebar; the admin dashboard's bottom cards keep a sane height with a scrolling setup list.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue: the notification popover's scale is bigger than Summit's other components (14px text, 36px tiles, 448px width).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
693: notification popover styled at form scale, not the compact popover scale. 692: portal brand link had no width cap so the name ran past the sidebar and clipped; the org layout banner sat above an h-svh shell, so the page overflowed and the window scrolled. 715: Clinic setup list had no height cap, stretching the shared grid row and the flex-1 charts beside it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Kept the tab order All then Unread; only the default changed. The filter keeps the last choice while the page stays open.
- One branch and PR per GitHub issue, each from dev; :3002 serves a local-only preview/sdev-539-all merge of all three.
- Portal banner kept on signed-out pages because nothing else names the clinic before sign-in.
- Record linked to PR 738 so the task stays open until the last of 731, 737 and 738 merges.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Notification popover, rows, row actions and empty/error/loading states moved to compact scale: 12px text, 28px tiles, 24px row actions, 352px width (commit d9f2f6bbe).
2. Notification popover opens on Unread instead of All, and a clinic switch resets it to Unread (commit a851473dd).
3. Issue 692: portal sidebar clinic name wraps to two lines instead of clipping; the clinic banner shows only on sign-in and signed-out pages, so the signed-in shell no longer overflows and scrolls the sidebar (branch fix/sdev-539-portal-clinic-name, eac066228).
4. Issue 715: admin dashboard Clinic setup list capped at 25rem and scrolls, so the booking and intake charts no longer stretch (branch fix/sdev-539-admin-dashboard-cards, 4268a9f81).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/notifications/notification-center.tsx and notification-row.tsx
- Portal: [orgSlug]/layout.tsx, portal-shell.tsx, portal-navigation.tsx, universal clinic-brand.tsx (new wrap prop, default off). Admin: (admin)/admin/page.tsx SetupPanel.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check on both files, web tsc --noEmit, notifications.test.tsx (3 pass), ui-policy.test.ts (13 pass); not checked in a browser.
- Unread default: biome check, web tsc, notifications.test.tsx (3 pass); served on the :3002 side web for the user to view.
- 692: biome, web tsc, portal-shell/routing/states/ssr tests (17 pass). 715: biome, web tsc, dashboard-loading test (13 pass). Not checked in a browser by me.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T14:45:51.4220081+05:00 — Task claimed.
- 2026-11-12T14:48:21.3293199+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-before.png
- 2026-11-12T15:15:56.8409253+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-after.png
- 2026-11-12T15:16:00.7140192+05:00 — PR 731 opened against dev for GitHub issue 693 (notification scale) plus the Unread default; before and after shots in the PR body.
- 2026-11-12T15:38:45.4858049+05:00 — PR 737 (issue 692, portal) and PR 738 (issue 715, admin dashboard) opened against dev with before and after shots; PR 731 covers issue 693.
- 2026-11-12T15:38:50.2012507+05:00 — Portal screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-portal-before.png, -portal-before-2.png, -portal-after.png
- 2026-11-12T15:38:53.8395771+05:00 — Dashboard screenshots: before is the image in issue 715; after C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-dashboard-after.png and -dashboard-after-2.png (full page, shows personal emails, kept out of the PR)
- 2026-11-12T10:22:27Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The notification popover now matches the size of other Summit popovers and menus, and it opens on Unread. Fixes #693. Part of SDEV-539 (GitHub issues).

## Screenshots

| Before | After |
|---|---|
| <img width="400" alt="Notification popover before: large text, tiles and padding" src="https://github.com/user-attachments/assets/a9e01807-d570-48de-a492-66960e3eae20" /> | <img width="400" alt="Notification popover after: compact scale, opened on Unread" src="https://github.com/user-attachments/assets/ed272f9a-5dcb-4faf-8bd0-46b2f0622747" /> |

## What changed

- **Compact scale.** The popover used form-size styles: 14px text, 36px icon tiles, 16px row padding and a 448px width. It now uses the compact popover scale that menus and pickers use: 12px text (11px for the time), 28px tiles, 24px row actions, 352px width, and the default popover radius. The empty, error and loading states shrink to match. Touch screens keep their 44px targets.
- **Opens on Unread.** Staff open the bell to see what is new, so the filter starts on Unread instead of All. A clinic switch also resets it to Unread. When nothing is unread, the existing empty state says "You're all caught up" and offers View all.

## Review notes

- Styling changes are class-only in `notification-center.tsx` and `notification-row.tsx`. The shared `StatusChip`, `Button` and `Popover` components are not changed.
- Tab order stays All, then Unread. Only the default moved.
- On Unread, a row marked read stays in place until the next refresh, then leaves the list. This was already the behaviour when someone picked Unread by hand.
- PR #629 also edits `notification-center.tsx`, but only the acknowledge logic, so the two should merge without conflict.

<!-- engineering-memory:change-description:end -->
