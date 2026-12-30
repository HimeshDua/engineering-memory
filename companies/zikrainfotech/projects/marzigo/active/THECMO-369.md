<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-369",
  "title": "Show every place Marzigo is connected",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-369-where-you-use-marzigo",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-369",
  "claimId": "cb519120-cbdb-4ce1-a7cc-3e68f85f7d8b",
  "startedAt": "2026-12-30T19:58:32.4859300+05:00",
  "updatedAt": "2026-12-30T20:12:53.5110062+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only. THECMO-364 stored the last used date and this reuses it; PR 927 (THECMO-361) changes connection billing and account pages, whose files this task avoids. No other task builds the AI app list on the Connections page.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-369: Show every place Marzigo is connected

## Summary
<!-- engineering-memory:summary:start -->
Owners see on Connections which AI apps and API keys use Marzigo, who on the team uses them and when each was last used in this business.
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
- 2026-12-30T19:58:32.4859300+05:00 — Task claimed.
- 2026-12-30T19:58:35.0996497+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T19:59:19.9073005+05:00 — Planning, no code yet. Asked by Sami (point 12 of the product fixes, 28 December 2026). The plan is with Himesh for a yes.
- 2026-12-30T20:12:08.7639476+05:00 — Built locally: Where you use Marzigo card, team list route limited to one business, shared AI app list, tests and notes (D1458). Not pushed.,Independent Codex review (deep, read-only) found five real issues: a type error, cached team rows after a role change, a row limit before the live check, stale reads after removing a person, release note wording. All fixed.,No tests, typecheck or lint have run; they run in GitHub CI after the push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
