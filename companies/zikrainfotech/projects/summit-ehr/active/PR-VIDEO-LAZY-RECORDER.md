<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PR-VIDEO-LAZY-RECORDER",
  "title": "PR video recorder starts only when its MCP tools are used",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr-video-lazy-recorder",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr-video-lazy-recorder",
  "claimId": "fa97d4e9-3ecd-486f-a926-720bf44ec9c3",
  "startedAt": "2026-10-30T21:17:39.3143241+05:00",
  "updatedAt": "2026-10-30T21:26:22.6753080+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Only #349 (umbrella, do not merge) touches scripts/pr-video; the rest are keyword matches. This adds a lazy MCP proxy to the already-merged kit on dev.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PR-VIDEO-LAZY-RECORDER: PR video recorder starts only when its MCP tools are used

## Summary
<!-- engineering-memory:summary:start -->
Claude Code and Codex sessions no longer start the PR video recorder container; it runs only while an assistant uses the PR video tools.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Every Claude Code or Codex session in the repo started a summit-pr-video recorder container (2 CPU / 2 GB cap) and kept it for the whole session, even when nobody recorded a video.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
cli.mjs mcp ran docker run for the e2e MCP server directly with inherited stdio, and setup registers that command in .mcp.json and .codex/config.toml, so the client's MCP startup started the container.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Host-side stdio proxy (lib/mcp.mjs) instead of disabling the server: tools stay listed in every session, and the container starts on first real use; disabling would need /mcp toggles and restarts.
- Handshake and list answers cached in .tmp/summit-pr-video/v3/mcp-catalog.json, keyed by imageId and protocolVersion; a cache miss starts the recorder once to fill it.
- Requests before initialize (Claude Code's server/discover probe) get -32601 locally, the same answer the recorder gives.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. cli.mjs mcp now runs proxyMcp: starts the recorder on the first tool or resource call, replays the client's initialize, stops it 30 s after the last answer when no browser session is open.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- scripts/pr-video/lib/mcp.mjs, scripts/pr-video/tests/mcp.test.mjs, scripts/pr-video/cli.mjs, scripts/pr-video/README.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- node --test (mcp, cli, runner) and bun test (mcp) pass; biome check clean on edited files.
- Real recorder: warm-cache handshake 0 container starts; a tools/call started one recorder that stopped about 30 s later.
- claude -p and codex exec, twice each with the new server: 0 recorder starts, PR video tools still listed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-30T21:17:39.3143241+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
