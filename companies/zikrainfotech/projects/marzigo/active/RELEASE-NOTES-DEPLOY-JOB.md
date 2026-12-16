<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RELEASE-NOTES-DEPLOY-JOB",
  "title": "What's new repeats notes when a release's notes step fails after deploy",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/release-notes-deploy-job",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/release-notes-deploy-job",
  "claimId": "97611b4d-392f-461e-959f-a307052628bc",
  "startedAt": "2026-12-16T17:26:10.1958359+05:00",
  "updatedAt": "2026-12-16T17:29:13.8013742+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 773/599/537 are unrelated; earlier release-notes tasks are merged. This fixes which run counts as deployed.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# RELEASE-NOTES-DEPLOY-JOB: What's new repeats notes when a release's notes step fails after deploy

## Summary
<!-- engineering-memory:summary:start -->
What's new and the GitHub release list only the new release's changes, even when the previous release's notes job failed after it deployed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
What's new on production v0.2.98 (16 Dec) repeated the 75 notes of v0.2.97 (15 Dec) beside its own one note.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
scripts/release-notes.ts counted a release as deployed only when its whole Release run succeeded; v0.2.97 deployed but its later notes job failed, so v0.2.98 started its notes from v0.2.95.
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
- vitest packages/testing release-notes.test.ts: 15 passed,tsc packages/testing and apps/web clean; biome on the 3 changed code files clean,live: node scripts/release-notes.ts v0.2.98 --json gives 1 note (was 76),independent review (reviewer subagent, Sonnet): no findings; rollback fails the deploy job, so it is not counted
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T17:26:10.1958359+05:00 — Task claimed.
- 2026-12-16T17:26:11.0154939+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T17:29:13.8013742+05:00 — Committed e094f04ed on fix/release-notes-deploy-job, local only. Waiting for an OK to push and open a draft PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
