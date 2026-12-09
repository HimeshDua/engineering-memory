<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-CLEANUP-1",
  "title": "Remove dead redesign code in Catalog and Connections",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-cleanup-dead-code",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-cleanup",
  "claimId": "bac712d6-bcd5-4ec2-b0a6-70702286c701",
  "startedAt": "2026-12-09T18:03:44.9950737+05:00",
  "updatedAt": "2026-12-09T14:26:43Z",
  "completedAt": "2026-12-09T14:26:43Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Zero-UI-change cleanup based on PR 659 head. Deletes verified dead code. THECMO-213 has no commits yet; remaining-ui-refresh only edits imports and live ToolSheet lines in skills-tools.tsx, so conflicts stay small. THECMO-195-DEDUPE is superseded by PR 659.",
  "changeRequest": {
    "provider": "github",
    "id": "662",
    "url": "https://github.com/marzigo/marzigo/pull/662",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-cleanup-dead-code",
    "title": "THECMO-211: Remove dead redesign code in Catalog and Connections",
    "updatedAt": "2026-12-09T14:26:43Z",
    "mergedAt": "2026-12-09T14:26:43Z",
    "closedAt": "2026-12-09T14:26:43Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-CLEANUP-1: Remove dead redesign code in Catalog and Connections

## Summary
<!-- engineering-memory:summary:start -->
Removed about 1,100 lines of dead redesign code (old Tools tab, old Connections helpers, dead CSS) with no visible change.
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
- tsc web, biome, web vitest 642/642, tests tsc passed,3 Astra xhigh reviews: no P1; P2 and P3 fixes applied,CI check job green on 9b117294c; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T18:03:44.9950737+05:00 — Task claimed.
- 2026-12-09T14:26:43Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. This removes code the THECMO-195 redesign left behind.

- Delete the old Tools tab in `skills-tools.tsx`. No route or test reaches it; `/skills` redirects, and the three live tool sheets keep working.
- Delete the old Connections row, directory helpers, and an unused account initials formatter.
- Share the Catalog and Connections directory parts (state chip, group heading, loading tiles) in `directory-parts.tsx`.
- Delete CSS rules with no callers and redundant declarations in 13 CSS modules. A few unread custom properties (`--sel`, `--fill` on unselected credit packs, `--bw` and `--bi` on Library tiles, per-page `--contacts-art-*`) no longer appear in computed styles. No rule reads them there, so nothing renders differently.
- Map `directory-parts.tsx` to the Catalog and Connections e2e areas in `scripts/e2e-select.ts`.

About 1,100 lines removed: 261 added, 1,365 deleted.

## Stack

Based on PR #659 (`codex/thecmo-195-dedupe`). Merge #659 first, then retarget this to `main`. This is cleanup PR 1 of 5 from the redesign audit.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`: passed
- `npx biome check` on the changed files: passed (142 warnings, 143 on the base)
- `apps/web` Vitest: 79 files, 642 tests passed
- `npx tsc -p tests --noEmit`: passed
- Open Catalog, a tool sheet, Connections, an app page and an account page at 375 px and 1280 px, light and dark. They look the same as on #659.

No release note: nothing visible changed.

## Review

Three read-only Astra xhigh reviews (dead-code safety, CSS parity, React parity and repo rules). No P1. Fixed: the e2e selector alias (P2) and a comment. Kept: value keys on the static skeleton rows, since Biome forbids index keys and keys do not change a static list.

## Follow-ups

- Cleanup PRs 2 to 5: Activity and record details, Setup and Settings and list states, CSS grouping within files, and shared CSS across pages.
- `codex/remaining-ui-refresh` edits `skills-tools.tsx` near the `ToolSheet` platform line. Expect a small conflict there.

<!-- engineering-memory:change-description:end -->
