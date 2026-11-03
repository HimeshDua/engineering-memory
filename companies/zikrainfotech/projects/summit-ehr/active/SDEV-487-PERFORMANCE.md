<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-487-PERFORMANCE",
  "title": "Reduce Schedule loading and repeated requests",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-487-schedule-performance",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-487-performance",
  "claimId": "95471dee-2142-4eb9-bc0f-b7a07bcac872",
  "startedAt": "2026-11-03T22:16:05.1859948+05:00",
  "updatedAt": "2026-11-03T22:58:28.2337694+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "User authorized a separate performance follow-up after SDEV-487 merged at a4b85c636. The original record stays complete; only loading and caching are changed.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-487-PERFORMANCE: Reduce Schedule loading and repeated requests

## Summary
<!-- engineering-memory:summary:start -->
Reduce repeated Schedule requests and shorten independent server reads while preserving visit rules, UI, and clinic permissions.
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
- Keep List month boundaries unchanged. Share only matching ranges, settings, and patient labels; do not enlarge the initial read, add SQL mirrors, change indexes, or introduce server pagination.
- Use 30-second freshness for schedule and rebooking reads, retain the visible-today minute poll, and invalidate current plus prefetched visit ranges and dependent summaries after actions.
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
- Initial focused verification: 66 frontend cache/Calendar/List tests plus 33 API and rebooking tests passed with isolation. Scoped Biome passed twelve TypeScript files; whitespace clean. Baseline and initial optimized production builds passed.
- Production browser comparison first10seconds: settings requests 2 to1, Patient searches2 to1, calendar searches remain3 because month boundaries differ. To do13, All26 and other tab counts unchanged; first25 All row-order hash identical. These are request-count findings, not a measured row-render latency speedup.
- Independent Claude Opus5.5/high review identified an in-flight inactive Calendar query race after mutation, five-minute patient-cache eviction, and duplicate booking-triggered rebooking reads. Regression fixes in progress before commit.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-03T22:16:05.1859948+05:00 — Task claimed.
- 2026-11-03T22:41:21.8071001+05:00 — Follow-up to completed SDEV-487, based on merged dev a4b85c636. User approved production build and browser before/after measurements and default web port 3000. Original web container stopped and preserved; backend containers unchanged.
- 2026-11-03T22:41:22.8058393+05:00 — Production baseline first10seconds: settings twice, calendar search three times, patient search twice, needs-provider once; thirteen visible To do rows. Sanitized local evidence excludes identifiers and clinical fields. No row-render latency claim from navigation timings.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
