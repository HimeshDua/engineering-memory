<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "ACTIVITY-NOTIFICATION-RECIPIENT",
  "title": "Show the recipient on intake Activity notification entries",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/activity-notification-recipient",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/activity-notification-recipient",
  "claimId": "6eb637ca-dd00-4155-8740-cf4b32d3dfa5",
  "startedAt": "2026-10-19T17:37:07.5949902+05:00",
  "updatedAt": "2026-10-19T17:10:36Z",
  "completedAt": "2026-10-19T17:10:36Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Stage review: patient and clinic completion emails look duplicated; UI-only label change",
  "changeRequest": {
    "provider": "github",
    "id": "149",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/149",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/activity-notification-recipient",
    "title": "fix(intakes): name the recipient on Activity notification entries",
    "updatedAt": "2026-10-19T17:10:36Z",
    "mergedAt": "2026-10-19T17:10:36Z",
    "closedAt": "2026-10-19T17:10:36Z"
  }
}
engineering-memory:metadata:end -->

# ACTIVITY-NOTIFICATION-RECIPIENT: Show the recipient on intake Activity notification entries

## Summary
<!-- engineering-memory:summary:start -->
Intake Activity now shows who each notification went to, so patient and clinic completion emails no longer look like a duplicate send.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Intake Activity tab showed two identical 'Completion confirmation - Email' entries, which looked like a double send.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Completion sends one email to the patient and one to the clinic (convex/model/notifications/intake/completion.ts), both logged as type completion; Activity showed no recipient.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- UI-only fix: show the recipient; no backend or schema change.
- No new exposure: roles that open this page already see patient email and phone via patients.get.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. describeNotificationDetail helper names the recipient and formats SMS numbers.
2. 2. Intake detail page Activity tab uses it.
3. Channel typed as email/sms/fax with a label map; fax rows no longer read 'SMS'. Commit faddd821.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Staff intake detail page, Activity tab.
- src/lib/intake/notification-activity.ts, its test, src/app/(dashboard)/dashboard/[orgSlug]/intakes/[sessionId]/page.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Helper tests pass; Biome and typecheck pass.
- Codex gpt-6.1-sol review: no findings.
- Not checked in a browser.
- External AI review: SMS label for fax - fixed (schema channel includes fax). Rejected relative convex import: @/ alias maps only to src, and answer-rules.ts uses the same import. 3 tests + typecheck pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:37:07.5949902+05:00 — Task claimed.
- 2026-10-19T17:45:36.0547667+05:00 — Root cause: completion sends patient + clinic emails (convex/model/notifications/intake/completion.ts), both type completion; Activity showed no recipient. Not a double send.,Added describeNotificationDetail helper (src/lib/intake/notification-activity.ts) used by intake page Activity tab. Commit bf5dc937.,Checks: helper tests pass; biome; typecheck pass. Browser check not done (no local dev server run; not on staging yet).
- 2026-10-19T17:46:18.6260765+05:00 — Codex Sol review bf5dc937: no findings; roles with intake.read already see patient email/phone via patients.get.
- 2026-10-19T18:31:48.4237753+05:00 — Handoff: PR 149 open into dev, awaiting review.
- 2026-10-19T18:31:48.9485880+05:00 — Pending: after screenshot of the Activity tab once on staging.
- 2026-10-19T17:10:36Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/16XkbT8Ny5mWyK8EkRRjG0vCTUj410sQhPNDIapdjF88/play?usp=sharing

## Summary

Found on staging. The intake **Activity** tab showed two identical entries: "Completion confirmation – Email – Failed" at the same minute. It looked like a double send. **It is not one.** When an intake completes, Summit sends one email to the **patient** and one to the **clinic** (`convex/model/notifications/intake/completion.ts`). Both are logged as type `completion`, and Activity never showed who each one went to. This PR adds the recipient to each line.

## Real-life scenario

A practice manager checks why a patient says they got no confirmation email.

- **Before:** Activity shows
  - Completion confirmation – Email – Failed
  - Completion confirmation – Email – Failed

  The manager thinks the system sent twice and reports a bug. They also can't tell whether the patient's email or the clinic's email failed.
- **After:** Activity shows
  - Completion confirmation – Email to liam.parent@example.com – Failed
  - Completion confirmation – Email to front-desk@sunrise.example – Failed

  The manager sees right away that both sends failed, and which address to check. SMS lines read "SMS to (214) 555-0110".

## Before / after (Activity tab)

Real lines from the browser. The patient's email is masked.

**Before** (staging, without this PR): two lines you can't tell apart.

| Event | Status | Detail |
|---|---|---|
| Completion confirmation | Failed | Email - Email delivery disabled while development seed mode is enabled |
| Completion confirmation | Failed | Email - Email delivery disabled while development seed mode is enabled |

**After** (local, with this PR): each line names its recipient.

| Event | Status | Detail |
|---|---|---|
| Completion confirmation | Failed | Email **to hello@sunrisefamilyclinic.example** - Email delivery disabled while development seed mode is enabled |
| Completion confirmation | Failed | Email **to h•••••@gmail.com** - Email delivery disabled while development seed mode is enabled |
| Initial notification | Sent | SMS **to (325) 755-5131** |

> The first line is the clinic's copy. The second is the patient's copy. SMS numbers use the `(xxx) xxx-xxxx` format.

## What changed

| # | Change | Where |
|---|---|---|
| 1 | New helper `describeNotificationDetail` builds the line: channel label, "to" + recipient, then the error. Phone numbers are formatted | `src/lib/intake/notification-activity.ts` |
| 2 | The channel is typed `email \| sms \| fax`, and each has its own label, so a fax row never reads "SMS" | same |
| 3 | The Activity tab uses the helper | `src/app/(dashboard)/dashboard/[orgSlug]/intakes/[sessionId]/page.tsx` |
| 4 | Tests: email, SMS formatting, fax label, missing recipient | `src/lib/intake/notification-activity.test.ts` |

## How to test

1. Complete an intake for a patient who has an email, in an org with a clinic email set.
2. Open the intake → Activity. You should see two "Completion confirmation" lines, each naming its recipient.
3. For an intake whose SMS failed with `no_recipient_phone`, the line should read "SMS - no_recipient_phone", with no "to".

## Notes for review

- **UI only.** `notifications.listBySession` already returns `recipientEmail` and `recipientPhone`.
- **No new data exposure.** Every role that can open this page already sees the patient's email and phone through `patients.get`. Auditors can't open the page.
- The relative import of `convex/lib/phone` is on purpose: the `@/` alias only reaches `src/`, and `src/lib/intake/answer-rules.ts` already does the same.

## Checks

- Helper tests: 3 pass. Biome and typecheck pass. CI passes.
- Independent Codex review: no findings. A second external review found the fax label, now fixed.
- Local browser check: the Activity tab shows the recipient on email and SMS lines (see Before / after).
- Not done: a browser check on staging.


<!-- engineering-memory:change-description:end -->
