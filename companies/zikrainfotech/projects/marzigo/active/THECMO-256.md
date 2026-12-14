<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-256",
  "title": "Gemini tool call payload issue",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-256-gemini-payload",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/mcp-one-text-block",
  "claimId": "054c97a3-e992-415b-9c2d-1fcad21c4b11",
  "startedAt": "2026-12-15T00:54:45.8292262+05:00",
  "updatedAt": "2026-12-15T01:10:17.9480746+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword-only matches (PR 537 is website edits); MCP-ONE-TEXT-BLOCK is this same work, closed as superseded by THECMO-256",
  "changeRequest": {
    "provider": "github",
    "id": "751",
    "url": "https://github.com/marzigo/marzigo/pull/751",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-256-gemini-payload",
    "title": "THECMO-256: send every MCP reply as one text block (D1168)",
    "updatedAt": "2026-12-14T20:10:05Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-256: Gemini tool call payload issue

## Summary
<!-- engineering-memory:summary:start -->
Gemini now reads every Marzigo tool reply in full; before, it saw only a call id after each step and could not read business context, Library or results.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sami reported (2026-12-15, Z360 org) that every successful Marzigo MCP call in Gemini returned only 'call_id: <id>' to the model; errors came through whole. Himesh saw the same on image generation.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
mcpResult (apps/app/src/registry/results.ts) sent a direct reply as several text blocks: body JSON, cost line, hint, then 'call_id: <id>' (D1047, THECMO-219, shipped v0.2.89). Gemini hands the model only the last text block. Error envelopes were one block, so they worked; a charged envelope (catalog_write) also had a second cost block.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1168: one text block per reply, JSON first so structuredContent-less clients still parse line 1; structuredContent and _meta unchanged.,Swept every MCP builder: prompts send one message, JSON-RPC errors carry no content, the Z360 client reads content[0] or structuredContent per its contract. No other multi-block path.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. A direct reply is one text block: body JSON on line 1, then cost line, hint, call_id line.,2. An envelope reply drops its duplicate cost block; the envelope JSON already holds cost.line, hint and call_id.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/registry/results.ts (mcpResult, the only MCP tool reply builder),apps/app/test/tools/usage-list.test.ts and apps/app/test/gateway/call-path.test.ts,docs/decisions.md D1168, docs/progress.md, changes/fix-thecmo-256-gemini-payload.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New tests failed first (4 failures: content had 2 to 4 blocks), committed before the fix.,After fix: usage-list and call-path tests 32/32; connector, gateway, approvals and dataforseo-own 18 files, 208 tests pass.,apps/app typecheck (wrangler types, tsc src and test) exit 0; biome clean on changed files.,Staging marzigo_start before the fix: Claude Code showed the body without the call_id line, so Claude Code also drops extra blocks (reads content[0] or structuredContent; not settled).
- Independent review: Codex CLI not logged in, so no Codex review happened; native Sonnet/medium read-only reviewer found no findings (two P3 notes, no change needed).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T00:54:45.8292262+05:00 — Task claimed.
- 2026-12-15T00:54:46.3699501+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T00:54:59.2983341+05:00 — Task rebound: Work started under MCP-ONE-TEXT-BLOCK in this worktree before Himesh named the ticket
- 2026-12-15T01:08:00.5462660+05:00 — Fix and tests committed on fix/thecmo-256-gemini-payload (3 commits, not pushed); waiting for Himesh to approve push and draft PR.
- 2026-12-15T01:10:17.9480746+05:00 — Merged origin/main (docs append conflict with D1166, kept both), pushed, opened draft PR 751.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Gemini now reads every Marzigo tool reply in full. Before this, its model saw only `call_id: <id>` after each successful call, so it could not read business context, memory, the Library, usage or catalog results (reported by Sami on 2026-12-15, and seen on image generation).

## What changed

- **Cause:** `mcpResult` sent a direct reply as several text blocks: the body JSON, the cost line, the hint, then `call_id: <id>` (D1047). Gemini hands its model only the last text block. Errors worked because they were one block.
- **Direct replies:** now one text block. Line 1 is the body as JSON, then the cost line of a paid result, the hint and the call id.
- **Envelope replies** (`catalog_read`, `catalog_write`, every error): the extra cost block is gone. The envelope JSON already holds `cost.line`, `hint` and `call_id`. A charged `catalog_write` had the same bug: Gemini saw only the cost line.
- `structuredContent` and `_meta` do not change.
- **Sweep:** `mcpResult` is the only builder of MCP tool reply content. The `onboard` prompt sends one message, JSON-RPC errors carry no content, and the Z360 client reads Z360's replies as its contract says. No other path splits a reply.
- D1168 (amends D1047), a release note and a progress line.

## How to test

1. `cd apps/app && npx vitest run test/tools/usage-list.test.ts test/gateway/call-path.test.ts`. The tests landed in the first commit, before the fix, and failed there (`expected [...] to have a length of 1 but got 2`).
2. On the Preview, add the connector in Gemini and call `context_get` or `marzigo_start` for a test business. The model can now name the business and read its sections.

## Checks run

- The two changed test files: 32 tests pass, rerun after merging `origin/main`.
- `test/connector`, `test/gateway`, `test/approvals` and `test/tools/dataforseo-own.test.ts`: 18 files, 208 tests pass.
- `apps/app` typecheck (`wrangler types`, `tsc` on src and test) and Biome on the changed files.
- Not run locally: the full `pnpm check`. CI runs it.
- Review: Codex was not logged in, so no Codex review happened. A read-only Claude Sonnet review found nothing to fix.

## Follow-ups

- Claude Code also hid the `call_id` line on staging before this fix. After this deploys, call `marzigo_start` from Claude Code. If `call_id:` is still missing, Claude Code reads only `structuredContent`, and the cost line, hint and call id would need a place there (a contract change for every tool).

No screenshots: no screen changed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799871004&installation_model_id=444514&pr_number=751&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F751&variant=show_it_working&signature=20ead41d925557770943b32267e4055bee91618269f2e9ca73ee34e9489270ca"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/751?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
