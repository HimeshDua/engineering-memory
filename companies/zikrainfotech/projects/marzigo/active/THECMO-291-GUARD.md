<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-GUARD",
  "title": "THECMO-291 (A): Zernio v1 guard test, v2 tool examples, stale comments",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-guard",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-guard",
  "claimId": "4fae67aa-db38-41fd-9c39-2297370210c0",
  "startedAt": "2026-12-18T15:19:31.2161521+05:00",
  "updatedAt": "2026-12-18T15:48:05.7498008+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 792 to 802 are date filters, site publish and ChatGPT ads; none touch Zernio v1 paths. PR A of the wave 3 plan; B and C touch other files.",
  "changeRequest": {
    "provider": "github",
    "id": "804",
    "url": "https://github.com/marzigo/marzigo/pull/804",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-v2-guard",
    "title": "THECMO-291 (A): v2 tool examples and a Zernio v1 guard",
    "updatedAt": "2026-12-18T10:47:34Z",
    "mergedAt": null,
    "closedAt": null
  }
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
6. 6. MCP Inspector steps 3b7 and 3b8 take /app/connections/social with or without ?business= (D1277); sample answers pass and fail as expected.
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
- 2026-12-18T15:48:05.7498008+05:00 — Merged origin/main (PR 801), reran catalog and contracts tests and the decision id scan; pushed and opened draft PR 804 at b214746e4.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- **The AI is told only v2 operations.** Since #799, `zernio_run` refuses v1 paths, but the `zernio_find` and `zernio_run` tool text still gave four v1 examples. They now name `GET /v2/metrics/posts`, `GET /v2/accounts/{accountId}/locations/{locationId}`, `GET /v2/reviews` and `GET /v2/comments`. Each is an operation `zernio_find` offers, checked with `offered()` against Zernio's v2 spec (D1275). Contract drift is this tool text only.
- **A guard keeps v1 out.** `packages/catalog/test/zernio-v1-guard.test.ts` reads the shipped source and fails on any file outside `ZERNIO_V1_ALLOWED` that names a Zernio v1 path or host, the v1 settle lookup, or the v1 webhook. It names the file and line. It also fails when an allowed file names none any more, so PRs C, D and E each delete their own entries. Other vendors' v1 APIs and Marzigo's own `/v1` API pass (D1276).
- **Turbo cannot skip it.** `turbo.json` lists the scanned folders as inputs of `@cmo/catalog#test`, and a test checks the two lists agree. The catalog suite takes about 5 s, so the extra reruns cost little.
- **MCP Inspector probes.** The three `zernio_run` probes in `scripts/mcp-inspector-check.sh` (step 3b14) used v1 names and expected the old `/app/connections/zernio` link. With a Zernio key set, both made the step fail. They now use the v2 operations of the app test "a business with no Zernio account", which proves each answer, and accept `/app/connections/social` with or without `?business=` (D1277). Steps 3b7 (`reviews_reply`) and 3b8 (`social_reply`) waited for the same old link, so they take the same check. Previews still answer `not_set_up`.
- **Comments.** 11 comments that named v1 paths for what the code does now name the v2 call, or say v1 in words where they cite a v1 source. No code change.

No release note: nothing visible changed. This merges before the next release, so the v1 examples never reach users.

## How to test

```bash
cd packages/catalog && npx vitest run test/zernio-v1-guard.test.ts
```

```bash
node packages/catalog/scripts/generate.ts
```

To see it fail: add `send(config, "GET", "/v1/posts")` to a new file under `packages/adapters/zernio/` and run the guard again.

## Allowlist today (each PR deletes its own entries)

| PR | Files |
|---|---|
| C | `packages/adapters/zernio/posts-v1-settle.ts`, `packages/adapters/zernio/index.ts`, `packages/core/src/social/settle.ts` |
| D | `apps/app/src/zernio/routes.ts`, `apps/app/src/webhooks/twin.ts`, `packages/adapters/zernio/webhook.ts`, `scripts/replay-webhook.ts` |
| E | `packages/adapters/zernio/client.ts`, `scripts/zernio-ownership-check.ts` |

The plan listed five files. Four more are on the list because the guard also tracks the settle lookup and the v1 webhook: `settle.ts`, `routes.ts` and `twin.ts` hold no `/v1/` path, so a path-only rule would have flagged their entries as stale.

## Follow-ups

- `scripts/zernio-ownership-check.ts` is a manual check on v1 paths. Rewrite it on v2 or delete it before E.
- Some tests still use v1 operation strings as plain inputs (`packages/catalog/test/free-form.test.ts`, `packages/core/test/tools/input-repair.test.ts`). The guard skips tests, and those strings change nothing.

## Checks run

- Guard: 7 of 7 pass. Failed as expected on a planted v1 call (two places) and on a stale entry, then passed after each was removed.
- Catalog vitest: 21 files, 1914 tests pass. Contracts vitest: 2 files, 16 tests pass. `generate.ts`: no drift.
- `tsc --noEmit`: catalog, adapters, db, core, app (after `wrangler types`).
- Biome: clean on every changed file.
- MCP Inspector: `bash -n` passes. Each changed check program (3b7, 3b8, 3b14), run on sample answers, passes `not_set_up` and both forms of the social link, and fails the old link. 3b14 also fails a `not_found`; 3b7 and 3b8 also fail wrong hints and another query string. App test "a business with no Zernio account": 1 passed.
- After merging `origin/main` (#801): catalog and contracts tests pass again, no contract drift, and no other branch uses D1275 to D1277.
- Independent review (Sonnet, read-only): no correctness issue; three low gaps, two fixed, one documented (the `.sh` script).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800182853&installation_model_id=444514&pr_number=804&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F804&variant=prove_it_works&signature=5c13e9de1be1db40047d6afcb1c6b96a6d44559d32704c8d49836c10de8e2bf1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/804?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
