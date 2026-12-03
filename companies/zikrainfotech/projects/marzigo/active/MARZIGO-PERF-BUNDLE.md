<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-BUNDLE",
  "title": "Speed: split the web bundle and lazy routes",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/bundle",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-bundle",
  "claimId": "a973bee8-f780-4465-bc16-58438d2e485c",
  "startedAt": "2026-12-03T14:37:21.1087579+05:00",
  "updatedAt": "2026-12-04T00:49:26.1243577+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": {
    "provider": "github",
    "id": "582",
    "url": "https://github.com/marzigo/marzigo/pull/582",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/bundle",
    "title": "[6/8] THECMO-190: Smaller first download: pages, console and command menu load on demand",
    "updatedAt": "2026-12-03T19:40:10Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-BUNDLE: Speed: split the web bundle and lazy routes

## Summary
<!-- engineering-memory:summary:start -->
The first page downloads far less code because routes, the settings tabs and the command menu load only when needed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS4-bundle.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes 4f5aa15f (one automatic reload per recovery attempt, then a manual reload screen), 5d983537 (a failed command menu download is not cached; next open retries, with a short message), 3b6276c9 (route chunks use the app helper via lib/lazy-page.ts, keyed by attempt, so Safari recovers on each deploy).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One file at a time: settings-tabs 2/2, router 3/3, stale-build 5/5, command-menu 1/1, console-team 17/17, ui logo-sizes 5/5, ui brand-icon 3/3. web, ui and tests typecheck pass; Biome clean. Two web builds (before, after) for measurement only. Stale-chunk manual check not run (needs a server).
- Astra high review (183 s): guards, validator extraction and logo sizes fine. 3 real P2 issues in chunk-failure recovery: slow failures can loop reloads, a failed command menu import disables it until reload, Safari's generic import error blocks route recovery after one deploy. Fixes sent to the implementer.
- After review fixes: stale-build 5/5, command-menu 2/2, lazy-page 3/3, router 3/3 (new tests failed first); @cmo/web typecheck pass; Biome clean; no builds.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:37:21.1087579+05:00 — Task claimed.
- 2026-12-03T14:43:03.8433056+05:00 — Plan WS4-bundle.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:45.9898550+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:30:23.1225892+05:00 — Implementation done: 7 commits on perf/bundle (settings tabs module, lazy routes and shell, boot preload, lazy consent, loop-safe reload, lazy command menu, smaller logos, lazy staff console). First-page JS gzip 520.2 kB before; after Home 348.6, Connections 340.8, Library 304.6, sign-in 239.6, consent 235.1. Logos 244 kB to 14 kB. Astra high review started.
- 2026-12-03T20:44:36.8995446+05:00 — Astra xhigh review, 2 rounds: missing page code shows manual reload; Escape cancels a pending menu open without closing the dialog underneath; status line stays mounted. Decisions now D904-D908. Pushed, ready.
- 2026-12-04T00:45:59.6503677+05:00 — Task resumed.
- 2026-12-04T00:49:26.1243577+05:00 — Stack cascade: merged part 5; main's Videos pages load on demand (storyboard via withChunks); pushed 5f9bd9b7; tsc, router and nav tests pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 6 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8. This branch includes parts 1 to 5, so until they merge, its diff shows them too.

## What changed
- **Pages load on demand.** The web app loaded one 525 kB gzip file before any page.
  - Each page's code now loads when the page opens, including the signed-in and console shells, so sign-in and invites never download the signed-in app.
  - Search validators stay in `router.tsx`, page types come in with `import type`, and React has its own chunk.
- **The opening page starts early.** Its chunks start at boot from `main.tsx`, beside the session check. The OAuth consent screen is its own chunk.
- **Old tabs after a deploy.** Route chunks load through `lib/lazy-page.ts`. A chunk a new deploy removed reloads the page once (`lib/stale-build.ts`). A second failure asks for a manual reload, so a tab never loops.
- **Command menu on demand.** cmdk and its list are their own chunk, loaded on the first Ctrl/Cmd K or `/` and warmed when the browser is idle. While it loads, a screen reader hears "Opening the menu". Escape cancels an open that is still loading and leaves any dialog underneath alone.
- **Videos on demand.** Main's new Videos pages (list, elements, storyboard) load on demand like every other page.
- **Staff console on demand.** Its pages load like customer pages. Their address checks moved to `lib/console-search.ts`, which saves about 33 kB gzip from every first download.
- **Smaller logos.** Bundled logo images are at most 96 px. A test keeps each bundled logo under 12 kB.

## How to test
- `pnpm --filter @cmo/web exec vitest run src/router.test.ts src/lib/lazy-page.test.ts src/lib/stale-build.test.ts src/components/command-menu.test.tsx src/lib/console-team.test.ts src/lib/settings-tabs.test.ts`
- `pnpm --filter @cmo/ui exec vitest run src/logo-sizes.test.ts`
- E2E: `pnpm exec e2e run tests/shell`
- By hand on the Preview: open the sign-in page with the Network tab open. No signed-in page code downloads. Sign in and open several pages; each loads its own chunk. Press Ctrl/Cmd K: the menu opens.

## Follow-ups
- The `full-e2e` label is on, because every page now loads through the new split.

Decisions D904 to D908 in `docs/decisions.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897236&installation_model_id=444514&pr_number=582&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F582&variant=get_evidence&signature=040d88bf6635604af37102498c9a62b29a905a64750856b0d9d880525c63650b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-light.svg"><img alt="Get evidence" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark-3x.png" width="123" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/582?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
