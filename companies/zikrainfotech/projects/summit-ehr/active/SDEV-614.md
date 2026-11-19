<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-614",
  "title": "Remove context section from patient chart messaging",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-614-chart-messages-context",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-614",
  "claimId": "b7fb677b-3f79-4c96-8c6f-3e6f933a510f",
  "startedAt": "2026-11-19T15:38:26.0777114+05:00",
  "updatedAt": "2026-11-19T15:41:52.6446197+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches chart messages, thread-context or conversation-row; matches are keyword-only",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-19T15:38:26.0777114+05:00 — Task claimed.
- 2026-11-19T15:40:56.5892888+05:00 — Before screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-614-before.png, SDEV-614-before-2.png
- 2026-11-19T15:41:52.6446197+05:00 — Committed 83b01c727 on fix/sdev-614-chart-messages-context; not pushed. Independent review skipped as the change is small; regression test covers the sort fix.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
