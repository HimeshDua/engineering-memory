<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-388",
  "title": "Remove this line from AI Conversation",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-388-remove-composer-small-print",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-388",
  "claimId": "85398a27-4194-4a3d-934f-6210eb59cea9",
  "startedAt": "2026-10-12T18:57:26.8260122+05:00",
  "updatedAt": "2026-10-12T15:04:47Z",
  "completedAt": "2026-10-12T15:04:47Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Possible/historical matches are other AI chat and settings work; this only removes the composer small print",
  "changeRequest": {
    "provider": "github",
    "id": "305",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/305",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-388-remove-composer-small-print",
    "title": "fix(web): remove the small print under the AI chat composer (SDEV-388)",
    "updatedAt": "2026-10-12T15:04:50Z",
    "mergedAt": "2026-10-12T15:04:47Z",
    "closedAt": "2026-10-12T15:04:47Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-388: Remove this line from AI Conversation

## Summary
<!-- engineering-memory:summary:start -->
The AI chat composer no longer shows the privacy and patient-identifier small print under the input.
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
- chat-ui test 31 pass; tsc clean; biome clean on edited files; make rebuild-web healthy.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-12T18:57:26.8260122+05:00 — Task claimed.
- 2026-10-12T18:59:59.4123476+05:00 — Removed composerSmallPrint and the visibility prop; notice and reconnect message kept; tests updated; PR 305 opened against dev.
- 2026-10-12T19:03:04.9977621+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-388-after.png
- 2026-10-12T15:04:47Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording: Removed "Private until you share it. Do not paste patient identifiers."

<img width="1919" height="1023" alt="image" src="https://github.com/user-attachments/assets/55608856-f363-4773-9e77-35451620c7d5" />

Claude's Wording: 

## Blueprint milestone

SDEV-388: remove the small print under the AI chat composer.

- The line "Private until you share it. Do not paste patient identifiers." no longer shows on the new-chat screen.
- The same line in an open conversation ("Private to you. …" / "Shared with the clinic. …") is removed too. The header's visibility control already says who can read the conversation.
- The composer still shows its notice when sending is closed (no clinic selected, history reconnecting).
- `ChatComposer` loses its now-unused `visibility` prop.



<!-- engineering-memory:change-description:end -->
