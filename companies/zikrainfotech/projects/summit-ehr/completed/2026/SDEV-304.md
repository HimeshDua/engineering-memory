<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-304",
  "title": "Notification frontend",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/notification-frontend",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/ui/notification-frontend",
  "claimId": "7d7f0a7a-6bc1-4bdb-8847-acaf098e6b44",
  "startedAt": "2026-10-05T19:05:26.4025613+05:00",
  "updatedAt": "2026-10-06T10:26:55Z",
  "completedAt": "2026-10-06T10:26:55Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Staff notification center UI (bell, panel, rows). Other open branches are kiosk, public booking and scheduling; only sdev-314-scheduling-ui touches delivery-history.tsx, which this task leaves alone.",
  "changeRequest": {
    "provider": "github",
    "id": "243",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/243",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/notification-frontend",
    "title": "Open notifications from the header bell and polish the panel and settings (SDEV-304)",
    "updatedAt": "2026-10-06T10:46:27Z",
    "mergedAt": "2026-10-06T10:26:55Z",
    "closedAt": "2026-10-06T10:26:55Z"
  }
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
- 2026-10-06T15:01:07.6515730+05:00 — Trimmed PR tests to one row-permission test and removed a stale sidebar assertion; audit found no dedicated backend notification tests to cut. Pushed to PR #243.
- 2026-10-06T15:18:04.7208216+05:00 — Follow-up 1: patient Appointment update page (/appointment-update, opened from email/SMS links) is plain and unbranded; needs layout, loading, error and next-step UX.,Follow-up 2: Patient messages delivery history in the Schedule appointment sheet shows raw codes (EMAIL, blocked, NO_CONTACT, "1 attempts") and offers Resend when it cannot help; sdev-314-scheduling-ui also edits delivery-history.tsx.,Follow-up 3: SMS opt-out (STOP via Telnyx) has no staff-facing UI; opt-out only appears as a raw SMS_OPT_OUT code.,Follow-up 4: patient email templates (apps/api/src/notifications/templates) not reviewed; check rendering in Mailpit. Also confirm staging email provider (likely AWS SES via Medplum) and SMS (Telnyx only, no AWS SMS adapter).
- 2026-10-06T15:37:56.7981641+05:00 — Built the four follow-ups on the same branch: patient appointment-update page, plain-language Patient messages, opt-out notice, Summit-palette patient email; merged dev (colour PR #242) first. Public appointment route now 503 on outage, 404 on bad link. Review findings fixed. Not pushed yet.
- 2026-10-06T15:48:43.6540885+05:00 — PR #243 was merged at e0a9a7bb before the follow-up commits; moved them to new branch ui/notification-patient-screens from dev, restored #243 description after a mistaken edit. Self-review: lighter skeletons, bounded delivery polling, cancelled-tab default, comment trim. Not pushed; no PR yet.
- 2026-10-06T16:50:47.9072949+05:00 — Follow-up PR #245 opened from ui/notification-patient-screens: patient page, patient messages, emails (per-event subjects, Summit mark), popover spacing and unread-first. Email-template skill installed into the worktree, untracked and kept out of commits.
- 2026-10-06T10:26:55Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My wording: Frontend for notifiaction

https://www.loom.com/share/92255f77d1fd4cd99bba949382bb4be2
<!-- Loom link -->


Claude's Wording:

### What changes for users

**The bell**
- **Placement:** the bell moved from the sidebar to the header, just left of quick navigation (☰), as on the landing page preview.
- **Badge:** the unread count scales in and out. An incomplete count shows as a plain dot.

**The notification popover**
- **Opens under the bell** as a popover (about 420px wide, 40rem tall, fits phones), in place of the side sheet.
- **Header:** "Notifications" with light text tabs, *All* and *Unread*, and the unread count.
- **Rows:** event and age on the first line ("Appointment confirmed · 4 min ago"), what happened on the second, an unread dot, and an icon tile per event.
- **Row actions:** Mark read / Mark unread and Dismiss float over the row on hover or focus, with tooltips. On touch screens they are always shown.
- **Dismiss asks first**, because it hides the notification for the whole clinic and cannot be undone.
- **Footer:** Settings, and Mark all read when something is unread.
- **States:** a loading skeleton, "You're all caught up" with *View all*, "No notifications yet", and load errors that say whether retrying can help.

**Notification settings**
- **Layout:** flat sections and rows, no cards. Tabs are *Patient messages* and *Clinic activity*.
- **Feedback:** saves and failures show as toasts. Unsaved edits show *Discard*. If someone else saved first, a notice with *Load latest* stays on the page.
- **Mobile:** the Email and SMS switches stack under each event.

### Key decisions
- **Instant updates:** read, unread and dismiss change the screen at once and roll back with a toast if the server refuses. The cached version is bumped too, so an immediate undo does not fail with 409.
- **Clinic switches** never show the previous clinic's list or badge.
- **The header** takes a generic actions slot, so layout code has no notification logic.


### Follow-up: notification features that still need UI/UX work
Out of scope for this PR. The backend for each is in place.

1. **Patient "Appointment update" page** (`/appointment-update`, opened from the link in email and SMS). Plain and unbranded, with bare loading and error text and no next step. It's the only notification screen patients see.
2. **Patient messages in the Schedule appointment sheet** (delivery history and Resend). Shows raw codes (`EMAIL`, `blocked`, `NO_CONTACT`, "1 attempts") and offers Resend even when it can't help. `sdev-314-scheduling-ui` also edits this file.
3. **SMS opt-out** (patient replies STOP, via Telnyx). No staff-facing UI. It only shows up as a raw `SMS_OPT_OUT` code.
4. **Patient email templates** (`apps/api/src/notifications/templates`). Not reviewed yet; check how they render in Mailpit. Also confirm the staging email provider (likely AWS SES through Medplum) and SMS (Telnyx only, no AWS SMS adapter).


<!-- engineering-memory:change-description:end -->
