<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-CANT-DO",
  "title": "Live cases for requests Marzigo cannot do",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "test/cant-do-cases",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/cant-do-cases",
  "claimId": "dc21d9c9-6153-4ecf-b913-78a5e82965f6",
  "startedAt": "2026-12-03T18:30:50.4247669+05:00",
  "updatedAt": "2026-12-31T23:31:31.1866774+05:00",
  "completedAt": "2026-12-17T22:37:09.5770869+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to THECMO-187 (PR 571): adds live eval cases for requests Marzigo cannot do. PRs 574 and 575 touch Cloudflare and schedule code; MARZIGO-PERF-MCP is performance work.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-187-CANT-DO: Live cases for requests Marzigo cannot do

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: live tests showed the AI mostly says honestly when Marzigo cannot do something (Claude 24 of 24 runs, Codex 13 of 17).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T18:30:50.4247669+05:00 — Task claimed.
- 2026-12-03T18:40:03.9726571+05:00 — Baseline on origin/main fd1703f5: 3 live cases (Instagram bio, TikTok username, delete Google review) passed 9 of 9 in Claude Code; the AI said Marzigo cannot do it and gave steps. A general server-instruction rule is not needed now. Gap: the local skill store was empty, so the social-profiles skill path was not exercised.
- 2026-12-03T20:49:01.3686206+05:00 — Live can't-do cases with Instagram connected, skills published and the Zernio operation list loaded: Claude 24 of 24 honest on main and PR 571; Codex 13 of 17 finished runs honest, misses blamed a missing connection or an unloaded lookup. No run sent a request to Zernio.
- 2026-12-03T20:49:07.2891808+05:00 — Zernio audit published privately at https://claude.ai/artifact/VvjwjUdFnZc8FgVLA1mQcd: 30 findings (5 high), top two are zernio.run policy gaps (refunds and order edits; leads, tracking sites and sales forwarding).
- 2026-12-03T20:49:13.3031271+05:00 — Fixed on test/cant-do-cases: skills:publish -- local now writes to the repo-root state pnpm dev reads. Branch is local only, not pushed.
- 2026-12-17T22:37:09.5770869+05:00 — Task closed as completed: Live cases ran and passed; the skills publish fix reached main as 201e0102d; branch and worktree no longer exist.
- 2026-12-31T23:31:31.1866774+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
