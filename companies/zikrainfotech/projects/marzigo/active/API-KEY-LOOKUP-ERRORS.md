<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "API-KEY-LOOKUP-ERRORS",
  "title": "A short database error must not sign an API key out",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/api-key-lookup-errors",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/priceless-lalande-90d67a",
  "claimId": "938610ed-a78a-4170-b464-7e17f18fc10b",
  "startedAt": "2026-12-29T18:31:27.3400423+05:00",
  "updatedAt": "2026-12-29T15:22:57Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 870 and 883 were checked by file and touch none of the key files; no open PR touches external-token.ts, servers.ts, api-keys.ts or v1/routes.ts; the other matches are finished work",
  "changeRequest": {
    "provider": "github",
    "id": "912",
    "url": "https://github.com/marzigo/marzigo/pull/912",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/api-key-lookup-errors",
    "title": "fix(auth): a short database error no longer makes a good API key look wrong",
    "updatedAt": "2026-12-29T15:22:57Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- PR 912 at 4328a2921: the draft check job (typecheck, lint, test, build) passed, run 52532866869. Preview, MCP Inspector and e2e are skipped on a draft.
- Full CI run 52550355454 on 4328a2921 after the PR was marked ready: typecheck, lint, test and build, Preview, MCP Inspector and e2e all passed (e2e 48 passed, 1 skipped),MCP Inspector on the Preview: a junk key and a revoked key still get 401
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T18:31:27.3400423+05:00 — Task claimed.
- 2026-12-29T18:31:28.5583064+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T18:31:42.6714220+05:00 — Task rebound: This session works in its own worktree
- 2026-12-29T18:38:08.6131180+05:00 — Built, reviewed and committed locally on fix/api-key-lookup-errors; waits for the yes from Himesh to push and open a draft PR.
- 2026-12-29T20:23:41.2996050+05:00 — PR 912 marked ready with the owner yes; all checks green; waiting for a separate yes to merge
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
When Marzigo could not reach its database for a moment, a good API key got a 401. An AI app then asks for a new key, and a script stops. The caller now gets a 503 that says when to try again.

## What changed
- **A key that cannot be checked** gets a 503 with `Retry-After: 5` on `/mcp`, `/mcp/full` and `/v1`. Nothing runs.
- **A failed cache or "last used" write** no longer refuses a key that is already proven. It is logged by the error's name only.
- **A failed cache read** goes to the database, which decides.
- **A private key sent from a web page** that cannot be turned off gets the same 503. The next try turns it off.
- **A revoked, expired, wrong or unknown key** still gets a 401.

`/v1` uses the existing 503 code, `capacity_unavailable`, so no contract changes. The decision is D1441.

## How to test
`apps/app/test/account/key-check-failures.test.ts` breaks only the key check's own reads and writes. It covers a failed cache write, cache read, "last used" update and key read, and a revoked, expired, wrong and unknown key, on `/v1`, `/mcp` and `/mcp/full`.

Not run on a laptop: the check job here is the first run of the tests, typecheck and lint.

## Screenshots
None: no screen changed.

## Follow-ups
- A database error after the key is proven (the tool policy read, `/v1/me`, the membership read of an OAuth sign-in) still gives a 500, as before.
- After the release, look for `api_key_lookup_failed` and `api_key_side_step_failed` in the Worker logs to see how often this happens.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801143626&installation_model_id=444514&pr_number=912&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F912&variant=prove_it_works&signature=aecfabc025ceb9579e67b04b5d105b6aee5905dcd291929ca1ac69efac252fb2"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/912?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
