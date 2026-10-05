<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-304",
  "title": "Notification frontend",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/notification-frontend",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/ui/notification-frontend",
  "claimId": "7d7f0a7a-6bc1-4bdb-8847-acaf098e6b44",
  "startedAt": "2026-10-05T19:05:26.4025613+05:00",
  "updatedAt": "2026-10-05T21:06:27.3139607+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Staff notification center UI (bell, panel, rows). Other open branches are kiosk, public booking and scheduling; only sdev-314-scheduling-ui touches delivery-history.tsx, which this task leaves alone.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-304: Notification frontend

## Summary
<!-- engineering-memory:summary:start -->
Branch ui/notification-frontend pushed at f1afc34c (popover redesign, tooltips, single notification test file). No PR yet. History has two change+revert pairs the user may want squashed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Notification bell sat in the sidebar; the panel had plain text states, inline error text, no skeleton, a blocking busy state and a card-heavy settings page.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Bell moved to the app header just left of quick navigation; sheet now opens from the right to match.,Optimistic read/unread/dismiss/mark-all with rollback; per-row pending via useMutationState; errors as toasts, load errors inline by cause.,Dismiss asks first (no undo API exists), per design.md destructive rule.,Settings use flat sections and rows, toast save outcomes, Discard for unsaved edits.
- Panel became a popover anchored to the header bell (user reference), fixed 40rem height, text tabs, footer Settings and Mark all read; row actions float with app tooltips.,Kept the original Patient delivery needs attention chip after two tried alternatives were reverted at the users request.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Optimistic changes bump version so an immediate undo does not 409.,Placeholder data never crosses a clinic switch.,Window focus refetch restored (TanStack only watches visibilitychange).,Settings editor no longer remounts on save or reconnect; 409 shows a lasting Load latest notice.,Dismiss confirm returns focus to a neighbouring row.
2. Second review: failed Load latest keeps the draft; outbound switch names via explicit aria-labelledby; focus refetch skips in-flight changes; rollback only for the latest change; dismiss focus searches across day groups.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc on apps/web clean; biome on edited files clean; header, sidebar and new row tests pass (15); ui-policy test pass; lint:css pass.
- Browser check on the local stack from this worktree with mocked notification API: panel light/dark, hover actions, optimistic mark read, Unread tab, dismiss confirm and toast, 409 rollback toast, empty, error, loading, 360px mobile, settings desktop and mobile. All passed.
- Full typecheck, lint (0 errors, 143 pre-existing warnings, none in branch files) and unit suite (2450 pass, 0 fail) after fixing a ui-foundation nativeButton prop-order failure.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-05T19:05:26.4025613+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
