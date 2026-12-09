<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-CLEANUP-2",
  "title": "Dedupe Activity and record details",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-cleanup-2",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-cleanup-2",
  "claimId": "9965fa9a-6442-4e54-8601-73f9e9748de7",
  "startedAt": "2026-12-09T18:29:09.7995164+05:00",
  "updatedAt": "2026-12-09T14:27:11Z",
  "completedAt": "2026-12-09T14:27:11Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Cleanup PR 2 of the THECMO-211 stack, based on THECMO-211-CLEANUP-1 branch. Zero UI change.",
  "changeRequest": {
    "provider": "github",
    "id": "663",
    "url": "https://github.com/marzigo/marzigo/pull/663",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-cleanup-2",
    "title": "THECMO-211: Dedupe Activity and record details",
    "updatedAt": "2026-12-09T14:27:11Z",
    "mergedAt": "2026-12-09T14:27:11Z",
    "closedAt": "2026-12-09T14:27:11Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-CLEANUP-2: Dedupe Activity and record details

## Summary
<!-- engineering-memory:summary:start -->
Removed about 175 lines of duplicated Activity and record detail code with no visible change.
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
- tsc web, biome, web vitest 642/642, tests tsc passed,3 Astra xhigh reviews: no P1; P2 and P3 fixes applied,CI check job green on ddedbcd60; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T18:29:09.7995164+05:00 — Task claimed.
- 2026-12-09T14:27:11Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. This removes duplicated and unused code in Activity and the record detail views.

- Remove unused Activity wording helpers and two unread range fields.
- Share the waiting, failed-step and chart-to-list predicates, and reuse the date formatter cache. The 15-second waiting poll stays.
- Extend the shared record `Fact` so the Activity sheet, Form detail, Library details and Automation detail use it.
- Share contact consent wording, reuse the `ContactOwner` type, and drop an unreachable review icon fallback.
- Map `record-fact`, `form-detail` and `lead-drawer` to their e2e areas, and add billing to the Activity alias in `scripts/e2e-select.ts`.

178 lines removed net: 205 added, 383 deleted.

## Stack

Cleanup PR 2 of 5. Based on #662 (`codex/thecmo-211-cleanup-dead-code`). Merge #662 first, then retarget this to `main`.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`: passed
- `npx biome check` on the changed files: passed (2 warnings, both on the base)
- `apps/web` Vitest: 79 files, 642 tests passed
- `npx tsc -p tests --noEmit`: passed

## Review

Three read-only Astra xhigh reviews. No P1. Fixed: e2e selection for Forms and billing (P2), the lead attachment tile class (kept as before), and the progress line.

No release note: nothing visible changed.

<!-- engineering-memory:change-description:end -->
