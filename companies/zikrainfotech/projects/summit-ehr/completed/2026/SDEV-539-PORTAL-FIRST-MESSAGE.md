<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-PORTAL-FIRST-MESSAGE",
  "title": "SDEV-539: phone portal keeps the Sent screen after a patient's first message",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "sdev-539-portal-first-message-record",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-portal-first-message-planned",
  "claimId": "f02f4391-c0ad-4878-8636-1af472960ede",
  "startedAt": "2026-11-20T17:32:58.3357816+05:00",
  "updatedAt": "2026-11-20T17:35:32.7765595+05:00",
  "completedAt": "2026-11-20T17:35:32.7765595+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Same work as PORTAL-NEW-MESSAGE-SENT (closed as superseded), moved under SDEV-539",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-539-PORTAL-FIRST-MESSAGE: SDEV-539: phone portal keeps the Sent screen after a patient's first message

## Summary
<!-- engineering-memory:summary:start -->
On a phone, a patient's first portal message now shows the Sent to your care team screen instead of an empty New conversation form.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Phone width, no conversations yet: New message, Send succeeds, but the dialog stays open with an empty form and no Sent confirmation, so patients may send twice. No GitHub issue; reported directly.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
MessagesPage rendered NewThreadDialog inside WholePage in the empty-list branch and at another tree position in the list branch; the post-send threads refetch switched branch, React remounted the dialog and dropped its sent state while starting stayed true.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Fix the tree position (one fragment, dialog as a stable second child) rather than lifting sent state to the page: smallest change, and the dialog is a portal so DOM placement does not matter.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. messages-page.tsx: withDialog() renders the dialog as the second child of one fragment for every branch (empty, load error, list), so its state survives the page swap.
2. messages.test.tsx: phone-width test starting from an empty list expects the Sent screen after the first send; confirmed it fails on the old code with the empty form.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/portal/messages/messages-page.tsx
- apps/web/src/components/portal/__tests__/messages.test.tsx
- .changeset/portal-first-message-sent.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test messages.test.tsx: 33 pass; new test fails on the pre-fix messages-page.tsx.
- biome check --diagnostic-level=error on both edited files: clean; apps/web tsc --noEmit: 0 errors.
- Real app, phone 390px: stack API + side web on :3002 serving dev then the fix; fresh Northstar synthetic patients with no threads. Dev: POST 201, dialog shows empty form. Fix: POST 201, dialog shows Sent to your care team.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-20T17:32:58.3357816+05:00 — Task claimed.
- 2026-11-20T17:34:54.0428411+05:00 — Moved here from record PORTAL-NEW-MESSAGE-SENT (closed as superseded). Branch fix/portal-new-message-sent, worktree .worktrees/portal-new-message-sent; record claimed on a placeholder branch because the real one is checked out.
- 2026-11-20T17:34:58.4529009+05:00 — PR 989 (https://github.com/Summit-EHR/summit-ehr/pull/989) opened to dev with before/after phone screenshots; merged 2026-11-20 12:23 UTC by abdullahz360, so it could not be bound to this record.
- 2026-11-20T17:35:02.6472513+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-539-PORTAL-FIRST-MESSAGE-before.png
- 2026-11-20T17:35:08.0865689+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-539-PORTAL-FIRST-MESSAGE-after.png
- 2026-11-20T17:35:13.8005274+05:00 — Follow-up idea, not done: on the phone Sent screen the top of Summi's head is cut off under the dialog top bar.
- 2026-11-20T17:35:32.7765595+05:00 — Task closed as completed: PR 989 merged into dev 2026-11-20
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
On a phone, a patient with no conversations yet now sees "Sent to your care team" after their first message. Before, the request went through but the New conversation dialog stayed open with an empty form, so the patient could think it failed and send again.

## Screenshots

Patient portal on a phone (390 px), for a patient with no conversations yet. Both flows use the same steps, and both sends reached the care team.

### Before (dev): the form stays open, empty

| 1. Messages: no messages yet | 2. New message, filled in | 3. After Send |
| :---: | :---: | :---: |
| <img src="https://github.com/user-attachments/assets/98e85bfa-b7fe-49f6-9d68-73e28f29757b" width="240" alt="Messages page: no messages yet"> | <img src="https://github.com/user-attachments/assets/92181016-f5d7-4e6f-b837-15ad660cd4b1" width="240" alt="New conversation form filled in"> | <img src="https://github.com/user-attachments/assets/c0c530fb-231e-4b5b-ae41-2c21194ac36e" width="240" alt="After Send: the form is empty and still open"> |
| Patient taps **New message**. | Topic and message, then **Send**. | ❌ Form is empty and still open. Nothing says it was sent. |

### After (this PR): the patient sees it was sent

| 1. Messages: no messages yet | 2. New message, filled in | 3. After Send |
| :---: | :---: | :---: |
| <img src="https://github.com/user-attachments/assets/87cb4b2f-a2cb-4778-abe1-9a35cb3308ed" width="240" alt="Messages page: no messages yet"> | <img src="https://github.com/user-attachments/assets/fbb39ea4-afb5-447b-9dd4-f9c4bfcd3d45" width="240" alt="New conversation form filled in"> | <img src="https://github.com/user-attachments/assets/9d737131-05fa-4fcb-8154-05ff5270d328" width="240" alt="After Send: Sent to your care team"> |
| Patient taps **New message**. | Topic and message, then **Send**. | ✅ **Sent to your care team.** **Open conversation** opens it. Close shows the list with the new conversation. |

## What changed

- `MessagesPage` renders the New conversation dialog at one place for every page state: no messages yet, couldn't load, and the list. A small `withDialog()` helper wraps each branch in the same fragment, with the dialog as its second child.
- A phone-width test starts from an empty list, sends a first message, and expects the list to show it and the dialog to keep its Sent screen.
- A patch changeset for `@summit/web`.

## Review notes

- Root cause: the dialog sat inside `WholePage` on the empty page and at another tree position on the list page. After a send, the dialog awaits the `portal-threads` refetch before it sets `sent`. That refetch brings back the first thread, the page swaps branch, and React remounts the dialog. Its `sent` state is lost while `starting` stays true, so a fresh empty form shows.
- The dialog renders through a portal, so its place in the tree does not change the layout. Only its position for React matters.
- The "couldn't load your messages" page now carries the dialog too. A `?to=<provider>` link that lands there can open it, which it could not do before.
- Desktop is unchanged: from `sm` up the dialog closes and opens the new conversation, as before.
<!-- engineering-memory:change-description:end -->
