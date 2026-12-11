<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-243",
  "title": "Tools Refusing input they could have accepted",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-243-input-repair",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-243",
  "claimId": "b214c435-e7c1-489c-bbd9-cdf36052d206",
  "startedAt": "2026-12-11T22:40:24.7172113+05:00",
  "updatedAt": "2026-12-11T18:58:35Z",
  "completedAt": "2026-12-11T18:58:35Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Gateway repair of clear argument names and shapes in callTool parse; THECMO-229 is a Seedance video investigation and historical tasks changed wording, not input parsing",
  "changeRequest": {
    "provider": "github",
    "id": "711",
    "url": "https://github.com/marzigo/marzigo/pull/711",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-243-input-repair",
    "title": "THECMO-243: Tools refusing input they could have accepted",
    "updatedAt": "2026-12-11T18:58:38Z",
    "mergedAt": "2026-12-11T18:58:35Z",
    "closedAt": "2026-12-11T18:58:35Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-243: Tools Refusing input they could have accepted

## Summary
<!-- engineering-memory:summary:start -->
AI tool calls with a known other field name or shape now run instead of being refused, and the reply tells the AI the right shape.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Production usage log: 314 schema refusals over 33 days across 30 businesses, about 150 a known wrong field name or single-vs-list shape; since v0.2.89, 31 in 18 hours, led by zernio_run path at top level (10 calls).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
callTool parse() refuses any schema mismatch; tools name one idea differently (query vs q, date_ranges vs since, id vs tool) and catalog_search output says id while catalog_read wants tool.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- One data-only repair table per catalog id at the gateway, used only after a failed parse; rules never overwrite a sent field; cap only read waits and limits.,Repairs are named in the reply hint and logged as input_repaired; schemas and contracts unchanged except an additive tool field in catalog_search results.,Plan: .tmp/plans/2026-12-11-thecmo-243-input-repair.md in the main checkout.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Repair table INPUT_REPAIRS (packages/catalog/src/repairs.ts) and pure repairInput (packages/core/src/tools/repair.ts), tried in callTool parse() after a failed schema check; hint names each repair; tool_input_repaired log (D1074, commit 2405c7cfb).
2. 2. Review fixes (00f8583e5): catalog_read and catalog_write resolve a dotless name as its MCP wire name; removed the unevidenced zernio.run body rule; uncopyable args skip the repair.,3. CI fix (59d890304): media_jobs test now refuses wait_seconds -5 and checks that 60 runs capped to 25.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/catalog/src/repairs.ts (new rule table), packages/catalog/src/index.ts,packages/core/src/tools/repair.ts (new), call.ts parse and hint, dispatch.ts wire names, metrics.ts tool_input_repaired, types.ts inputRepairs dep,packages/core/test/tools/input-repair.test.ts (new), apps/app/test/tools/media-jobs.test.ts, docs/decisions.md D1074, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core input-repair.test.ts 31 passed (callTool rules, conflict, approval, idempotency, table vs real schemas, 17 production shapes).,core text-booleans, required-field, input-refused-log, renamed-tools, gates, batch, failures, installed-plugin: 107 passed; catalog vitest 1904 passed; tsc core and catalog clean; Biome clean on changed files.
- Codex gpt-6.2-sol high review: no approval or idempotency bypass; fixed wire-name catalog_read, removed unevidenced zernio body rule, uncopyable args skip repair (commit 00f8583e5); rejected GA realtime dates and native prompt hint as pre-existing behaviour.,After fixes: core input-repair, renamed-tools, batch, gates, paid, catalog, skills, task-budget tests 248 passed; tsc core clean.
- PR 711 first CI run: 1 failure, media-jobs.test.ts expected wait_seconds 60 refused (intended change); all other 4758 tests passed. Fixed test passes locally (17 passed); second CI run pending.
- PR 711 check job 'Typecheck, lint, test and build' passed on 59d890304; merged on the owner's ask with a merge commit.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T22:40:24.7172113+05:00 — Task claimed.
- 2026-12-11T22:40:25.3160632+05:00 — Unplanned: not tied to a project goal
- 2026-12-11T23:24:02.3891986+05:00 — Draft PR 711 open; owner asked to merge as soon as the check job is green; watcher running on 59d890304.
- 2026-12-11T23:44:24.6157241+05:00 — Check job passed on 59d890304, but main moved (PR 710) and PR 711 conflicted in docs/progress.md; merged origin/main (c8bc24511), kept both lines, D1074 still unique; input-repair tests 33 passed; CI rerunning, merge on green.
- 2026-12-11T18:58:35Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When an AI sends a tool call with a known wrong field name or shape, Marzigo now runs it and tells the AI the right shape. Before, it refused the call and the AI had to try again.

- A call refused by its tool's input schema tries that tool's repair rules (`packages/catalog/src/repairs.ts`): read a field as another name (`id` as `tool`, `query` as `q`, `path` as `arguments.path`), wrap one value into a list, lower a read wait to its most (`wait_seconds` to 25), or read two dates as one range. It checks the schema again and runs the call when that passes.
- The reply's hint names each repair: `Marzigo read "id" as "tool". Send these names and shapes next time.` Workers Logs keep `tool_input_repaired` (field names only, never values).
- `catalog_read` and `catalog_write` read a tool name with no dot as its MCP wire name (`library_search`).
- A rule never overwrites a field the call sent. A call that passes today is never touched. A call that still fails is refused with the problems of the call as sent.
- The approval and the idempotency key bind the repaired input, so either name redeems one yes.
- Schemas, the MCP tool list and the contracts are unchanged.

Decision: D1074.

## Why

Production usage log (read-only, 2026-11-09 to 2026-12-11): 314 calls refused by an input schema across 30 businesses, about 150 of them a known other name or shape. Since v0.2.89 (18 hours), 31 schema refusals, led by `zernio_run` with `path` outside `arguments` (10 calls, 3 businesses). Every rule comes from those refusals.

## How to test

- `cd packages/core && npx vitest run test/tools/input-repair.test.ts`: 31 tests. Each rule kind through `callTool()`, a conflict case, approval and idempotency, wire-name `catalog_read`, the real table against the real schemas, and 17 shapes seen in production.
- Checks run locally: core input-repair, renamed-tools, batch, gates, paid, catalog, skills and task-budget tests (248 passed); text-booleans, required-field, input-refused-log, failures and installed-plugin (passed); catalog package vitest (1904 passed); `tsc` for core and catalog; Biome on the changed files. Full `pnpm check` not run locally; CI runs it.
- Independent review: Codex gpt-6.2-sol, high effort. No approval or idempotency bypass found. Fixed: wire names in `catalog_read`, an unevidenced `zernio.run` `body` rule removed, uncopyable arguments skip the repair. Not changed: GA4 realtime ignoring dates and native approval prompts without the hint, since a correctly named call behaves the same way today.

No release note: owners see nothing new; the AI gets a hint line.

## Follow-ups

- Defaults for required choices (Search Console `action`, reviews.list `platform`): they change what a call does, so they need their own card.
- One naming style across tools (`q` and `query`, `since` and `date_ranges`) through the D470 rename table.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/711?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
