<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PORTAL-NEW-MESSAGE-SENT",
  "title": "Portal: phone New message shows Sent after the first conversation",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/portal-new-message-sent",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/portal-new-message-sent",
  "claimId": "cfdcc4f6-f99d-4855-964e-3ab06aa60035",
  "startedAt": "2026-11-20T16:05:16.2860027+05:00",
  "updatedAt": "2026-11-20T16:36:06.2971504+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Listed PRs are a release bump (986), guide video kit (977) and older unrelated work; none touch portal messages-page.tsx",
  "changeRequest": {
    "provider": "github",
    "id": "989",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/989",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/portal-new-message-sent",
    "title": "fix(portal): keep the Sent screen after a patient's first message on a phone",
    "updatedAt": "2026-11-20T11:35:44Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- 2026-11-20T16:36:06.2971504+05:00 — Pushed fix/portal-new-message-sent and opened PR 989 to dev.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
On a phone, a patient with no conversations yet now sees "Sent to your care team" after their first message. Before, the request went through but the New conversation dialog stayed open with an empty form, so the patient could think it failed and send again.

## What changed

- `MessagesPage` renders the New conversation dialog at one place for every page state: no messages yet, couldn't load, and the list. A small `withDialog()` helper wraps each branch in the same fragment, with the dialog as its second child.
- A phone-width test starts from an empty list, sends a first message, and expects the list to show it and the dialog to keep its Sent screen.
- A patch changeset for `@summit/web`.

## Review notes

- Root cause: the dialog sat inside `WholePage` on the empty page and at another tree position on the list page. After a send, the dialog awaits the `portal-threads` refetch before it sets `sent`. That refetch brings back the first thread, the page swaps branch, and React remounts the dialog. Its `sent` state is lost while `starting` stays true, so a fresh empty form shows.
- The dialog renders through a portal, so its place in the tree does not change the layout. Only its position for React matters.
- The "couldn't load your messages" page now carries the dialog too. A `?to=<provider>` link that lands there can open it, which it could not do before.
- Desktop is unchanged: from `sm` up the dialog closes and opens the new conversation, as before.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/enable-autofix?expires=1797766544&installation_model_id=432349&pr_number=989&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F989&signature=25b17fb1bde411e3904573ef8e22b2cb61dc825c210f2aec0d124547fa4b299e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/989?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
