<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-246",
  "title": "Small edits in big website files",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-246-big-file-edits",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-246",
  "claimId": "da2bf4a3-1b13-4611-8947-a33435f8e31f",
  "startedAt": "2026-12-31T19:47:57.2382897+05:00",
  "updatedAt": "2026-12-31T19:52:39.8252242+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 is a November branch on the same files and does not change the file size limit, search of big files or the values helper. PRs 599, 928, 929 and 941 touch no website editing code. THECMO-375 and 379 are merged.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-246: Small edits in big website files

## Summary
<!-- engineering-memory:summary:start -->
Being built, not live: an owner's AI will be able to change a few lines in a website file of up to 1 MB, so new blog posts that need a line in a big file can be published. Today files over 200 KB are refused.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Reported from production on 2026-12-14 by a customer's AI: site.write refused a large blog data file, so each new scheduled post was blocked. Search also skips files over the limit without saying so.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
FILE_MAX_BYTES in packages/core/src/site/text.ts is 200,000 bytes, set with the first website tools (D778) with no reason recorded. Edits refuse larger files, and isTextSource leaves them out of search.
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
- 2026-12-31T19:47:57.2382897+05:00 — Task claimed.
- 2026-12-31T19:48:00.5710448+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T19:52:39.8252242+05:00 — Himesh Dua took the ticket on 2026-12-31. Plan: one 1 MB limit for edits and search, a refusal above it that names the size, and a faster value helper.,Open point: the size of the reported file is not known. If it is over 1 MB, this fix does not solve the report.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
