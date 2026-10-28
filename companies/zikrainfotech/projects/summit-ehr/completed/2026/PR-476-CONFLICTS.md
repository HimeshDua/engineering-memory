<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PR-476-CONFLICTS",
  "title": "Resolve PR 476 merge conflicts",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr-476-conflicts",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr-476-conflicts",
  "claimId": "73637527-4034-46e1-adfb-8815e5f980b8",
  "startedAt": "2026-10-28T21:52:10.4453714+05:00",
  "updatedAt": "2026-10-28T17:07:26Z",
  "completedAt": "2026-10-28T17:07:26Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Dedicated conflict-only update for PR 476; other inbox and Today feature work is unchanged.",
  "changeRequest": {
    "provider": "github",
    "id": "476",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/476",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-403-17-referrals-tab",
    "title": "[17/22] SDEV-403: Referrals tab",
    "updatedAt": "2026-10-28T17:07:29Z",
    "mergedAt": "2026-10-28T17:07:26Z",
    "closedAt": "2026-10-28T17:07:26Z"
  }
}
engineering-memory:metadata:end -->

# PR-476-CONFLICTS: Resolve PR 476 merge conflicts

## Summary
<!-- engineering-memory:summary:start -->
Resolved PR476 merge conflicts and referral helper imports so the Referrals tab can continue through review.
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
- 2026-10-28T21:52:10.4453714+05:00 — Task claimed.
- 2026-10-28T22:04:03.3768690+05:00 — Change-request branch mismatch accepted: Conflict-resolution worktree fix/pr-476-conflicts produced commit 01296bc5d, verified as the live head of PR476 on feat/sdev-403-17-referrals-tab. Preserve the conflict worktree binding.
- 2026-10-28T22:04:05.7629523+05:00 — Memory refresh verified PR476 is open against dev with head 01296bc5dd8ccb87bd9ef725f824cc4c44a9801d, matching the clean local conflict worktree. The prior task summary records an approved push and 66 passing focused tests; those tests were not rerun during this refresh.
- 2026-10-28T17:07:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The Inbox gains a Referrals tab: the clinic's referral log beside the Tasks and Faxes tabs. Staff filter it, open one referral in full, see how far it has got on a step bar, and send a saved draft from here. The New referral button opens the dialog from part 15.

Review order

- Part 17/22 of SDEV-403. Umbrella: #403.
- Core (1) → API (2–5) → shared web parts (6–7) → Tasks tab (8–9) → Faxes tab (10–13) → Referrals tab (14–17) → filing (18–19) → patient chart (20) → remove the old pages (21–22).
- Base branch: `feat/sdev-403-16-referral-tasks` (#475).
- Read `referral-stepper.tsx` first, then `referrals-view.tsx`, then the Referrals hunks in `inbox-list.tsx`. Then `referral-stepper.dom.test.tsx`, `referrals-view.dom.test.tsx` and the new case in `inbox.dom.test.tsx`.

Review notes

- `referral-stepper.tsx` shows where a referral is as one bar of steps. A fax that didn't arrive stops it at Delivered. An unconfirmed fax reads Not confirmed. The newest resend wins, whatever its timestamp says.
- `ReferralRecordView` shows one referral in full. Part 20 reuses it in the patient's chart, so the two views can't drift.
- A referral in another of the reader's clinics offers the switch there. One found in none of them says it isn't in this clinic.
- A saved draft shows what goes out and its attachments, and sends from the record. A draft with the assistant's letter must be read and saved first. A draft that can't go says why in place of the button. A role that can't send faxes sees why, not a button that fails.
- Reception can't open the record view.
- The tab shows only for roles that can read referrals, as `access.referrals` says.
- New referral stays mounted once opened. An unconfirmed save keeps its retry key while closed, so reopening can't make a second referral.
- `record-parts.tsx` gains `FILING_LABELS`, which the record's fax list uses. Filing uses it too, from part 19.

Dedupe follow-up

Use the shared fax-status helpers and direct fax sender in the referral log; update its test mock.

Stack and merge order

- Merge parts 1–22 in order. Use a merge commit or rebase-and-merge for intermediate parts; do not squash them. Only part 22 may be squashed.
- Each part bases on the one before it. #403 stays open as the whole-diff review and is not merged.

<!-- engineering-memory:change-description:end -->
