<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "FEEDBACK-MODAL-UX",
  "title": "Share feedback modal UI and UX",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/feedback-modal-ux",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/feedback-modal",
  "claimId": "ff22411b-b3fa-4261-87d6-bbdd5d190697",
  "startedAt": "2026-12-15T15:04:26.5454576+05:00",
  "updatedAt": "2026-12-15T15:20:35.2203360+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# FEEDBACK-MODAL-UX: Share feedback modal UI and UX

## Summary
<!-- engineering-memory:summary:start -->
The feedback dialog now takes a screenshot by click, drop or paste with a preview, keeps Send off until there are words, and shows the report id to copy after sending.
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
- apps/web tsc clean; biome clean on 4 files,vitest report-dialog + report: 15 passed,e2e tests/shell/help-feedback.e2e.ts on a local cmo-app built from this branch: 5 passed, before and after rebase,reviewer subagent: 3 findings (paste with text, reset flash on close, focus after send) fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T15:04:26.5454576+05:00 — Task claimed.
- 2026-12-15T15:04:27.5343772+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T15:04:43.1103383+05:00 — Task resumed.
- 2026-12-15T15:20:35.2203360+05:00 — Commit 018e39501 on fix/feedback-modal-ux, rebased on origin/main; not pushed, no PR yet, waiting for Himesh
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
