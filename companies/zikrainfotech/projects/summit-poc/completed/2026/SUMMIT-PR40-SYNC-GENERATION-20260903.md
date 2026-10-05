<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-PR40-SYNC-GENERATION-20260903",
  "title": "Stage Google review sync generations",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "memory/pr40-sync-generation-20260903",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\review-stack-04-google-sync\\.worktrees\\memory-pr40-sync-generation-20260903",
  "claimId": "71853d8d-8151-47ce-99d1-46e1d2bb0b30",
  "startedAt": "2026-09-03T14:37:45.6496345+05:00",
  "updatedAt": "2026-09-03T14:43:44.9580118+05:00",
  "completedAt": "2026-09-03T14:43:44.9580118+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Adopt and finish the existing uncommitted PR 40 rollback patch without modifying later stack branches.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-PR40-SYNC-GENERATION-20260903: Stage Google review sync generations

## Summary
<!-- engineering-memory:summary:start -->
Resolved PR 40 rollback feedback by staging Google Business Profile review generations and activating only after every page succeeds.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A failed later sync page could expose patched review content, and a failed multi-batch cleanup could expose a partially reconciled review set.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Page mutations wrote directly into the visible generation and cleanup completion was tracked by an action-local final-page flag rather than an atomic persisted activation boundary.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Cleanup failure is non-fatal after activation because inactive rows are no longer visible to feeds, exports, stories, tagging, or summaries.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added generation-specific indexes and internal activate and cleanup mutations; rollback now deletes only staged rows while preserving the previous active generation.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Committed and pushed review-stack-04-google-sync at dfc70522. Later branches 5 through 13 still require sequential restacking to inherit PR 40 latest history.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 137 focused tests passed across Google sync, connection, export, summary, reputation feed, and row-read suites. Touched-file Biome and git diff --check passed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-03T14:37:45.6496345+05:00 — Task claimed.
- 2026-09-03T14:43:38.1048396+05:00 — PR 40 pushed; GitHub Checks queued and Greptile review in progress at handoff.
- 2026-09-03T14:43:44.9580118+05:00 — Task closed as completed: Generation-staging fix committed and pushed to PR 40; downstream restack remains a separate ordered operation.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Write fetched pages into a new syncedAt generation, atomically activate it after pagination completes, filter every consumer to the active generation, and clean inactive generations after activation.
<!-- engineering-memory:change-description:end -->
