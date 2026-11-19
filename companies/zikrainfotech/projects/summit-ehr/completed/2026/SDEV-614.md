<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-614",
  "title": "Remove context section from patient chart messaging",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-614-chart-messages-context",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-614",
  "claimId": "b7fb677b-3f79-4c96-8c6f-3e6f933a510f",
  "startedAt": "2026-11-19T15:38:26.0777114+05:00",
  "updatedAt": "2026-11-19T11:30:03Z",
  "completedAt": "2026-11-19T11:30:03Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches chart messages, thread-context or conversation-row; matches are keyword-only",
  "changeRequest": {
    "provider": "github",
    "id": "956",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/956",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-614-chart-messages-context",
    "title": "fix(chart): drop the reply context beside chart messages, and stop a picked thread jumping (SDEV-614)",
    "updatedAt": "2026-11-19T11:30:05Z",
    "mergedAt": "2026-11-19T11:30:03Z",
    "closedAt": "2026-11-19T11:30:03Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-614: Remove context section from patient chart messaging

## Summary
<!-- engineering-memory:summary:start -->
Chart Messages no longer shows the mostly empty reply context card, and picking a thread no longer makes it jump up the list.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Chart Messages showed a Context for the reply card the Inbox does not have. Picking a thread that waited on no one moved it into the reply-needed group at its time slot, so rows jumped to odd places.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The chart view passed the picked threadId to sortThreads as held, which ranks held threads with unread and owed ones. The Inbox only holds a thread that was unread when picked.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Removed the context card, strip and inline parts, the context prop on PortalConversationPanel, and the unused thread-context files and tests (user approved the delete).
2. 2. The chart view holds a picked thread only if it was unread or owed when picked, as the Inbox does.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test chart-messages, inbox messages-view, conversation: 47 pass; the new order test fails on the old code.
- tsc -p apps/web --noEmit clean; biome check on changed files clean; biome lint apps/web/src no errors.
- Browser check on :3002 side web vs :3000 dev, Northstar patient: before, picking the bottom waiting thread moved it to the top and the context card showed; after, it kept its place and no card.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-19T15:38:26.0777114+05:00 — Task claimed.
- 2026-11-19T15:40:56.5892888+05:00 — Before screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-614-before.png, SDEV-614-before-2.png
- 2026-11-19T15:41:52.6446197+05:00 — Committed 83b01c727 on fix/sdev-614-chart-messages-context; not pushed. Independent review skipped as the change is small; regression test covers the sort fix.
- 2026-11-19T16:25:09.9749360+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-614-after.png, SDEV-614-after-2.png (dark), SDEV-614-before-3.png (same view on dev). Added to PR 956.
- 2026-11-19T11:30:03Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
In a patient's chart, Messages no longer shows the "Context for the reply" card beside a conversation. Picking a thread in the list no longer moves it to an odd place.

## Screenshots

Same patient and view. Before is `dev` on the shared stack; after is this branch. In both, the bottom thread ("Personal Msg!", waiting on the patient) was picked.

**Before:** the picked thread jumps to the top, and the context card sits on the right.

<img width="1920" alt="Before: picked thread jumps to the top, context card on the right" src="https://github.com/user-attachments/assets/f0f1e73e-4b9d-452d-9a95-cafe9e75f804" />

**After:** the picked thread stays where it was, and the conversation takes the full width.

<img width="1920" alt="After, light: picked thread keeps its place, no context card" src="https://github.com/user-attachments/assets/f2004d4a-98a3-457d-bfb2-b6f04ad8c847" />

<img width="1920" alt="After, dark" src="https://github.com/user-attachments/assets/c0d81a53-33d7-47dc-a542-b58aabe9ae5c" />

Photos show as file cards in the after shots because the branch preview could not load stored files. That is not part of this change.

## What changed

- **Context section removed.** The card beside the conversation, the collapsed "Context" strip on medium widths and the inline version on narrow widths are gone. The Inbox never had this section, so the chart and the Inbox now show the same conversation panel. The `context` prop on `PortalConversationPanel` and the `thread-context` files and tests that nothing uses any more are deleted.
- **Picked thread keeps its place.** The chart passed the picked thread to `sortThreads` as `held`. That ranks it with the unread and reply-needed threads. A thread that was "Waiting on" the patient jumped into that group at the slot its time gave it: to the top for the newest, below the reply-needed rows for an old one. The chart now holds a picked thread only if it was unread or owed a reply when picked. The Inbox already works this way.

## Review notes

- `sortThreads` itself is unchanged. The fix is in what the chart passes to it, so the Inbox is not affected.
- A thread opened from a link (not picked in the list) is not held. If it was unread, it can move down once it is read. The Inbox does the same.
- A new test checks that picking a thread nobody is waiting on keeps the list order. It fails on the old code.

SDEV-614

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/enable-autofix?expires=1797677906&installation_model_id=432349&pr_number=956&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F956&signature=b8e4fdc95417c8fb80a890367648dc5f1668fd3d4af1de00465a0824e881d401"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/956?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
