<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-MCP",
  "title": "Speed: batched MCP reads and short catalog cache",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/mcp",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-mcp",
  "claimId": "5784ca97-0fa6-4408-b008-0f274a840dd5",
  "startedAt": "2026-12-03T14:37:43.3282517+05:00",
  "updatedAt": "2026-12-04T00:49:32.5681260+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": {
    "provider": "github",
    "id": "584",
    "url": "https://github.com/marzigo/marzigo/pull/584",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/mcp",
    "title": "[7/8] THECMO-190: MCP calls answer sooner: one batch for access, usage sent after the reply, cached skills",
    "updatedAt": "2026-12-03T19:40:14Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-MCP: Speed: batched MCP reads and short catalog cache

## Summary
<!-- engineering-memory:summary:start -->
MCP tool calls do fewer database round trips per request and reuse a short catalog cache, while membership and policy stay live.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS7-mcp.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes 8ba57a20 (each cached skills answer is built from the index snapshot that chose its key) and eca8dd3a (a refused call names no business when live membership cannot be read).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New: core deferred-usage 5, request-view 7, start-speed 4, catalog-search-index 1; app skills/edge-cache 4. Regressions pass: core gates 43, batch 27, start-brief 17, start-duplicates 4, start 20, catalog 21; app call-path 28, batch 10, connector catalog 42, auth 9, limits 7, start 12, ai-app-grants 24, cmo-start-google 3, business-profile 94, skills 18, placeholders 6. Typecheck core, app 0; Biome clean; pnpm contracts no drift (262 tools).
- High-risk Astra review (174 s): no billing or access defects (charges and caps settle before the reply; usage retries dedupe by call id). 2 issues: P2 skill file can be cached under the wrong version during a publish; P3 rate-limit telemetry falls back to stale OAuth org on a membership read failure. Fixes sent.
- After review fixes: app skills/edge-cache 6/6, skills 18/18, placeholders 6/6, connector/limits 8/8, connector/auth 9/9; core skills 50/50; typecheck app and core pass; Biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:37:43.3282517+05:00 — Task claimed.
- 2026-12-03T14:43:31.4371059+05:00 — Plan WS7-mcp.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:54.0951387+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T16:03:00.1599930+05:00 — Implementation done: 6 commits on perf/mcp incl. a merge of origin/main (usage message after the reply, one D1 batch per request, opt-in 30 s release cache in loadReleaseState, marzigo_start money with other reads, catalog_search index once, skills in the Cache API). High-risk Astra review started.
- 2026-12-03T16:03:22.0963504+05:00 — Follow-up: Connections and Catalog routes do not pass cacheMs yet, so only MCP uses the release cache; wire them after WS5 and WS7 both land (decision 14).
- 2026-12-03T20:44:42.8215079+05:00 — Astra xhigh review, 2 rounds plus recheck: flags re-read when the batch snapshot passes 30 s; 429 returns at once with metrics after the reply; a failed industry lookup never replaces a saved category. Decisions now D909-D912. Pushed, ready, CI green before the last main merge.
- 2026-12-04T00:46:46.1452000+05:00 — Task resumed.
- 2026-12-04T00:49:32.5681260+05:00 — Stack cascade: merged part 6, docs only; pushed 4bf668dc; tsc web and app pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 7 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8. This branch includes parts 1 to 6, so until they merge, its diff shows them too.

## What changed
- **One batch for access.** An MCP request reads the person's businesses, the capability switches and the release flags in one D1 batch. The batch starts before the body is read and the rate limits are checked. If the batch fails, the separate reads run as before. A rate limited call answers 429 at once; its metrics point is written after the reply.
- **Release flags cached 30 s.** One cache per isolate inside `loadReleaseState`, used only by callers that pass `cacheMs`. Local dev reads every time, and a failed read is never kept. A flag change, a kill switch included, can take up to 30 s to show on MCP. If a slow body or rate check leaves the batch's flags older than 30 s, the request reads them again. Membership and switches are still read on every request, and every call still runs `checkPolicy` live.
- **Usage sent after the reply.** A tool call's usage message goes out with `waitUntil` and is tried twice. The ledger settles before the reply, so a lost message never changes a charge; it leaves a gap in Activity only. With no request running (a queue handler, a script), the call still waits for the send.
- **Faster `marzigo_start`.**
  - It reads the balance and caps with a narrow reader, in its first parallel group.
  - It waits at most 250 ms for the Business Profile industry suggestion. A slower read finishes after the reply and fills the cache, so the next call shows it. A failed read keeps its marker apart and never replaces a saved category.
  - A test pins the brief's money to `usage.summary`.
- **Public skills cached.** The skills index and each public SKILL.md are kept in the data center's Cache API for 300 s. The cache key holds the origin, each skill's version and package hash, and the Worker version. Only a 200 is kept, and local dev keeps nothing.

## How to test
- `pnpm --filter @cmo/core exec vitest run test/tools/request-view.test.ts test/tools/deferred-usage.test.ts test/start-speed.test.ts test/catalog-search-index.test.ts`
- `pnpm --filter @cmo/app exec vitest run test/connector/limits.test.ts test/skills/edge-cache.test.ts`
- `pnpm contracts`
- By hand on the Preview: connect an AI app, run `marzigo_start` and one paid tool. The call answers, and its row shows in Activity a moment later.

## Follow-ups
- After part 3 merges, `apps/app/src/skills/routes.ts` can read `c.env.CF_VERSION_METADATA` without its cast.
- A usage message that fails both tries is logged, not resent. An outbox row the cron resends would close that gap. This gap existed before this change.

Decisions D909 to D912 in `docs/decisions.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897354&installation_model_id=444514&pr_number=584&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F584&variant=run_proof&signature=93df19e4a04bc2b70b43c5eb493e32cce46bc1d945d4b3eb2ba1d6c3b77db5fb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-light.svg"><img alt="Run Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-dark-3x.png" width="102" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/584?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
