<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-629",
  "title": "Improve the Create clinic dialog",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-629-create-clinic-dialog",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-629",
  "claimId": "8805d7e3-6c68-4272-b0b9-de97c170f879",
  "startedAt": "2026-11-23T17:32:13.7532103+05:00",
  "updatedAt": "2026-11-23T15:34:48Z",
  "completedAt": "2026-11-23T15:34:48Z",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches the admin Create clinic dialog; matches are unrelated branches",
  "changeRequest": {
    "provider": "github",
    "id": "998",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/998",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-629-create-clinic-dialog",
    "title": "SDEV-629: Create clinic dialog in sections with even rows and a pinned footer",
    "updatedAt": "2026-11-23T15:34:51Z",
    "mergedAt": "2026-11-23T15:34:48Z",
    "closedAt": "2026-11-23T15:34:48Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-629: Improve the Create clinic dialog

## Summary
<!-- engineering-memory:summary:start -->
The admin Create clinic dialog now has even rows in three labelled sections, a pinned footer, and asks before discarding typed details.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The dialog reused Settings field widths but left out Phone type and Website, so its 6-column rows had gaps.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Two-column field grid with section labels on the left, as in Settings
2. Pinned footer with a required-left count
3. Focus moves to the first invalid field after Create or Retry
4. Closing with typed details opens the existing UnsavedWorkDialog, nested in the dialog
5. Dialog widened to 48rem so a long office email fits beside its check
6. Review: closing guard now uses useUnsavedWork, so Back, links, clinic switch and reload also ask
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check and tsc clean; clinic-create (26) and clinic-list-loading (13) tests pass
- After shot taken on the branch web (:3002) as platform-admin; layout, ZIP fill, timezone time and footer count checked
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-23T17:32:13.7532103+05:00 — Task claimed.
- 2026-11-23T17:41:30.6048296+05:00 — Codex second opinion found one real issue (no focus after invalid Retry); fixed. PR 998 opened against dev.
- 2026-11-23T17:42:18.4122961+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-629-before.png
- 2026-11-23T17:49:51.3997773+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-629-after.png
- 2026-11-23T17:50:12.2504748+05:00 — Local stack had been started from the removed sdev-617 worktree; recreated postgres, garage and medplum-server from the main checkout compose (data in named volumes kept).
- 2026-11-23T18:24:58.0520083+05:00 — Ready for review: PR 998, CI green on d33d256.
- 2026-11-23T19:51:11.9363376+05:00 — Review comment from abdullahz360 fixed in cf66f0323 and replied; CI watch on.
- 2026-11-23T15:34:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The Create clinic dialog now lines up. Fields sit in three sections (Clinic, Address, First admin), with each section's name in a column on the left, as in Settings › Clinic. Every row ends on the same edge, and the office email is no longer cut off.

## Screenshots

**Before**

<img width="640" alt="Create clinic dialog before: ragged rows and a cut-off email" src="https://github.com/user-attachments/assets/0dbd5c02-5e78-44b7-817d-939232636349" />

**After**

<img width="640" alt="Create clinic dialog after: three sections with even rows and a pinned footer" src="https://github.com/user-attachments/assets/6baf9624-0841-46f5-87c8-d513292d6fc6" />

## What changed

- **Even rows.** The dialog borrowed field widths from Settings, which also has Phone type and Website. Without those two fields, the rows had gaps. The dialog now sets its own widths on a two-column grid.
- **Pinned footer.** Cancel and Create stay at the bottom while the form scrolls. The footer counts the required fields still empty, for example "3 required left".
- **Focus goes to the problem.** After Create or Retry finds errors, focus moves to the first invalid field.
- **No lost work.** Closing with typed details (Cancel, Esc, X or a click outside) opens the existing "Leave without saving?" dialog.
- **Timezone check.** Below the timezone: "Set from the state. 9:42 AM there now."
- **First admin** asks for first name, then last name, then email. Helper lines that repeated the dialog's description are gone.

## Review notes

- Only the dialog changed. The hook, Settings and the shared dialog components are untouched.
- To pin the footer flush, the dialog's scroll box has no padding. The header and body get their padding through child selectors on the dialog's className.
- The discard prompt renders inside the dialog, so Base UI opens it as a nested dialog. This matches the scheduling forms.
- The dialog is now wider (48rem) to fit the label column. Below `sm` the sections stack into one column.


<!-- engineering-memory:change-description:end -->
