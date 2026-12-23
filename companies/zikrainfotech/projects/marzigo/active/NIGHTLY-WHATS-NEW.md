<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "NIGHTLY-WHATS-NEW",
  "title": "Nightly e2e: What's new test fails when staging has no unreleased notes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/nightly-whats-new",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/nightly-whats-new",
  "claimId": "db57c7f0-731c-49d4-99b0-ae5361f2703e",
  "startedAt": "2026-12-23T14:47:37.9021111+05:00",
  "updatedAt": "2026-12-23T14:50:27.9595821+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or active task edits whats-new.e2e.ts, audit-step.e2e.ts or apps/web/vite.config.ts; earlier nightly tasks fixed other tests.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# NIGHTLY-WHATS-NEW: Nightly e2e: What's new test fails when staging has no unreleased notes

## Summary
<!-- engineering-memory:summary:start -->
The nightly browser run no longer fails when staging has no unreleased notes, and a broken release-notes step now fails the CI build instead of passing silently.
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
- 2026-12-23T14:47:37.9021111+05:00 — Task claimed.
- 2026-12-23T14:47:38.8608321+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T14:50:27.9595821+05:00 — Root cause: v0.2.104 commit had zero new notes, so staging hid the What's new row and the test treated that as an error. Fix committed locally, not pushed. Checks: tests and web typecheck, Biome, docs check; no e2e run yet. Next: push, draft PR, run nightly by hand on the branch.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
