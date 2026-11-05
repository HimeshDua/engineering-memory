<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SCHEDULING-REFUSAL-REASONS",
  "title": "Show why a scheduling read was refused",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/scheduling-refusal-reasons",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/scheduling-refusal-reasons",
  "claimId": "b80e23fa-ccbd-423d-81d3-bca5a05c4608",
  "startedAt": "2026-11-04T22:31:05.1197922+05:00",
  "updatedAt": "2026-11-05T13:51:44Z",
  "completedAt": "2026-11-05T13:51:44Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: no open PR edits these error-message files, and this changes only refusal wording",
  "changeRequest": {
    "provider": "github",
    "id": "600",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/600",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/scheduling-refusal-reasons",
    "title": "fix(scheduling): say why a refused times search was refused",
    "updatedAt": "2026-11-05T13:51:47Z",
    "mergedAt": "2026-11-05T13:51:44Z",
    "closedAt": "2026-11-05T13:51:44Z"
  }
}
engineering-memory:metadata:end -->

# SCHEDULING-REFUSAL-REASONS: Show why a scheduling read was refused

## Summary
<!-- engineering-memory:summary:start -->
Staff now see the reason the API gives when a scheduling read is refused, instead of one generic line.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The booking dialog showed a generic refusal for every unlisted 409 on a times search, so staff could not tell why open times failed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
schedulingMessage dropped the API userMessage on reads. The trigger was make seed resetting the seeded support-staff account while its provider role and schedule stayed, so the dialog offered someone the API refused.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Correction to the claim overlap reason: open PRs do touch nearby files. #578 rewrites the provider check next to the API wording change and edits both test files, #596 edits an unrelated part of booking-shared.ts. transport.ts is untouched by both.
- Kept the catalog filter out of scope: the request was wording, and hiding non-providers is a behaviour change.
- Dropped the API not-a-provider message: a Team role change turns off the provider role and schedule in the same save, so production does not reach that state. This also removes the added conflict with PR 578. Earlier note that real clinics could hit it was wrong.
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
- Ran foundation.test.ts (17 pass) and booking-access.test.ts (4 pass), both failing first. tsc clean for apps/api and apps/web. biome lint and format clean on the 4 files. biome check reports an existing import-order error in booking-shared.ts, not touched here. No browser check, no independent review.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-04T22:31:05.1197922+05:00 — Task claimed.
- 2026-11-04T22:35:08.1968176+05:00 — Opened PR 600 against dev. My change adds a conflict to PR 578 in booking-shared.ts and booking-access.test.ts.
- 2026-11-04T22:35:18.6417218+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\scheduling-refusal-reasons-before.png
- 2026-11-05T13:51:44Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Staff now see why open times can't load. Before, any refused search showed the same generic line, even when the API had written the reason for them.

## Before

<img width="1221" height="736" alt="image" src="https://github.com/user-attachments/assets/1a445b68-7098-4a58-b0a1-beaf8b5606c4" />

## After

The same spot shows the API's reason. For a provider with no booking setup, staff see: "This provider isn't set up for booking yet. A clinic admin can finish it in Scheduling settings."

A clinic whose scheduling isn't set up also gets its own message, which points to Scheduling settings. The generic line stays for refusals where the API sent no words for the reader.

## What changed

- `schedulingMessage` shows `userMessage` on a refused read. This covers the times search and other scheduling reads.

## Review notes

- Patients see no new wording. The public booking client doesn't pass `userMessage`.
- Writes are unchanged. They already show the API's words.
- The Retry link still appears beside a refusal. It helps once an admin has fixed the setup, so I left it.

<!-- engineering-memory:change-description:end -->
