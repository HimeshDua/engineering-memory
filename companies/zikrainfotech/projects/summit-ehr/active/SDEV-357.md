<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-357",
  "title": "Q/A Agent Chat",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-357-agent-chat-qa",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-357-agent-chat-qa",
  "claimId": "5dedfa5d-5b1b-4d2e-bfad-4f1de055f778",
  "startedAt": "2026-10-07T16:12:12.1624108+05:00",
  "updatedAt": "2026-10-07T17:17:24.5333908+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "QA bug hunt on the merged AI chat in dev; #82 is the kept umbrella review PR, other PRs are deps/tests/docs",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-357: Q/A Agent Chat

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
QA of the staff AI chat: an idle chat shows an error after a few minutes; hunt for similar bugs and report.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Aegra closes an idle thread event stream after 30 s (session.py _IDLE_GRACE_SECONDS); langgraph-sdk 1.11 treats each clean close as a failure and gives up after 5 reconnects with no data, so stream.error surfaces as 'Answer interrupted' about 3-4 minutes after the last run.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Fix idle-stream error in the client hook, not vendored Aegra: hide stream errors that arrive while no run and no history load is active; next submit clears the SDK error and reopens the stream.,Reconnect banner shows only while a run is active.
- Stop fix keeps per-thread submission tokens in memory; never cancels runs without this tab's token, so a colleague's run on a shared thread stays safe.,Reload support (sessionStorage token) deferred: it needs auth-provider sign-out cleanup changes.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Idle chat no longer shows Reconnecting every 30 s or Answer interrupted after ~4 min (use-aegra-chat.ts).
2. Stop cancels the first run of a new chat and a run revisited after a thread switch (use-agent-stop.ts, branch fix/sdev-357-agent-stop).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(staff)/ai/_hooks/use-aegra-chat.ts,apps/web/src/app/(staff)/ai/tests/use-aegra-chat.test.tsx
- apps/web/src/app/(staff)/ai/_hooks/use-agent-stop.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test use-aegra-chat + run-status: 33 pass; new idle test fails without the fix; tsc --noEmit apps/web clean; biome check on edited files clean.
- Stop fix: use-aegra-chat + use-agent-stop tests 37 pass; both new tests fail on old hooks; tsc apps/web and biome on edited files clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-07T16:12:12.1624108+05:00 — Task claimed.
- 2026-10-07T16:20:31.8674613+05:00 — Bug hunt done (read-only): idle-stream error confirmed in code; also found stop not cancelling on new or rejoined threads, double-Enter double thread, Give up no-op on unavailable link, retry re-asks answered question, stale thread list, gateway 401 to 404, minor history and banner bugs.,Handoff: report given to user; no code changed; awaiting choice of fixes.
- 2026-10-07T17:06:47.6316279+05:00 — Idle-stream fix committed b2c91e1e5 on fix/sdev-357-agent-chat-qa; not pushed; browser check on staging still owed.
- 2026-10-07T17:17:24.5333908+05:00 — Stop fix committed on fix/sdev-357-agent-stop (worktree .worktrees/sdev-357-agent-stop); not pushed; browser check owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
