<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-580",
  "title": "Task marked Done comes back after a reload",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-580-done-survives-reload",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-580",
  "claimId": "99458432-7c64-497d-b2d2-98be4630de85",
  "startedAt": "2026-11-17T17:39:59.4038527+05:00",
  "updatedAt": "2026-11-17T16:57:05Z",
  "completedAt": "2026-11-17T16:57:05Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 804, 842, 857, 860 touch no undo-window, work-actions or fax-detail files; historical records are closed inbox work",
  "changeRequest": {
    "provider": "github",
    "id": "874",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/874",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-580-done-survives-reload",
    "title": "SDEV-580: A task marked Done stays done when the page reloads",
    "updatedAt": "2026-11-17T16:57:09Z",
    "mergedAt": "2026-11-17T16:57:05Z",
    "closedAt": "2026-11-17T16:57:06Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-580: Task marked Done comes back after a reload

## Summary
<!-- engineering-memory:summary:start -->
A task marked Done, or a fax discarded, is now saved even if the page reloads or closes during the 10-second Undo window.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Done and Discard fax wait 10 s for Undo before saving; a reload or tab close in that window dropped the save, so the task came back not done.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
holdForUndo saved only on its timer or on React unmount; a reload or close runs neither.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Save on pagehide and warn on beforeunload inside holdForUndo, so Done and Discard fax both get it and Stay keeps Undo.
- Rejected save-now-then-reopen: Done can release a held result or mark a referral sent, which a reopen cannot undo.
- Fax files left untouched (other owner); fax inherits the fix through the shared helper.
- Save starts on beforeunload, not pagehide: the leave prompt pauses the page, so only a write already sent survives; Stay no longer keeps Undo.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fax workspace's duplicate leave warning removed; holdForUndo owns it, with returnValue for older browsers.
2. On leave, held Dones skip the write queue unless their own task has a change queued, so several held Dones are all sent.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(staff)/inbox/_lib/undo-window.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- undo-window, inbox and file-fax tests pass (78); new inbox test fails without the fix; biome check and web tsc clean.
- 82 tests pass across undo-window, inbox and file-fax files; new tests failed before their fixes; biome and web tsc clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T17:39:59.4038527+05:00 — Task claimed.
- 2026-11-17T17:50:09.0319677+05:00 — Codex review (sol/medium) found a real issue twice: pagehide-only save can be cut off, and the prompt pauses async steps; fixed by starting on beforeunload and testing the write is sent within microtasks.
- 2026-11-17T17:50:12.9050887+05:00 — Known gap: Done that needs a read first (call-patient, send-referral), waits behind another write, or needs a token refresh can still be cut off if the reader picks Leave.
- 2026-11-17T17:50:18.1720533+05:00 — Committed on fix/sdev-580-done-survives-reload; not pushed, waiting for approval.
- 2026-11-17T18:03:19.0073666+05:00 — Astra/high reviews: found several-held-Dones queue gap, then same-task race and dropped returnValue; all fixed; final recheck APPROVE.
- 2026-11-17T18:03:28.0161363+05:00 — 4 local commits on fix/sdev-580-done-survives-reload; not pushed; Himesh reviews before push.
- 2026-11-17T19:38:16.6955619+05:00 — PR 874 opened against dev; lint, typecheck and combined tests pass locally; CI pending.
- 2026-11-17T21:09:29.9182801+05:00 — PR 874 review fixes: held saves on page leave sent with keepalive within a shared 60 KB budget (lib/page-leaving.ts); failed refresh no longer rejects the write queue. Codex Sol review found 2 real issues (shared quota, Request inputs), both fixed.,PR 875 CI fix: Countdown moved from components/ui (shadcn provenance rule) to components/universal/feedback.
- 2026-11-17T16:57:05Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Marking a task Done, or discarding a fax, waits 10 seconds so Undo can take it back. A reload or a closed tab in those 10 seconds used to drop the save, so the task came back not done. Now the save starts as soon as the page means to go, and the browser asks the reader to stay while it is sent.

## What changed

- `holdForUndo` (`inbox/_lib/undo-window.ts`) starts its write on `beforeunload` and asks the browser to keep the page (the "Leave site?" prompt). `pagehide` is the fallback for pages that go without asking, such as a closed phone tab.
- Done and Discard fax both get this from the shared helper. The fax workspace's own leave warning is removed, because the helper now gives the same one over the same window.
- On leave, a held Done skips the Inbox write queue, so several held Dones are all sent. A Done whose own task still has a change on its way waits for it, so the two never carry the same version.

## Review notes

- Why `beforeunload` and not `pagehide` alone: the leave prompt pauses the page, so only a write already sent survives. With a fresh sign-in token, a plain Done reaches its request before the prompt opens, and a test pins that.
- Trade-off: pressing Stay on the prompt no longer keeps Undo, because the save has already started.
- Known limit: no page code can promise delivery once the reader picks Leave. A Done that reads first (Call patient, Send referral) or needs a token refresh can still be cut off. The full fix is a server-side delayed command, which is a design decision outside this PR.
- Rejected: saving at once and making Undo reopen the task. Done can release a held lab result or mark a referral sent, which a reopen cannot take back.
- The fax workspace is owned by another engineer. The change there is only the removed duplicate warning and one split test.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797518261&installation_model_id=432349&pr_number=874&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F874&signature=61f138c3b182a2176bf60ff0fa7c62b09d18fb38b23cc0cda5646c77fe72772c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/874?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
