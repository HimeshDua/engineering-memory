<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-190",
  "title": "Improve the Performance of Marzigo and MCP calls",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/speed-sprint",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-speed-sprint",
  "claimId": "45a83eb4-1920-4faf-8cd4-42a9f8f0bc68",
  "startedAt": "2026-12-03T14:51:40.1687112+05:00",
  "updatedAt": "2026-12-28T23:19:47.0302511+05:00",
  "completedAt": "2026-12-04T23:06:06.2496946+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "x",
  "changeRequest": {
    "provider": "github",
    "id": "576",
    "url": "https://github.com/marzigo/marzigo/pull/576",
    "state": "closed",
    "isDraft": true,
    "sourceBranch": "perf/speed-sprint",
    "title": "THECMO-190: Improve the Performance of Marzigo and MCP calls (umbrella, review only)",
    "updatedAt": "2026-12-04T09:35:08Z",
    "mergedAt": null,
    "closedAt": "2026-12-04T09:35:08Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-190: Improve the Performance of Marzigo and MCP calls

## Summary
<!-- engineering-memory:summary:start -->
Marzigo app pages, the API and MCP tool calls answer sooner: fewer sequential database and network trips, an edge-served app shell, cached data between pages, smaller first download, and faster first reports.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Pages and MCP calls wait on distance times serial steps: entrance animations, uncached screens, serial requests, a 525 KB single bundle, slow queries, MCP fixed costs and late jobs (perf audit 2026-12-02, 117 findings).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Split PRs are stacked at Himesh's request: main into part 1, each part into the next, part 8 into the umbrella, so each conflict is resolved once.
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
- Umbrella with 6 branches: typecheck ui, web, core, db, app exit 0; e2e project tsc exit 0; 22 changed web test files, 134 tests pass in one run.
- Umbrella 4d8e0be1: turbo typecheck 20/20, biome check clean, turbo test --concurrency=2 then failed files rerun alone; all pass. Not run: e2e, deploy, staging placement and query-plan checks.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:51:40.1687112+05:00 — Task claimed.
- 2026-12-03T14:52:47.4708210+05:00 — Parent ticket created 2026-12-03 at Himesh's request. Overlap note at claim was a placeholder; real reason: this record owns only the umbrella branch, the 8 MARZIGO-PERF records are its split workstreams, and PRs 537 and 559 are unrelated.
- 2026-12-03T14:52:55.3094218+05:00 — Status: WS3 render done (7 commits, review run); WS5, WS1, WS6, WS2, WS7 implementing; WS4 and WS8 waiting for a slot. Nothing pushed.
- 2026-12-03T16:25:12.6299809+05:00 — WS8 scope narrowed: JOBS-03 and JOBS-05 held for a queue-based follow-up after two review rounds; customer-facing first report, forms and placement changes stay.
- 2026-12-03T16:38:33.0764354+05:00 — Umbrella perf/speed-sprint created off origin/main 8c5776f3; merged WS6, WS1, WS3, WS2, WS4, WS7 (only docs log conflicts, kept both sides). Final decision numbers D876 to D907 applied on those branches first; WS5 gets D872 to D875.
- 2026-12-03T16:53:35.5100174+05:00 — origin/main f6029a6a is red: packages/core/src/site/service.ts imports hostOf twice (PR 562 plus PR 569). Branches that merged main inherit the typecheck error until main is fixed. Umbrella pnpm check started on the 8c5776f3 base.
- 2026-12-03T17:09:34.2001124+05:00 — React best-practice review: 0 high, 2 medium, 7 low; 7 fixed in WS2, WS3 and WS4. Cloudflare best-practice review: 1 medium (_headers cap left entry CSS out of the year cache, WS1) and 6 low, routed to WS1, WS5, WS6, WS7 and WS8.
- 2026-12-03T17:33:09.8882388+05:00 — All 8 workstreams finished with review fixes; each merged main 0bbb2011 (hostOf fix #572). Umbrella perf/speed-sprint at 71c2f576 holds all 8 plus main; decisions D875 to D914 (main D872, open PRs D873 and D874). Typecheck and lint passed before the last merge; full check running.
- 2026-12-03T17:34:09.4802184+05:00 — Codex (gpt-6-astra high) read-only review of the WS5 early-role fix 9d4b61b0: safe to merge. Only residual risk is a same-request race (a demotion landing between the early read and the session read, about one D1 trip); accepted, no role survives past one request.
- 2026-12-03T18:17:06.9097270+05:00 — Final umbrella check at 4d8e0be1 (all 8 plus main 0bbb2011): typecheck 20/20, lint clean (warnings only on main files), tests 16/18 packages first run; 2 load timeouts pass alone (jobs schedule 11/11, app media-openrouter 184/184); 1 real bug fixed in WS6 4eecdbef (approval token index now WHERE json_valid, so a malformed approval_json no longer refuses the row); reruns db 137/137, core usage 8 files, app console-money 22/22.
- 2026-12-03T18:45:42.4881797+05:00 — Pushed with Himesh's go-ahead: umbrella #576 (never merges) and drafts #577 to #584 in merge order (part 7 is #584, part 8 is #583). Decisions moved up one to D876 to D915 after #573 took D875; each branch merged main fd1703f5. full-e2e label on #579 and #582. Part 5 merges after part 1.
- 2026-12-03T20:44:59.4585985+05:00 — All 8 parts reviewed twice by Astra xhigh, findings fixed (580, 581, 584 also rechecked), main merged, decisions renumbered past main's D876 and D916, all 8 marked ready; umbrella 576 rebuilt and kept as draft. CI watched until green.
- 2026-12-03T23:02:43.6091184+05:00 — UX states pass on the umbrella (local, unpushed): no route fade, skeletons hidden 300 ms, sidebar prefetch, freshness tiers (money 0, changed-elsewhere 3 s, rest 30 s), useReadFailure keeps the error card through Try again, 18 audited state gaps fixed (Library folders, Activity budgets, Team and key write guards, saves), 401 rechecks the session.
- 2026-12-03T23:02:47.0136448+05:00 — Merged origin/main into perf/speed-sprint locally (conflicts: app-shell linkPending, decisions, progress). Open: decision number D877 is used twice (main's video entry and the sprint's Server-Timing).
- 2026-12-03T23:40:00.0355870+05:00 — Verified in Chromium on the umbrella build f1bb111e: 10 sidebar page changes with 0 painted skeleton frames; 12 pages x states (slow, 500, dropped connection, Try again, data on screen, ended session) at 1440 and 390; saves (Context, alert switch, Refresh the balance) busy and single. Codex reviews: 3 then 1 findings, all fixed. Targeted web tests 269/269, tsc web and app clean.
- 2026-12-03T23:40:03.9212889+05:00 — Handoff: UX commits 1d7a503a..f1bb111e and the main merge 7e63dc2a are local on perf/speed-sprint, not pushed; waiting on where they ship (split PRs or a new PR) and on renumbering the duplicate D877.
- 2026-12-04T00:48:10.8927330+05:00 — Task resumed.
- 2026-12-04T00:49:54.6843601+05:00 — Stack cascade done and pushed for all nine branches; the umbrella tree equals part 8's; descriptions updated; local D1 tracker renamed and video migration applied.
- 2026-12-04T02:11:17.8144988+05:00 — PR 608 review (2 Astra xhigh passes, verified): routing, headers and CSP clean. P2: browsers that cached the HTML shell under a hashed JS URL with the year-long immutable rule stay blank because 608 keeps the same file names; 607 commit b73fe37f renames them. P3: index.ts comment says _redirects cannot do this, cause unproven. PRs 607 and 608 fix the same incident and both claim D932; merge one.
- 2026-12-04T23:06:06.2496946+05:00 — Task closed as completed: All split PRs 577-584 and 608 merged on 2026-12-04; staging renders and staging e2e passed.
- 2026-12-28T23:19:47.0302511+05:00 — Change request state refreshed: draft to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190. Umbrella pull request: it holds the whole speed sprint for review and never merges. The 8 parts below merge, in this order.

## Why
The performance audit of 2026-12-02 found that pages wait on distance times serial steps, not on slow code. D1 is in North America and many visitors are far from it, so every sequential trip costs a lot. Each part removes trips or work from the hot path.

## Parts, in merge order
1. #577 API: role read beside the session read, a light balance read, parallel reads, Server-Timing (D926, D927, D879, D880)
2. #578 Database: indexes for Activity, Approvals, Contacts and Billing; Files runs one query (D881 to D885)
3. #579 App shell from the edge, early session read, build files cached a year (D886 to D890)
4. #580 Content appears in place, flat overlays, PostHog on idle, cached formatters (D891 to D897)
5. #581 Web data cache, prefetch on intent, instant area switch, light sidebar balance (D898 to D903)
6. #582 Smaller first download: pages, console and command menu load on demand (D904 to D908)
7. #584 MCP: one batch for access, usage sent after the reply, faster `marzigo_start`, cached public skills (D909 to D912)
8. #583 First report within a minute and in parallel, hosted forms read in parallel, Smart Placement on cmo-public (D913 to D915, D917)

## Order and dependencies
- The parts are stacked: main merges into part 1, part 1 into part 2, and so on to part 8, then into this umbrella. Each conflict is resolved once, and each part's diff shows the parts before it until they merge. The umbrella's files match part 8's exactly.
- Part 5 needs part 1: the sidebar reads `GET /api/billing/status`.
- Part 7's cast cleanup waits for part 3, which binds `CF_VERSION_METADATA`.
- Main took D877 and D878 (video) and core migration 0086, so part 1's first two decisions are D926 and D927, and part 2's index migration is 0087.

## Owner steps
- Before the next gradual release: add the zone Transform Rule that keeps each visitor on one version (`docs/runbooks/production.md`, Releases step 0). Part 3.
- Confirm the exact D1 region in the Cloudflare dashboard. Part 3.
- After the deploy:
  - Read the `cf-placement` header on `/collect` (part 8).
  - Check the index plans on staging (part 2).
  - Check cmo-app's placement status.

## Follow-ups
- Connections and Catalog can pass `cacheMs` to `loadReleaseState`, as MCP does.
- A usage message that fails both tries is logged, not resent. An outbox row the cron resends would close that gap.
- The memory review, Zernio and Plunk passes wait for the queue split, so the minute cron never pages every business.
- PostHog: a tab that loaded PostHog before a sign-out keeps the old person in memory, as on main. The SDK's cookie sync would let old tabs adopt the reset; it is a preview flag with wide effects, so it needs its own check.
- Found in review, older than this sprint:
  - JobRunner work runs wherever cmo-jobs calls from, because Smart Placement covers fetch handlers only.
  - Production Workers have no traces.
  - Many `env as unknown as` casts remain.



<!-- engineering-memory:change-description:end -->
