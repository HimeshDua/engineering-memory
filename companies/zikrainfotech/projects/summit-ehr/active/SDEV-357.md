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
  "updatedAt": "2026-10-07T16:20:31.8674613+05:00",
  "completedAt": null,
  "fixCount": 0,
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
- 2026-10-07T16:12:12.1624108+05:00 — Task claimed.
- 2026-10-07T16:20:31.8674613+05:00 — Bug hunt done (read-only): idle-stream error confirmed in code; also found stop not cancelling on new or rejoined threads, double-Enter double thread, Give up no-op on unavailable link, retry re-asks answered question, stale thread list, gateway 401 to 404, minor history and banner bugs.,Handoff: report given to user; no code changed; awaiting choice of fixes.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
