<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RELEASE-HEALTH-RETRY",
  "title": "Release soak retries a health check that missed the new version",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/release-health-retry",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/release-health-retry",
  "claimId": "ac5a9441-af6f-48f0-9314-ed1a1d88b9d0",
  "startedAt": "2026-12-15T20:07:48.8379454+05:00",
  "updatedAt": "2026-12-15T15:16:42Z",
  "completedAt": "2026-12-15T15:16:42Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "All matches are completed tasks; LAUNCH-OPS-ALERTS added the deep check (merged). This fixes its soak: v0.2.96 rolled back on a 404 from the old version",
  "changeRequest": {
    "provider": "github",
    "id": "763",
    "url": "https://github.com/marzigo/marzigo/pull/763",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/release-health-retry",
    "title": "Release soak: ask again when the old version answers the deep check (D1191)",
    "updatedAt": "2026-12-15T15:16:47Z",
    "mergedAt": "2026-12-15T15:16:42Z",
    "closedAt": "2026-12-15T15:16:42Z"
  }
}
engineering-memory:metadata:end -->

# RELEASE-HEALTH-RETRY: Release soak retries a health check that missed the new version

## Summary
<!-- engineering-memory:summary:start -->
Releases no longer roll back when a Cloudflare location sends a soak health check to the old version; an unhealthy new version still rolls back.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
v0.2.96 soak: a location ignored the version override, the check reached v0.2.95 which has no /health/deep, got 404, and the script treated any non-new reply as a failure.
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
- bash -n on gradual-deploy.sh,Local stub run: 404 twice then pass deploys; 404 forever rolls back; 503 from new rolls back
- PR 763 CI all green: check job, Preview, e2e 3 of 3, MCP Inspector
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T20:07:48.8379454+05:00 — Task claimed.
- 2026-12-15T20:07:49.8062584+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T20:16:29.5231355+05:00 — PR 763 merged on owner approval; next: v0.2.97 tag proves the soak fix
- 2026-12-15T15:16:42Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
The v0.2.96 release rolled back although the new version was healthy. During the 10 percent soak, a Cloudflare location still ignored the version override and sent a pinned deep check to v0.2.95. That version has no `/health/deep`, so it answered 404, and the script rolled back.

`scripts/gradual-deploy.sh` now sorts each pinned check three ways:
- **The new version answers 200:** pass.
- **The new version answers anything else:** fail and roll back, as before.
- **Another version answers (no `version`, or a different one):** ask again, up to 4 times in a row, 3 seconds apart. It never counts as a pass. A fifth miss in a row rolls back, so a new version that never answers still rolls back.

The soak summary now says how many replies were asked again. The runbook and D1191 say the same.

No release note: nothing visible changed.

## How to test
Ran the script locally with a stub Wrangler and a fake `/health/deep` server:
- Pass, then 404 from the old version twice, then pass: deploys to 100 percent (exit 0, "2 replies from another version asked again").
- Old version answers 404 every time: rolls back (exit 1).
- New version answers 503: rolls back at once (exit 1).

The real proof is the next release tag after this merges (v0.2.97).

## Follow-ups
- The "Delete the pull request's Previews" job fails on every PR (`pnpm` not found in `setup-node`). Task INFRA-PREVIEW-NODE, branch `fix/preview-cleanup-node`, has no PR yet.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/763?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
