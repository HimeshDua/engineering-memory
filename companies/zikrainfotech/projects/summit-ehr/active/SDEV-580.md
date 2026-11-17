<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-580",
  "title": "Task marked Done comes back after a reload",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-580-done-survives-reload",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-580",
  "claimId": "99458432-7c64-497d-b2d2-98be4630de85",
  "startedAt": "2026-11-17T17:39:59.4038527+05:00",
  "updatedAt": "2026-11-17T18:03:28.0161363+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 804, 842, 857, 860 touch no undo-window, work-actions or fax-detail files; historical records are closed inbox work",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
