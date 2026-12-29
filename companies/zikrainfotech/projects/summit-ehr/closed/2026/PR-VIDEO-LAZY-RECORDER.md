<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PR-VIDEO-LAZY-RECORDER",
  "title": "PR video recorder starts only when its MCP tools are used",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr-video-lazy-recorder",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr-video-lazy-recorder",
  "claimId": "fa97d4e9-3ecd-486f-a926-720bf44ec9c3",
  "startedAt": "2026-10-30T21:17:39.3143241+05:00",
  "updatedAt": "2026-12-29T22:26:29.5128242+05:00",
  "completedAt": "2026-10-30T21:58:07.4685213+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Only #349 (umbrella, do not merge) touches scripts/pr-video; the rest are keyword matches. This adds a lazy MCP proxy to the already-merged kit on dev.",
  "changeRequest": {
    "provider": "github",
    "id": "547",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/547",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/pr-video-lazy-recorder",
    "title": "fix(pr-video): stop registering the MCP server in setup",
    "updatedAt": "2026-11-04T12:07:42Z",
    "mergedAt": "2026-11-04T12:07:39Z",
    "closedAt": "2026-11-04T12:07:39Z"
  }
}
engineering-memory:metadata:end -->

# PR-VIDEO-LAZY-RECORDER: PR video recorder starts only when its MCP tools are used

## Summary
<!-- engineering-memory:summary:start -->
Claude Code and Codex sessions no longer start the PR video recorder container by default; setup stops registering the summit-pr-video MCP server.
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
- Codex second opinion (gpt-6.1-sol, medium) found 2 real issues: EOF during a stalled handshake skipped stop(), and client ids with the proxy prefix were swallowed; both fixed with tests, second pass found no blocking issues.
- User rejected the 400-line lazy proxy as too much code; replaced it with no MCP registration in setup (+18/-185 vs dev). MCP tools are only for the skill's optional exploration step.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. cli.mjs mcp now runs proxyMcp: starts the recorder on the first tool or resource call, replays the client's initialize, stops it 30 s after the last answer when no browser session is open.
2. Setup no longer registers the MCP server; installClients and its merge code and tests removed; README and skill show the claude --mcp-config and codex -c commands.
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
- After the switch: node --test (clients, setup, cli, workflow: 13 pass), bun test (clients, setup: 8 pass), biome clean; the README commands load the 4 tools in claude -p and codex exec, and no flag loads none.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-30T21:17:39.3143241+05:00 — Task claimed.
- 2026-10-30T21:32:54.2953352+05:00 — PR #547 opened against dev; handoff for review.
- 2026-10-30T21:58:07.4685213+05:00 — Task closed as superseded: Moved to ticket SDEV-475 (Remove PR Video MCP), which now holds PR #547.
- 2026-12-29T22:26:29.5128242+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude Code and Codex sessions no longer start the PR video recorder container by default. Setup used to register the `summit-pr-video` MCP server in `.mcp.json` and `.codex/config.toml`. Every assistant session in the repo then started the server, and the server started a recorder container that stayed up for the whole session. Setup now registers nothing. The skill's prepare, record and publish steps still start the recorder only while they run.

## Review order

1. `scripts/pr-video/lib/setup.mjs`: setup no longer writes the MCP configs or adds them to `.git/info/exclude`.
2. `scripts/pr-video/lib/clients.mjs`: the config-merging code is removed; only the e2e config text stays.
3. `scripts/pr-video/tests/setup.test.mjs`, `clients.test.mjs`: setup writes no MCP config and leaves an existing one untouched; the merge tests are gone with their code.
4. `scripts/pr-video/README.md`, `.agents/skills/summit-pr-video/SKILL.md`: how to start a session with the tools for live exploration.

## Review notes

- Only the skill's optional live exploration step uses the MCP tools. For that step, the README shows one command each for Claude Code and Codex that starts a session with the server. The recorder then runs until that session ends.
- Existing installs keep their old entry until someone deletes it from `.mcp.json` and `.codex/config.toml`. The README says so. I did not add automatic cleanup code for a one-time local edit.
- The first commit tried a lazy MCP proxy that kept the tools in every session. The second commit replaces it, because it was too much code for this problem. Squash on merge to keep one commit.

<!-- engineering-memory:change-description:end -->
