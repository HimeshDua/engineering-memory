<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-GUARD",
  "title": "THECMO-291 (A): Zernio v1 guard test, v2 tool examples, stale comments",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-guard",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-guard",
  "claimId": "4fae67aa-db38-41fd-9c39-2297370210c0",
  "startedAt": "2026-12-18T15:19:31.2161521+05:00",
  "updatedAt": "2026-12-18T15:42:37.5048869+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 792 to 802 are date filters, site publish and ChatGPT ads; none touch Zernio v1 paths. PR A of the wave 3 plan; B and C touch other files.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-291-GUARD: THECMO-291 (A): Zernio v1 guard test, v2 tool examples, stale comments

## Summary
<!-- engineering-memory:summary:start -->
The AI is now told only Zernio v2 operations in the zernio_find and zernio_run tool text, and a guard test fails the build if a new Zernio v1 path, settle lookup or webhook lands.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Since PR 799 zernio.run refuses v1 paths, but the zernio_find and zernio_run tool text still gave four v1 examples, so an AI that copied them failed. Nothing stopped a new Zernio v1 call from landing.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
PR 799 moved zernio.run to the v2 spec but left the catalog tool text (packages/catalog/src/tools/zernio.ts) with v1 examples; no test ties tool text or source to v2.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1275: tool examples are GET /v2/metrics/posts, GET /v2/accounts/{accountId}/locations/{locationId}, GET /v2/reviews and GET /v2/comments, each checked with offered() against the saved v2 spec; GET /v2/posts/{postId} rejected (not offered, no scope).
- D1276: guard in packages/catalog/test (Node env) with four rules (v1 path in a Zernio file, v1 host, v1 settle lookup, v1 webhook) over apps, packages and scripts; nine allowed files tied to PR C, D or E; stale entries fail too; turbo inputs added so the CI cache never skips it.
- Allowlist grew beyond the kickoff five: settle.ts, routes.ts and twin.ts hold no /v1/ path, so the guard also tracks the settle lookup and v1 webhook markers; added adapters/zernio/index.ts (C), adapters/zernio/webhook.ts and scripts/replay-webhook.ts (D), scripts/zernio-ownership-check.ts (E).
- D1277: MCP Inspector step 3b14 zernio_run probes use the v2 operations of the app test "a business with no Zernio account" and accept /app/connections/social (D657); Previews still answer not_set_up.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix 1: zernio_find and zernio_run tool text and examples name v2 operations; contracts regenerated (drift is the tool text only).
2. Fix 2: guard test packages/catalog/test/zernio-v1-guard.test.ts plus turbo.json inputs for @cmo/catalog#test.
3. Fix 3: comments in 11 files that named v1 paths now name the v2 call or say v1 in words (comments only).
4. Fix 4 (review): scan roots and @cmo/catalog#test turbo inputs are one list, checked by a test; the path rule also matches /v1 before $ or ?.
5. Fix 5 (parent ask): scripts/mcp-inspector-check.sh 3b14 probes moved from v1 names to v2 operations; no-account check reads /app/connections/social.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/catalog/src/tools/zernio.ts, packages/contracts (zernio.json, openapi.json), packages/catalog/test/zernio-v1-guard.test.ts, turbo.json, docs/decisions.md, docs/progress.md, comments in apps/app, packages/adapters/zernio, packages/core/src/ads, packages/db, scripts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Guard failed on a planted v1 call (planted-v1.ts:4 named) and on a stale entry (replay-webhook.ts), then passed 6/6 after both were removed.
- Catalog vitest 21 files 1913 tests pass; contracts vitest 2 files 16 tests pass; generate.ts reports no drift; tsc --noEmit passes for catalog, adapters, db, core, app; Biome clean on all changed files.
- Independent Sonnet review: no correctness issue; three low gaps, two fixed (regex terminators, turbo inputs vs scan roots), one documented in D1276 (mcp-inspector-check.sh is a test script and not read).
- After the review fixes: guard 7/7, a planted v1 call in apps/app/src fails it with file and line; catalog 21 files 1914 tests pass; catalog tsc and Biome clean.
- Inspector 3b14: bash -n passes; its node check run on sample answers passes not_set_up and the social link, fails the old zernio link and not_found; app test "a business with no Zernio account" 1 passed; guard 7/7.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T15:19:31.2161521+05:00 — Task claimed.
- 2026-12-18T15:19:31.8913917+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T15:19:49.5049724+05:00 — Task rebound: Session worktree created by the app; planned path never created
- 2026-12-18T15:33:29.3025499+05:00 — Four local commits on feat/zernio-v2-guard; not pushed, no PR until the parent session relays the approval.
- 2026-12-18T15:36:39.1768021+05:00 — Handoff: five local commits on feat/zernio-v2-guard, not pushed. PR body draft in the parent session notes folder (pr-body-thecmo-291-a.md). Push and draft PR wait for the parent to relay Himesh approval.
- 2026-12-18T15:42:37.5048869+05:00 — Handoff: six local commits, head d07502454, not pushed. Steps 3b7 and 3b8 of the inspector still expect /app/connections/zernio (reported, not changed).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
