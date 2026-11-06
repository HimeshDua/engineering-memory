<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-520",
  "title": "Remove animated grid texture from sign-in page",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-520-remove-auth-grid-texture",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-520",
  "claimId": "71d1521c-def7-4697-9e19-6038530108bb",
  "startedAt": "2026-11-06T19:56:08.6925627+05:00",
  "updatedAt": "2026-11-06T19:59:47.0978941+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: open PRs 393/441/489/524/620 are umbrella or unrelated edits and none touch auth-pixel-field; historical auth tasks are merged",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-520: Remove animated grid texture from sign-in page

## Summary
<!-- engineering-memory:summary:start -->
The sign-in and other auth pages no longer show the faint animated field of squares behind the form and on the brand stage.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A field of twinkling squares (added in SDEV-473) was drawn behind the sign-in form and over the brand stage; the team found it distracting and wants it gone from auth pages and any other page that has it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
AuthPixelField was mounted in AuthLayout (form side) and AuthStage (stage), so every auth page that uses AuthLayout showed it; no other page mounts it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Deleted AuthPixelField and its .auth-pixels CSS and removed relative isolate from the form column, which commit 9733adde2 added only for it.
- Kept the stage WebGL colour field, its Pause button and auth-motion.ts (the pause choice is still used); the shader's static dither grain is not a grid and stays to avoid banding.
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
- 2026-11-06T19:56:08.6925627+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
