<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403-DEDUPE",
  "title": "Deduplicate fax and referral stack helpers",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "refactor/sdev-403-dedupe",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-403-dedupe",
  "claimId": "8cc52074-f23b-4daf-9354-cd2536d6cbb1",
  "startedAt": "2026-10-27T14:37:29.1396115+05:00",
  "updatedAt": "2026-10-27T14:47:59.5862136+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "User explicitly requested dedupe of PRs 457-469 and 473-481. This follow-up starts at the verified stack tip and preserves all existing branches and worktrees.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-403-DEDUPE: Deduplicate fax and referral stack helpers

## Summary
<!-- engineering-memory:summary:start -->
Fax filing, replacement pages, sends and uploads now reuse shared document normalization, content types and retry keys without changing behavior.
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
- Inspected the final combined SDEV-403 stack at 18178b7b02faba01e9ea1c7e89fbd4647236cb22 and preserved all 22 existing PR branches.
- Consolidated three proven duplicate paths; retained distinct display rules and kept all existing test coverage.
- Deferred divergent referral-letter authorship and missing-version policies because consolidation would change behavior. Deferred shared attachment and patient-document file moves under the no-removal instruction.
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
- Initial tests could not load missing dependencies. Pinned lockfile installation with lifecycle scripts disabled resolved this; the restored baseline passed 80 targeted tests.
- Final targeted run passed 134 tests across eight files. Biome passed all eight changed files and diff whitespace checks passed. No typecheck, build, server, browser or full suite ran.
- Independent read-only Claude Sonnet 5.5 medium review found no actionable issues. Its unexecuted test concerns were covered by the successful final run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-27T14:37:29.1396115+05:00 — Task claimed.
- 2026-10-27T14:43:37.0925674+05:00 — Local feature branch prepared for review; no product push or PR creation authorized. No visible product changes or screenshots required.
- 2026-10-27T14:47:59.5862136+05:00 — Task resumed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
