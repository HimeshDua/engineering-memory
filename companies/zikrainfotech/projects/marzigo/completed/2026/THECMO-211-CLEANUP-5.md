<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-CLEANUP-5",
  "title": "Share CSS across redesign pages",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-cleanup-5",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-cleanup-5",
  "claimId": "f92d74e4-6f67-4b88-b766-29a082272c4b",
  "startedAt": "2026-12-09T19:04:49.0447164+05:00",
  "updatedAt": "2026-12-09T14:56:19Z",
  "completedAt": "2026-12-09T14:56:19Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Cleanup PR 5 of the THECMO-211 stack, based on cleanup 4. Zero UI change.",
  "changeRequest": {
    "provider": "github",
    "id": "667",
    "url": "https://github.com/marzigo/marzigo/pull/667",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-cleanup-5",
    "title": "THECMO-211: Share keyframes and group CSS rules within files",
    "updatedAt": "2026-12-09T14:56:19Z",
    "mergedAt": "2026-12-09T14:56:19Z",
    "closedAt": "2026-12-09T14:56:19Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-CLEANUP-5: Share CSS across redesign pages

## Summary
<!-- engineering-memory:summary:start -->
Shared five identical keyframes and grouped rules within two CSS modules, about 58 lines removed with no visible change; reverted an unsafe cross-file composes version.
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
- D1006: keep class rules in page modules; Vite copies composed modules into every page stylesheet, which reordered the cascade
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
- tsc web, biome, web vitest 642/642, vite build passed; each shared keyframe emitted once,First version: Astra review found P1 cascade change and 15 duplicate CSS copies; reverted,Second version: 3 Astra xhigh reviews, no P1 or P2,CI check job green on dffa1460f; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T19:04:49.0447164+05:00 — Task claimed.
- 2026-12-09T14:56:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. CSS only.

- Five identical `@keyframes` (fade in, full turn, rise 6 px, rise 8 px, dot flow) now live once in `apps/web/src/index.css`. Each caller keeps its own duration, delay, easing, fill mode, iteration count, period and reduced-motion condition.
- Group repeated rules inside `automations.module.css` and `getting-started/illustrations.module.css`, at the position of the last rule each group replaces.
- D1006: keep class rules in their page modules. See "Why the first version was reverted".

About 58 lines removed net: 78 added, 135 deleted. The build emits each shared keyframe once.

## Why the first version was reverted

The first push moved shared rules into a new `page-styles.module.css` that 10 pages pulled in with `composes ... from`. The Astra review found that Vite copies a composed module into every page stylesheet. That had two effects:

- A later copy could win the cascade. After visiting Context, the Library drawer's "Turn off link" button changed radius and color.
- One 3.7 KB block shipped in 15 stylesheets, seven of them on Forms.

That version is reverted in this branch, with no history rewritten. This PR now adds no `composes` and moves no class rule between files.

## Review

Three read-only Astra xhigh reviews of this version: no P1 or P2. Noted: generated class hashes and computed `animation-name` values change (for example the Activity working dots now use `marzigo-dot-flow`); motion and timing stay the same.

## Stack

Cleanup PR 5 of 5. #662, #663, #664 and #666 are merged. This targets `main`.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`: passed
- `npx biome check` on the changed files: passed
- `apps/web` Vitest: 79 files, 642 tests passed
- `vite build` in `apps/web`: passed; each shared keyframe appears once in the built CSS
- Compare the Setup hero, Activity, Context, Memory, Library uploads and Automations at 375 px and 1280 px, with normal and reduced motion.

No release note: nothing visible changed.

## Follow-ups

- The shared rise keyframes keep the literal `6px` and `8px` from the original pages; switch them to `--space-1-5` and `--space-2` in a later CSS change.

- `main` already has 10 cross-file `composes` from #659 (loading pulse, card band, preview glyph, buttons). Check them for the same duplicate-copy cascade problem.

<!-- engineering-memory:change-description:end -->
