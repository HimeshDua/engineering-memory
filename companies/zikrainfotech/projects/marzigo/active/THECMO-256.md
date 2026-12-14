<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-256",
  "title": "Gemini tool call payload issue",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-256-gemini-payload",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/mcp-one-text-block",
  "claimId": "054c97a3-e992-415b-9c2d-1fcad21c4b11",
  "startedAt": "2026-12-15T00:54:45.8292262+05:00",
  "updatedAt": "2026-12-15T01:08:00.5462660+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword-only matches (PR 537 is website edits); MCP-ONE-TEXT-BLOCK is this same work, closed as superseded by THECMO-256",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
