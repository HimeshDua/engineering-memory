<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MESSAGES-BASE",
  "title": "Comments and DMs: tables, off switches and the one-sender guard",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/messages-base",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/messages-base",
  "claimId": "0e440586-d37c-4425-bfef-e07cb84ce286",
  "startedAt": "2026-12-31T18:44:53.9666022+05:00",
  "updatedAt": "2026-12-31T23:31:28.5385429+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New work on comment and DM automations. PR 941 adds ad account tables and shares only the migration number and the table lists, which are renumbered at merge; no active task edits comment rules.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MESSAGES-BASE: Comments and DMs: tables, off switches and the one-sender guard

## Summary
<!-- engineering-memory:summary:start -->
Planned, not built: one comment can get a public reply and a DM, with higher send limits. Sami asked for it. It waits for Himesh's go.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Today one comment gets either a public reply or a DM, never both, and the send limits leave part of a busy post unanswered.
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
- 2026-12-31T18:44:53.9666022+05:00 — Task claimed.
- 2026-12-31T18:44:55.0625079+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T23:31:28.5385429+05:00 — No code on feat/messages-base yet. The build plan is in the main checkout, in .tmp/plans/2026-12-31-comments-build/plan.md.,The first fixes to automatic answers shipped on their own: PR 948, merged 2026-12-31, not released (record ANSWER-BUGS).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
