<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PORTAL-NEW-MESSAGE-SENT",
  "title": "Portal: phone New message shows Sent after the first conversation",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/portal-new-message-sent",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/portal-new-message-sent",
  "claimId": "cfdcc4f6-f99d-4855-964e-3ab06aa60035",
  "startedAt": "2026-11-20T16:05:16.2860027+05:00",
  "updatedAt": "2026-11-20T16:09:09.7463563+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Listed PRs are a release bump (986), guide video kit (977) and older unrelated work; none touch portal messages-page.tsx",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PORTAL-NEW-MESSAGE-SENT: Portal: phone New message shows Sent after the first conversation

## Summary
<!-- engineering-memory:summary:start -->
On a phone, a patient's first portal message now shows the Sent to your care team screen instead of an empty New conversation form.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Phone width, no conversations yet: New message, Send succeeds, but the dialog stays open with an empty form and no Sent confirmation, so patients may send twice.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
MessagesPage rendered NewThreadDialog inside WholePage in the empty-list branch and at another tree position in the list branch; the post-send threads refetch switched branch, React remounted the dialog and dropped its sent state while starting stayed true.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-20T16:05:16.2860027+05:00 — Task claimed.
- 2026-11-20T16:09:09.7463563+05:00 — Committed e1a5982a8 on fix/portal-new-message-sent (from dev). Not pushed; no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
