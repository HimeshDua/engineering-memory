<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-WEB-CACHE",
  "title": "Speed: query cache and prefetch for app screens",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/web-cache",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-web-cache",
  "claimId": "f72aac7a-4880-44f7-a338-f46eedb82fe7",
  "startedAt": "2026-12-03T14:36:52.9427542+05:00",
  "updatedAt": "2026-12-04T01:17:04.3444141+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": {
    "provider": "github",
    "id": "581",
    "url": "https://github.com/marzigo/marzigo/pull/581",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/web-cache",
    "title": "[5/8] THECMO-190: Web data cache: shared reads, prefetch on intent, instant area switch",
    "updatedAt": "2026-12-03T19:40:06Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-WEB-CACHE: Speed: query cache and prefetch for app screens

## Summary
<!-- engineering-memory:summary:start -->
App screens show cached data at once on return visits and prefetch on hover, money stays always fresh, and every page keeps its error with a busy Try again, guards double saves and sends an ended session to sign in.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS2-web-cache.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes c03ecccd, 0fdec035, eeaba902 + dcd5909b, 6de8cba4: a failed switch rolls back only its own area on current data; the last settled switch reloads Connections and Catalog; Show more is disabled while the list fetches; Billing's read and session balance changes refresh the sidebar balance (D878).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Unit tests one file at a time: queries 4, reads 8, switches 2, prefetch 3, connections 3, apps 26, catalog-filters 10, billing 10, getting-started 19; typecheck @cmo/web and tests clean; Biome clean on touched files.
- Astra high review (258 s): 5 real issues. P1 cached Connections data survives a person change (fix in WS1 session.tsx, merges first); P2 overlapping toggle rollback, late read overwriting a toggle, Show more during refresh, stale sidebar balance (fixes sent to the implementer).
- After review fixes: switches 4, leads 2, wallet 2, reads 8, billing 10, getting-started 19, catalog-filters 10 pass one file at a time; @cmo/web typecheck and Biome clean. Lead read the switch and wallet code. P1 person-change fix landed on WS1 (0491ac24).
- UX fold: biome on 61 files (one warning, same on main), tsc apps/web, vitest 19 files 182 tests: all pass after the session test import fix.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:36:52.9427542+05:00 — Task claimed.
- 2026-12-03T14:42:27.6892781+05:00 — Plan WS2-web-cache.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:37.9204662+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T14:57:03.6785188+05:00 — Implementation done: 8 commits on perf/web-cache (read factory, Connections and Catalog through the cache, Popular slots, optimistic Catalog switch, hover prefetch, Forms and Leads, wallet via /api/billing/status; useShellStatus removed). e2e files written, not run. Astra high review started.
- 2026-12-03T20:44:28.2200992+05:00 — Astra xhigh review, 2 rounds plus recheck: one balance source with in-flight status reads cancelled before rereading; switch replies set only their area; connect writes invalidate Connections, Catalog and apps. Branch carries part 1 for the billing status route. Decisions now D898-D903. Pushed, ready.
- 2026-12-04T00:17:28.3825973+05:00 — Task resumed.
- 2026-12-04T00:20:04.9122002+05:00 — Folded the umbrella UX and common-states work in (8 commits): more prefetch, Context/Memory/Team cached, 3 s freshness, useReadFailure, error cards, write guards, 401 session recheck; merged main; pushed 3c8c79d6.
- 2026-12-04T00:49:19.5252256+05:00 — Stack cascade: merged part 4; app-shell, session, contacts and context took the umbrella versions; old D877 to D880 copies dropped; pushed e83b83c8; tsc, biome and 52 tests pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 5 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8.

**Merge after parts 1 to 4.** The sidebar reads `GET /api/billing/status`, which part 1 adds. This branch includes parts 1 to 4, so until they merge, its diff shows them too.

## What changed
- **One cache for web reads.** Each endpoint has one `queryOptions` factory (`apps/web/src/lib/queries/reads.ts`) with keys `[area, business id, ...]`.
  - Lists stay fresh for 30 s and in memory for 30 min.
  - Data the AI or other people change (Contacts, Forms, Automations, Library, Context, Memory, Connections, Catalog) stays fresh 3 s, so an open, a filter change or a tab return reads again behind the shown data.
  - Context, Memory and Settings Team now read through the cache too, so a revisit opens at once.
  - The wallet overview and task budgets always read again.
  - Connections and Catalog read again behind the shown data on each open, but not when a hover prefetch landed in the last 3 s.
- **Prefetch on intent.** Hovering, focusing or touching a sidebar link starts the reads of Connections, Catalog, Forms, Activity (list and totals), Automations, Contacts, Library (list and folders), Context, Memory and Team (`apps/web/src/lib/queries/prefetch.ts`). Billing is never prefetched, and staff views never prefetch.
- **Catalog reads in parallel.** It reads the catalog and the business's connections together, through the cache.
- **Instant area switch.** The Catalog area switch flips at once. If the change fails, it goes back and an error toast says why.
- **Connections holds its layout.** While the app list loads, each Popular group shows a skeleton tile for every recommended app, so the page does not jump.
- **Sidebar balance.** It reads the light `/api/billing/status` through one cache entry. That entry reads again on open, on tab return and every 2 minutes. Billing's overview, Billing's writes and a new session balance make it read again, and a read still on its way is cancelled first, so an older number never comes back. Money is never cached.
- **Common states on every page.**
  - A first-load error keeps its card during Try again, with a busy button that keeps focus, until the read answers. This also holds offline, and a new filter never shows the old filter's error (`useReadFailure`).
  - New error cards with Try again: Library folders, Activity task budgets, Catalog switches and the Activity step sheet (not found only on a 404). Activity's Try again also reads failed task budgets, and Home keeps the connected AIs table when a refresh fails.
  - Memory and Library dim the old results while a new filter loads.
  - Writes show a busy control and block a second submit: Team (each row on its own), API keys, alert emails and Refresh the balance.
  - A save that worked is no longer reported as failed when the session refresh after it fails (Context, billing limit).
  - A read refused with 401 checks the session at once. No session sends the person to sign in and back to the page, instead of a Try again that cannot work.
  - One `messageOf` replaces 22 copies. A request that never reached the server says "Could not reach Marzigo. Check your connection and try again."
  - Activity shows one error for one outage, its month menu no longer clips "December 2026", and Getting started holds its examples until the steps load (CLS 0.78 on a phone).
- **Smaller fixes from review.**
  - Disconnect cancels a read in flight, so a late read cannot bring the account back.
  - The Leads table keeps its rows between renders.
  - Clearing the search needs no effect.
  - A Catalog switch reply updates only the switched area, so an account disconnected meanwhile stays gone.
  - Every connect or disconnect made in the tab marks Connections, Catalog and the app list stale before the page moves on.

## How to test
- `pnpm --filter @cmo/web exec vitest run src/lib/queries/reads.test.ts src/lib/queries/prefetch.test.ts src/lib/queries/switches.test.ts src/lib/queries/wallet.test.ts src/lib/queries.test.ts src/lib/apps.test.ts src/pages/connections.test.tsx src/pages/getting-started.test.tsx src/pages/leads.test.tsx src/lib/session.test.ts src/pages/context.test.tsx src/pages/memory.test.tsx src/pages/settings/team.test.tsx src/pages/activity.test.tsx`
- E2E: `pnpm exec e2e run tests/connections`, `pnpm exec e2e run tests/shell` and `pnpm exec e2e run tests/forms`
- By hand on the Preview: open Connections, go to Home, and come back. The list shows at once. Hover Catalog in the sidebar, then click it. It opens with data. Top up in Billing: the sidebar balance updates. With the network off, open Contacts: an error card shows, and Try again stays on it with a busy button.

Decisions D898 to D903 in `docs/decisions.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897230&installation_model_id=444514&pr_number=581&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F581&variant=show_it_working&signature=5b6e03f8f4bef8a2900428650866b222da0a0d12aa35dcdd66a3e4934a9b20e6"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/581?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
