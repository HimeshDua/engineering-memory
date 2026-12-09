<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-CLEANUP-4",
  "title": "Group repeated CSS rules within redesign modules",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-cleanup-4",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-cleanup-4",
  "claimId": "4b853a05-760d-4653-8454-f2fc70807e8e",
  "startedAt": "2026-12-09T18:55:34.3482791+05:00",
  "updatedAt": "2026-12-09T14:35:51Z",
  "completedAt": "2026-12-09T14:35:51Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Cleanup PR 4 of the THECMO-211 stack, based on cleanup 3. Zero UI change.",
  "changeRequest": {
    "provider": "github",
    "id": "666",
    "url": "https://github.com/marzigo/marzigo/pull/666",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-cleanup-4",
    "title": "THECMO-211: Group repeated CSS rules within redesign modules",
    "updatedAt": "2026-12-09T14:35:51Z",
    "mergedAt": "2026-12-09T14:35:51Z",
    "closedAt": "2026-12-09T14:35:51Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-CLEANUP-4: Group repeated CSS rules within redesign modules

## Summary
<!-- engineering-memory:summary:start -->
Grouped repeated CSS rules inside five redesign modules, about 105 lines removed with no visible change.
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
- tsc web, biome, web vitest 642/642, tests tsc passed,3 Astra xhigh reviews: no P1; fixed e2e aliases for catalog, library and admin,CI check job green on 5f59803ce; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T18:55:34.3482791+05:00 — Task claimed.
- 2026-12-09T14:35:51Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. CSS only.

- Group repeated focus rings, pill and select states, Library band and tone mappings, Automations palette pairs, and Settings preview wrappers into comma-separated selector lists.
- Each group sits at the position of the last rule it replaces, so cascade order and specificity stay the same.
- Drop duplicate chevron transitions and a gap the shared art card already sets.

About 105 lines removed net across `activity`, `files`, `automations`, `connections` and `settings` CSS modules.

## Stack

Cleanup PR 4 of 5. Based on #664 (`codex/thecmo-211-cleanup-3`). Merge #662, #663 and #664 first, then retarget this to `main`.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`: passed
- `npx biome check` on the changed files: passed
- `apps/web` Vitest: 79 files, 642 tests passed
- `npx tsc -p tests --noEmit`: passed
- Keyboard through Activity, Library folders, Automations, Connections and Settings Billing at 375 px and 1280 px, light and dark: focus rings, hover and press look the same.

## Review

Three read-only Astra xhigh reviews. No P1. Fixed: e2e selection now adds Catalog for Connections styles, Library for Files styles and admin for Activity (P2), and a comment. Noted: editing a CSS module changes its generated class hash, which is expected and not visible. The raw shadow colors in the Activity pill came from the base and stay as they are.

No release note: nothing visible changed.

<!-- engineering-memory:change-description:end -->
