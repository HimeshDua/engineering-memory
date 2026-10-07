<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-304-PATIENT-SCREENS",
  "title": "PR 245 review fixes: patient appointment page and messages",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/notification-patient-screens",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/ui/notification-frontend",
  "claimId": "b462be08-b0ef-4c06-9ec4-5de0985a72fe",
  "startedAt": "2026-10-07T17:11:36.1684011+05:00",
  "updatedAt": "2026-10-07T12:40:41Z",
  "completedAt": "2026-10-07T12:40:41Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Review feedback on PR 245, which had no record; SDEV-304 covered merged PR 243 on another branch.",
  "changeRequest": {
    "provider": "github",
    "id": "245",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/245",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/notification-patient-screens",
    "title": "Patient appointment page, plain-language patient messages and clearer emails (SDEV-304)",
    "updatedAt": "2026-10-07T12:40:43Z",
    "mergedAt": "2026-10-07T12:40:41Z",
    "closedAt": "2026-10-07T12:40:41Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-304-PATIENT-SCREENS: PR 245 review fixes: patient appointment page and messages

## Summary
<!-- engineering-memory:summary:start -->
Second-round review fixes on PR 245 (patient appointment page, patient messages, appointment actions).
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
1. Delivery polling budget measured from the last send (5 min, 1 min when empty), reset on resend, tab change and remount,Opt-out banner reads only the newest SMS delivery,Resend: definite 4xx refusals show the server reason; only network, timeout and 5xx keep retry-same-request,ICS adds METHOD:PUBLISH and SEQUENCE from appointment meta.lastUpdated (API returns calendarSequence),Notification center sorts unread first per page so Load older never reorders shown rows,No-show confirmation focuses Keep appointment,Reverted unrelated app-header JSDoc, schedule-calendar import order and settings skeleton to dev
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome check on the 8 edited files passed,tsc --noEmit for apps/web and apps/api passed; no tests cover these files
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-07T17:11:36.1684011+05:00 — Task claimed.
- 2026-10-07T12:40:41Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://www.loom.com/share/5393040fd4744420a6e451d96998b553

My wording:

<img width="673" height="623" alt="image" src="https://github.com/user-attachments/assets/d001bce1-f00c-4cb0-a17b-1477cc4de863" />

<img width="564" height="1028" alt="image" src="https://github.com/user-attachments/assets/326b0bf7-e47f-483c-be65-1a6f67c781e2" />


Claude's Wording:

Follow-up to #243: the patient-facing notification screens, the patient email, and a few refinements to the notification popover.

### What changes for users

**Patient "Appointment update" page** (`/appointment-update`, opened from the email and SMS link)
- A Summit header with the clinic name, a clear status ("Your appointment is confirmed", "has been cancelled", "request is pending"), and the date, time and clinic in the patient's own time zone.
- **Add to calendar** for upcoming visits.
- Separate loading, expired-link, too-many-tries and outage screens. **Try again** appears only where retrying can help.

**Patient messages** (Schedule → appointment sheet)
- Each email or text shows a channel icon, a status chip (Sent, Delivered, Not sent, Unconfirmed) and a plain reason staff can act on, instead of raw codes.
- An opted-out patient is flagged: "Texts are off: this patient opted out."
- Resend asks for a reason, which goes to the audit log, and reports the outcome in a toast. One request key per resend, so a retry after a timeout never sends twice.
- A cancelled visit opens on the **Cancelled** tab.

**Appointment sheet** (Schedule, and the patient's own appointments)
- A status other than booked shows as a chip beside the title. A booking, the normal case, gets no label.
- **Who** and **Where** labels step back, so the people and place stand out.
- The actions sit in a pinned footer. Choosing one turns the footer into the confirmation, with the cancellation reason above the buttons when needed. Focus moves into it and back.
- Patient messages start open.

**Patient emails**
- Each event has its own subject and heading: "Your appointment is confirmed", "has a new time", "has been cancelled". A reschedule no longer looks like a repeat of the booking email.
- The Summit mark, the new palette, a hidden inbox preview, one clear button and a privacy note. The content still has no visit details.

**Notification popover**
- 28rem wide, so most lines fit on one row, with an even rhythm between the label, description and warning.
- Unread notifications are listed first each time it opens. A row marked read keeps its place until the next open.
- Lighter loading skeletons.

### Key decisions
- **One backend change:** `GET /public/notifications/appointment` returns 503 for an outage and keeps 404 for a bad link or a missing record, so the page no longer calls a working link "expired" during an outage.
- **Bounded polling:** Patient messages poll for at most five minutes, and an empty list for one, so an open sheet never polls forever.
- **Privacy:** emails stay generic, and the link's code stays in the URL fragment, is cleared from the address bar, and is never sent as a referrer.


<!-- engineering-memory:change-description:end -->
