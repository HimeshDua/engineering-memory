<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-475",
  "title": "Remove PR Video MCP",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr-video-lazy-recorder",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr-video-lazy-recorder",
  "claimId": "b2fb3ea0-3d6f-43b2-957d-88cfc63a8888",
  "startedAt": "2026-10-30T21:58:56.4068588+05:00",
  "updatedAt": "2026-11-04T12:07:39Z",
  "completedAt": "2026-11-04T12:07:39Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Successor of superseded PR-VIDEO-LAZY-RECORDER (same PR #547). #530 and #531 are SDEV-447 portal PRs that only match keywords.",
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

# SDEV-475: Remove PR Video MCP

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
PR video setup registered the summit-pr-video MCP server in .mcp.json and .codex/config.toml; clients start registered servers at session start, and the server ran docker run for the recorder right away.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Remove the auto-registration instead of a lazy MCP proxy: the user rejected the 400-line proxy as too much code; the final diff is +18/-185 vs dev.
- MCP tools serve only the skill's optional exploration step; prepare, record and publish are CLI commands that start the recorder only while they run.
- No automatic cleanup of old local entries; the README tells existing installs to delete them (one-time local edit).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Setup no longer registers the MCP server or excludes .mcp.json/.codex/config.toml; installClients and its merge code and tests removed; README and skill show the claude --mcp-config and codex -c commands.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- scripts/pr-video/lib/setup.mjs, lib/clients.mjs, tests/setup.test.mjs, tests/clients.test.mjs, README.md, .agents/skills/summit-pr-video/SKILL.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- node --test (clients, setup, cli, workflow: 13 pass) and bun test (clients, setup: 8 pass); biome clean on edited files.
- README commands load the 4 PR video tools in claude -p and codex exec; a session without them loads none; no recorder left after the sessions ended.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-30T21:58:56.4068588+05:00 — Task claimed.
- 2026-10-30T21:59:46.9819577+05:00 — Moved from PR-VIDEO-LAZY-RECORDER (superseded); PR #547 holds both commits, squash on merge.
- 2026-10-30T22:00:58.1986125+05:00 — Removed the summit-pr-video entry from the main checkout's local .mcp.json and .codex/config.toml (backup in .tmp/backups/sdev-475-mcp-20261030); a fresh main-checkout session loads no PR video tools and starts no recorder.
- 2026-10-30T22:01:03.2003205+05:00 — Four worktrees still hold a local entry: pr-video-lean-proof, pr-video-teammate, pr-video-setup-fixes, sdev-457-summi-universal.
- 2026-10-30T22:04:49.3572258+05:00 — Ready for review: PR #547 open against dev, waiting for reviewer; squash on merge.
- 2026-10-30T23:10:30.6839857+05:00 — Live check 2026-10-30 23:10: PR #547 open, CI green, no review yet.
- 2026-11-04T12:07:39Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/1gL-ZmpZLHxzmo6hqn6B3GqeYVGNfoOeluF4viGkG9E0/play?usp=sharing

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
