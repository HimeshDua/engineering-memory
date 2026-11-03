<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-487-PERFORMANCE",
  "title": "Reduce Schedule loading and repeated requests",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-487-schedule-performance",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-487-performance",
  "claimId": "95471dee-2142-4eb9-bc0f-b7a07bcac872",
  "startedAt": "2026-11-03T22:16:05.1859948+05:00",
  "updatedAt": "2026-11-03T23:14:38.5583443+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "User authorized a separate performance follow-up after SDEV-487 merged at a4b85c636. The original record stays complete; only loading and caching are changed.",
  "changeRequest": {
    "provider": "github",
    "id": "580",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/580",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-487-schedule-performance",
    "title": "perf(schedule): reuse reads and parallelize visit enrichment",
    "updatedAt": "2026-11-03T18:13:35Z",
    "mergedAt": null,
    "closedAt": null
  }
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
1. Shared identity-scoped Schedule queries reuse settings, matching intervals, and patient labels/phones. Normalized UTC keys preserve clinic time-zone equivalence and provider isolation.
2. Thirty-second schedule/rebooking freshness avoids repeat focus and layout reads. Mutation invalidation refreshes active data and marks inactive neighboring ranges stale, including dependent rebooking and review reads.
3. Independent encounter, paperwork, and eligibility reads run concurrently with the same required-read failures, optional eligibility failure, and public exclusions.
4. A per-scope mutation revision prevents an old pending Calendar answer from replacing post-action data. Patient cache lifetime follows authenticated client cleanup; dependent counts do not delay appointment refresh; booking triggers one rebooking refresh.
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
- Final targeted run: 105 tests across ten files and 404 assertions passed. Scoped Biome passed twelve TypeScript files; whitespace clean. One pre-existing timing-sensitive test failed under concurrent build contention, then passed alone and in the full targeted set after compilation. No timeout or assertion weakened.
- Final production build passed after correcting a test-only unsafe array lookup. Browser reconfirmed settings2 to1, patientlookups2 to1, unchanged calendar3, matching13 To do rows and25 All rows with identical order hash and tab counts. Calendar/List switching passed; container source matched all ten changed frontend files.
- Independent Claude Opus5.5/high review found three actionable issues, all fixed with regressions. Follow-up review accepted the fixes with no blocking issues. Optional Calendar action reload sequencing remains unchanged; no latency speedup is claimed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-03T22:16:05.1859948+05:00 — Task claimed.
- 2026-11-03T22:41:21.8071001+05:00 — Follow-up to completed SDEV-487, based on merged dev a4b85c636. User approved production build and browser before/after measurements and default web port 3000. Original web container stopped and preserved; backend containers unchanged.
- 2026-11-03T22:41:22.8058393+05:00 — Production baseline first10seconds: settings twice, calendar search three times, patient search twice, needs-provider once; thirteen visible To do rows. Sanitized local evidence excludes identifiers and clinical fields. No row-render latency claim from navigation timings.
- 2026-11-03T23:14:38.5583443+05:00 — Pushed commit91b6df9c2 and opened https://github.com/Summit-EHR/summit-ehr/pull/580 against dev. PR is open and ready, CI initially in progress. Production web preview serves localhost:3000; shared backend containers remain unchanged. Sanitized results archived privately as artifact7a2064d7f4f52b48f80caffbebcd7d0ddf5c3bde6d650fe56868707d6884e964. Paging, rebooking batching, and database tuning remain follow-ups.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The Schedule List and hidden Calendar repeated settings and patient reads. Staff visit enrichment also waited for independent reads in sequence.

## Scope

- Share settings, patient labels and phones, and matching date-range reads through the identity-scoped QueryClient.
- Reuse recent schedule and rebooking answers for 30 seconds. Keep today's minute poll and invalidate affected ranges and summaries after actions.
- Prevent an older in-flight Calendar answer from replacing a post-action result. Keep patient labels through temporary lookup failures and avoid duplicate rebooking refreshes.
- Run encounter, paperwork, and eligibility reads concurrently. Preserve public-patient exclusions and required versus optional read failures.

## Tradeoffs

Each layout keeps its existing date boundaries, filters, counts, order, and presentation. Default-month calendar searches remain unchanged. Server pagination, per-patient rebooking batching, and database tuning remain follow-ups.

## Blast Radius

This changes Schedule loading and cache refreshes. Keys separate identities, clinics, providers, time zones, and intervals. The cache clears with the authenticated client. No new dependencies, database changes, or API contracts.

## Verification

- 105 targeted tests across ten files passed, including gated concurrency, pending-read races, patient-cache retention, scoped invalidation, and booking refresh regressions.
- Scoped Biome check passed for twelve TypeScript files. Whitespace checks passed.
- Production web build passed. Browser checks on local synthetic data confirmed settings requests fell from 2 to 1 and patient searches from 2 to 1 during the first ten seconds. Calendar searches remained at 3. Tab counts and the first 25 All rows retained the same order.
- Calendar/List switching passed in the production browser. The running container matches all ten changed frontend source files.
- Independent Claude Opus 5.5 review findings were fixed. A narrow follow-up review found no blocking issues.

Request counts were measured; no row-render latency speedup is claimed. Backend concurrency was verified with API tests; shared backend containers were not redeployed. CI runs the full suite.

Follow-up to SDEV-487 after PRs #557–#560 merged. Base is `dev`.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796321615&installation_model_id=432349&pr_number=580&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F580&signature=4c45be356f94af336017931ae3cf37d5c9633bc88a7573ed45e05f65bc6aa920"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/580?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
