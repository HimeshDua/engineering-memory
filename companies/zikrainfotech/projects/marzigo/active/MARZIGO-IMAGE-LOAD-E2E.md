<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-IMAGE-LOAD-E2E",
  "title": "Image load e2e checks poll until the picture loads",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/e2e-image-load-wait",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/fix-e2e-image-load-wait",
  "claimId": "e07087f5-b452-438b-b98c-9295430c51a6",
  "startedAt": "2026-12-04T02:12:58.2795796+05:00",
  "updatedAt": "2026-12-04T02:17:05.5974376+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Possible matches are other open PRs and the empty placeholder branch fix/e2e-image-load-poll from this task; no open PR changes the image load checks",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-IMAGE-LOAD-E2E: Image load e2e checks poll until the picture loads

## Summary
<!-- engineering-memory:summary:start -->
Image e2e checks now wait for the picture to load, so a slow Preview no longer fails the brand kit test.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
brand-kit.e2e.ts checked logo and icon naturalWidth once right after toBeVisible; PR 587 run 47163249604 failed at line 175 when the image was visible but not loaded.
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
- 2026-12-04T02:12:58.2795796+05:00 — Task claimed.
- 2026-12-04T02:17:05.5974376+05:00 — Replaced the one-shot checks in brand-kit.e2e.ts (logo, icon) and file-link.e2e.ts (PNG read link) with expect.poll, 15 s, 250 ms, with a message.,Left full-logo.e2e.ts (in-page retry loop with src reset), landing.e2e.ts (awaits decode) and uploads.e2e.ts (already polls) unchanged.,Checks: Biome on both files clean; tsc -p tests has no errors in the changed files; e2e run of both files against the local stack on :8787 (perf-speed-sprint worktree): file-link 3/3 pass, brand-kit 3/3 pass on second run after a blank first page load.,Commit 1c7d0626 on fix/e2e-image-load-wait in the unruffled-goldwasser worktree; not pushed, no PR yet. Planned worktree fix-e2e-image-load-wait is empty and detached; awaiting OK to remove it and rebind.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
