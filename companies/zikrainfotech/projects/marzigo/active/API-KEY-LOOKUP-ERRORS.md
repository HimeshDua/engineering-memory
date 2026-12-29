<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "API-KEY-LOOKUP-ERRORS",
  "title": "A short database error must not sign an API key out",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/api-key-lookup-errors",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/priceless-lalande-90d67a",
  "claimId": "938610ed-a78a-4170-b464-7e17f18fc10b",
  "startedAt": "2026-12-29T18:31:27.3400423+05:00",
  "updatedAt": "2026-12-29T18:38:08.6131180+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 870 and 883 were checked by file and touch none of the key files; no open PR touches external-token.ts, servers.ts, api-keys.ts or v1/routes.ts; the other matches are finished work",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# API-KEY-LOOKUP-ERRORS: A short database error must not sign an API key out

## Summary
<!-- engineering-memory:summary:start -->
When Marzigo cannot check an API key for a moment, the AI app or script is told to try again in a few seconds instead of being told that the key is wrong.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A short database or cache error during the API key check made Marzigo answer 401, so an AI app or a script was told that a good key is wrong.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
resolveExternalToken caught every error from resolveApiKey and returned null, which means no such key; resolveApiKey also awaited two bookkeeping writes (last_used_at and the KV put) with no guard after the key was proven.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1441: a key that cannot be checked gets 503 with Retry-After 5 on /mcp, /mcp/full and /v1, never 401; a failed cache or last used write never refuses a proven key.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A failed key or member read throws KeyCheckFailedError, which both gates answer with 503 and Retry-After 5.,The cache read, cache write, cache delete and last_used_at write are optional steps, logged by error name only.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/auth/api-keys.ts,apps/app/src/connector/external-token.ts and servers.ts,apps/app/src/v1/routes.ts,apps/app/test/account/key-check-failures.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent read-only review (Opus, high): approved, no must-fix findings; two wording fixes made in the release note and D1441.,No tests, typecheck or lint were run on the laptop; GitHub CI runs them after the push.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T18:31:27.3400423+05:00 — Task claimed.
- 2026-12-29T18:31:28.5583064+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T18:31:42.6714220+05:00 — Task rebound: This session works in its own worktree
- 2026-12-29T18:38:08.6131180+05:00 — Built, reviewed and committed locally on fix/api-key-lookup-errors; waits for the yes from Himesh to push and open a draft PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned draft PR to main: an API key that cannot be checked gets 503 with Retry-After on /mcp, /mcp/full and /v1 instead of 401; bookkeeping failures never refuse a proven key; follow-up: later database errors still give a 500.
<!-- engineering-memory:change-description:end -->
