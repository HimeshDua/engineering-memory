<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-CLEANUP-3",
  "title": "Dedupe Setup, Settings, shell and list states",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-cleanup-3",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-cleanup-3",
  "claimId": "12f9ab14-b014-4cd4-90e1-2207c717ee52",
  "startedAt": "2026-12-09T18:39:32.4032954+05:00",
  "updatedAt": "2026-12-09T14:27:34Z",
  "completedAt": "2026-12-09T14:27:34Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Cleanup PR 3 of the THECMO-211 stack, based on cleanup 2. Zero UI change.",
  "changeRequest": {
    "provider": "github",
    "id": "664",
    "url": "https://github.com/marzigo/marzigo/pull/664",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-cleanup-3",
    "title": "THECMO-211: Dedupe Setup, Settings, shell and list states",
    "updatedAt": "2026-12-09T14:27:35Z",
    "mergedAt": "2026-12-09T14:27:34Z",
    "closedAt": "2026-12-09T14:27:34Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-CLEANUP-3: Dedupe Setup, Settings, shell and list states

## Summary
<!-- engineering-memory:summary:start -->
Shared the retry card, search, hero window and setup footer and removed about 260 lines with no visible change.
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
- tsc web, biome, web vitest 642/642, tests tsc passed,3 Astra xhigh reviews: no P1; P2 and P3 fixes applied,CI check job green on 9e3fe8066; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T18:39:32.4032954+05:00 — Task claimed.
- 2026-12-09T14:27:34Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. This shares markup that the redesign copied across pages and removes unused code.

- One `RetryCard` for the error and retry state on Catalog, Connections, Contacts, Context, Library, Form detail, Forms, Leads, Memory and Settings.
- One `InlineSearch` for five search fields, one hero window and one counted pill (`hero-parts.tsx`).
- Share the setup step footer, the checklist query used by Setup and the sidebar, and the four Settings loading states.
- Remove two unused illustrations, unused nav and command menu metadata, an unused automation tile variant, and always-true guards.
- Map the new shared files to their e2e areas in `scripts/e2e-select.ts`.

About 260 lines removed net. Skipped two audit items (a disclosure helper and a dialog shell) that saved no lines or would change focus behavior.

## Stack

Cleanup PR 3 of 5. Based on #663 (`codex/thecmo-211-cleanup-2`). Merge #662 and #663 first, then retarget this to `main`.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`: passed
- `npx biome check` on the changed files: passed (1 warning)
- `apps/web` Vitest: 79 files, 642 tests passed
- `npx tsc -p tests --noEmit`: passed

## Review

Three read-only Astra xhigh reviews. No P1. Fixed: e2e selection for `inline-search` (Google, Workspace, Zernio connect) and `settings-parts` (auth, billing), two class names kept for exact DOM parity (Catalog error card, alert email rows), and the folder crumb comment.

No release note: nothing visible changed.

<!-- engineering-memory:change-description:end -->
