<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-RENDER",
  "title": "Speed: content appears in place",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/render",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-render",
  "claimId": "6d989379-e524-4194-a08e-713ba2cc6c3a",
  "startedAt": "2026-12-03T14:32:28.7334429+05:00",
  "updatedAt": "2026-12-04T01:16:50.8721815+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": {
    "provider": "github",
    "id": "580",
    "url": "https://github.com/marzigo/marzigo/pull/580",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/render",
    "title": "[4/8] THECMO-190: Content appears in place, flat overlays, PostHog on idle, cached formatters",
    "updatedAt": "2026-12-03T19:40:02Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-RENDER: Speed: content appears in place

## Summary
<!-- engineering-memory:summary:start -->
Pages change with no blank frame or skeleton flash, loaded content appears in place without staggered entrances or backdrop blur, and analytics loads after the first page draws.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS3-render.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fix ce0a9db1: a sign-out before PostHog loads clears the stored person (localStorage, cookies on parent domains) and drops queued events; queued page views survive a navigation via sessionStorage (cap 50); uncaught errors and rejections before load are queued once.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Unit tests one file at a time: ui motion 4/4, soft-glass 32/32; web format 4/4, billing 17/17, console-team 17/17, analytics 5/5, analytics-pageview 1/1, analytics-idle 1/1, business-link-search 3/3, link-business 4/4. Typecheck ui, web and tests exit 0; Biome clean on touched files.
- Astra high review (second-opinion, 127 s): 2 real issues in the idle PostHog start: a reset before load is lost on navigation, and errors during the delay are not captured. Fix sent to the implementer; no other defects found.
- After the review fix: analytics-unload 3/3 (new, failed first), analytics-idle 1/1, analytics-pageview 1/1, analytics 5/5; @cmo/web typecheck 0; Biome clean. Lead read the diff.
- UX fold: biome on 5 files, tsc apps/web and apps/app, vitest contacts-table + getting-started (20) and ui motion (4): all pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:32:28.7334429+05:00 — Task claimed.
- 2026-12-03T14:41:17.0697786+05:00 — Plan WS3-render.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:46:03.4736526+05:00 — Implementation done: 7 commits on perf/render (motion in place, landing first paint, Intl cache, one page view per path, shell ignores query-only changes, no backdrop blur, idle PostHog start); new unit tests pass; 3 e2e files written, not run. Astra high review started.
- 2026-12-03T14:53:23.3793895+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T20:44:19.9803937+05:00 — Astra xhigh review, 2 rounds plus 2 rechecks: queued page views keep path, title and time; sign-out awaits a real PostHog reset (1.5 s fallback) instead of a cross-tab marker; restored pages leave stored views for the next fresh load; timed-out reset disarmed. Decisions now D891-D897. Pushed, ready.
- 2026-12-04T00:17:56.6241657+05:00 — Task resumed.
- 2026-12-04T00:19:40.0514663+05:00 — Folded the umbrella UX fix in: no route fade, skeletons hidden for their first 300 ms (D891), Contacts header placeholder too; merged main; pushed 2c086f42.
- 2026-12-04T00:49:10.6163644+05:00 — Stack cascade: merged part 3; progress line now says no route fade; pushed 98ce4fe5; tsc web and app pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 4 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8. This branch includes parts 1 to 3, so until they merge, its diff shows them too.

## What changed
- **Content appears in place.** The `stagger` and `rise-stagger` utilities are gone. `animate-cmo-enter` and `animate-rise` are a 150 ms fade with no slide, and tab panels no longer fade on a switch. Loaded lists used to wait 0.4 to 2 s before the last row showed. Reduced motion still turns motion off.
- **No skeleton flash on a page change.** The page wrapper has no route fade: a new page replaces the old one in place. A loading skeleton keeps its space but stays hidden for its first 300 ms, so a read that answers quickly never flashes one. Before, a first visit faded from nothing into skeletons that the data replaced about 100 ms later. Contacts' header placeholder follows the same rule.
- **Landing hero in place at first paint.** Blocks inside `.mz-hero` skip the blur, fade and rise, and the headline logos skip their spin. Sections below keep their reveal. Colours are unchanged.
- **Flat overlays.** Sheets, dialogs, popovers and menus keep their near opaque fill with no backdrop blur. At 97 % opacity the blur was invisible but repainted the panel on every frame.
- **Cached formatters.** Dates, amounts and relative times come from `@/lib/format`, with one cached `Intl` formatter per locale and options. That saves about 20 ms per render of a 50 row Contacts table.
- **One page view per path.** Query string changes alone (a search keystroke, a filter) send no PostHog page view.
- **PostHog loads when the browser is idle.** Its 96 kB gzip chunk loads after boot (at most 3 s). Events from before the load wait in a queue.
  - Page views queued at a navigation survive in session storage. The next fresh load sends each once, with its own path, title and time.
  - Sign-out waits for a real PostHog reset before it leaves the page. If PostHog is not loaded yet, it loads at once; after 1.5 s the stored person is cleared instead. Queued events of the old person are dropped. On main, a reset queued during the load was lost to the sign-out navigation.

## How to test
- `pnpm --filter @cmo/web exec vitest run src/lib/format.test.ts src/lib/analytics-idle.test.ts src/lib/analytics-pageview.test.ts src/lib/analytics-unload.test.ts src/lib/analytics-replay.test.ts src/components/business-link-search.test.ts`
- `pnpm --filter @cmo/ui exec vitest run src/motion.test.tsx src/soft-glass.test.tsx`
- E2E: `pnpm exec e2e run tests/shell` and `pnpm exec e2e run tests/landing`
- By hand on the Preview: open Contacts and Activity. Rows show at once, not one by one. Switch between sidebar pages you have not opened yet: no blank frame and no skeleton flash. Open a sheet: no blur behind it. Load the landing page: the hero is there at first paint.

Decisions D891 to D897 in `docs/decisions.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897227&installation_model_id=444514&pr_number=580&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F580&variant=prove_it_works&signature=7813e1b466b2fa58a6e7c5530f42fa4280594e57e4369da4cc29fbc012ca132a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/580?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
