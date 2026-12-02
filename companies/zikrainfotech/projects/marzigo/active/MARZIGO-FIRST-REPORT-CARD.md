<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FIRST-REPORT-CARD",
  "title": "Hide the first report card once the Library has moved on",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "home/first-report-card",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/first-report-card",
  "claimId": "6d66f988-c3b0-45b4-9cb6-b11a4ac5d95e",
  "startedAt": "2026-12-02T19:42:47.6305564+05:00",
  "updatedAt": "2026-12-02T19:46:32.5736532+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 535, 537, 555 are video skills, website edits and WordPress connect; none touch the first report",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-FIRST-REPORT-CARD: Hide the first report card once the Library has moved on

## Summary
<!-- engineering-memory:summary:start -->
Getting started stops showing the first report card once the Library holds newer items.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-02T19:42:47.6305564+05:00 — Task claimed.
- 2026-12-02T19:46:32.5736532+05:00 — Root cause: firstReportState returned ready for as long as the report item lived, so the Home card never went away.,Fix: firstReportOnHome hides ready and failed cards once another live Library item exists made after the run started; start brief unchanged (D857).,Checks: core first-report and review tests (76 pass), app first-report route tests (17 pass), core and app typecheck, Biome on changed files.,Committed 75887bb6 on home/first-report-card; not pushed, no PR.,Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\MARZIGO-FIRST-REPORT-CARD-before.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
