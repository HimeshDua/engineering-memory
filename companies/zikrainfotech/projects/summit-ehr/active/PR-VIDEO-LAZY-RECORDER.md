<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PR-VIDEO-LAZY-RECORDER",
  "title": "PR video recorder starts only when its MCP tools are used",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr-video-lazy-recorder",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr-video-lazy-recorder",
  "claimId": "fa97d4e9-3ecd-486f-a926-720bf44ec9c3",
  "startedAt": "2026-10-30T21:17:39.3143241+05:00",
  "updatedAt": "2026-10-30T16:32:28Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Only #349 (umbrella, do not merge) touches scripts/pr-video; the rest are keyword matches. This adds a lazy MCP proxy to the already-merged kit on dev.",
  "changeRequest": {
    "provider": "github",
    "id": "547",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/547",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/pr-video-lazy-recorder",
    "title": "fix(pr-video): start the recorder only when its MCP tools are used",
    "updatedAt": "2026-10-30T16:32:28Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- Codex second opinion (gpt-6.1-sol, medium) found 2 real issues: EOF during a stalled handshake skipped stop(), and client ids with the proxy prefix were swallowed; both fixed with tests, second pass found no blocking issues.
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
- 2026-10-30T21:32:54.2953352+05:00 — PR #547 opened against dev; handoff for review.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude Code and Codex sessions no longer start the PR video recorder container. Before, every assistant session in the repo started one through the `summit-pr-video` MCP server and kept it for the whole session (capped at 2 CPUs and 2 GB), even when nobody recorded a video. Now the container runs only while an assistant uses the PR video tools. Nothing changes in how the skill or the tools are used, and existing installs pick this up without re-running setup.

## Review order

1. `scripts/pr-video/lib/mcp.mjs`: the new host-side MCP proxy.
2. `scripts/pr-video/cli.mjs`: `mcp` now runs the proxy instead of starting the recorder directly.
3. `scripts/pr-video/tests/mcp.test.mjs`: tests against a fake recorder.
4. `scripts/pr-video/README.md`: one paragraph on the new start and stop behaviour.

## Review notes

- The proxy answers `initialize` and the list methods (`tools/list`, `resources/list`, `resources/templates/list`, `prompts/list`) from `.tmp/summit-pr-video/v3/mcp-catalog.json`. The cache is keyed by recorder image ID and protocol version, because Claude Code and Codex ask for different versions. A cache miss starts the recorder once to fill it.
- The first real request, such as `tools/call` or `resources/read`, starts the recorder. The proxy replays the client's own `initialize`, so the recorder sees the real client capabilities.
- The recorder stays up while it owes an answer or a browser session is open (between a successful `open_session` and `close_session`). After that it stops when 30 seconds pass with no request. If the recorder exits, every request it did not answer gets an error.
- Claude Code sends a `server/discover` probe before `initialize`. The recorder answers it with "Method not found", so the proxy gives the same answer without starting the recorder.
- The proxy's own requests to the recorder use random IDs, so no client request ID can collide with them.
- The alternative was to register the server as disabled. That hides the tools until someone toggles `/mcp` (Claude) or edits the config and restarts (Codex), so I did not use it.
- It still uses `recorder()` from `runner.mjs`, so container naming, limits, signal cleanup and `docker rm -f` stay as they were.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/547?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795969947&installation_model_id=432349&pr_number=547&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F547&signature=db9a06869325ce265aeae4dc61b6b43c49ddbfc5d0fae764ebbf8634c1eba2bf"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
