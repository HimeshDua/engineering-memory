<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-V1-HOST",
  "title": "THECMO-291 (E): remove the Zernio v1 host",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v1-host-removal",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v1-host",
  "claimId": "f6eb0d71-9ea3-42e8-ac7c-46c0469dafc5",
  "startedAt": "2026-12-21T16:24:12.2413233+05:00",
  "updatedAt": "2026-12-21T12:54:21Z",
  "completedAt": "2026-12-21T12:54:21Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR E of THECMO-291: removes the v1 host, v1 path patterns and the ownership-check script; PR D (THECMO-291-V1-WEBHOOK) removes the webhook route in other files, E rebases on D before merge",
  "changeRequest": {
    "provider": "github",
    "id": "821",
    "url": "https://github.com/marzigo/marzigo/pull/821",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/zernio-v1-host-removal",
    "title": "THECMO-300 (E): remove the Zernio v1 host",
    "updatedAt": "2026-12-21T12:54:23Z",
    "mergedAt": "2026-12-21T12:54:21Z",
    "closedAt": "2026-12-21T12:54:21Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-291-V1-HOST: THECMO-291 (E): remove the Zernio v1 host

## Summary
<!-- engineering-memory:summary:start -->
No visible change: every Zernio call can only reach the v2 host; the v1 host, its overrides and the v1 ownership script are gone.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Zernio client still routed non-v2 paths to the v1 host and kept v1 path patterns, overrides and a v1 test fake after every call moved to v2.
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
- 2026-12-21T16:24:12.2413233+05:00 — Task claimed.
- 2026-12-21T16:24:13.0989147+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-21T16:47:58.1048565+05:00 — Built by an Opus high worker, rebased onto PR D, last v1 name removed (4 local commits, D1312). Not pushed; merges after PR D.
- 2026-12-21T17:36:22.6447103+05:00 — PR 821 retargeted to main after 820 merged; merged main in, D1312 collided with THECMO-296, moved to D1313. Owner approved merging 821 once all checks are green.
- 2026-12-21T17:54:28.7424677+05:00 — PR 821 merged 2026-12-21 12:54 UTC (merge 49bc191a9) with owner approval, all checks green. Not released yet.
- 2026-12-21T12:54:21Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-300 (Zernio webhooks v2). Part of the Zernio v2 move, THECMO-291.

PR D (#820) is merged; this PR now targets `main`.

## What changed
- `packages/adapters/zernio/client.ts` knows one host, `https://api.zernio.com` (`LIVE_BASE_URL`). `zernioFetch` refuses any path that does not start with `/v2/` before it is sent: `vendor_error`, `reason: cmo_request_bug`, logged as `zernio_request_bug` with `not_v2_path`.
- Gone: the v1 host `https://zernio.com/api`, `LIVE_V2_BASE_URL`, the `ZERNIO_BASE_URL` and `ZERNIO_V2_BASE_URL` overrides, the production host check, `ZernioConfig.baseUrl` and `v2BaseUrl`, the v1 path patterns and the v1 branches of `zernioError`. The env types in `cmo-app` and `cmo-jobs` drop both vars.
- No behaviour change for v2 calls: the same headers, Idempotency-Key rules, error mapping, cursor paging and jobs. Each removed branch only ever matched a non-`/v2/` path.
- `scripts/zernio-ownership-check.ts` is deleted. v2 reads one object by its id with no account (D221), so there is no account to probe. `scripts/zernio-run-guard-check.ts` already checks Marzigo's own ownership guard live.
- The Zernio fake (`packages/testing`) loses `ZERNIO_BASE` and its unused v1 routes. Tests move to v2 paths; a v1 path stays only where a test proves it is refused.
- `WEBHOOK_SECRET_NAME` (the v1 webhook secret name) is gone from `client.ts` and `index.ts`.
- The v1 guard (`packages/catalog/test/zernio-v1-guard.test.ts`) now has an empty allow list: no shipped file names a Zernio v1 surface. Its self-check proves the scan reads `client.ts` and `routes.ts`, since no v1 hit is left to find.
- D1313, and a progress entry.

## How to test
- `cd packages/catalog && npx vitest run test/zernio-v1-guard.test.ts`
- `cd packages/adapters && npx vitest run test/zernio test/posting-reads-d817 test/read-retry-vendors`
- `cd packages/core && npx vitest run test/zernio` plus the core tests that build a Zernio config
- `cd apps/app && npx vitest run test/tools/social-inbox.test.ts test/tools/store.test.ts test/tools/watch.test.ts`
- `git grep -n "zernio.com/api"` finds only tests that prove a v1 spec server is refused.

No release note: nothing visible changed.

## Checks run (D and E together)
- v1 guard: 7 of 7, empty allow list. Zernio adapter tests 685 of 685, core 99 of 99, app 756 of 756.
- `tsc --noEmit`: 0 errors in adapters, core, testing, app, jobs and tests.
- Independent review (Opus, read-only): PR E changes no v2 call.
- Not run locally: e2e and the full `pnpm check` (CI runs them).

## Follow-ups
- None in code. Check that no Worker has a `ZERNIO_BASE_URL` or `ZERNIO_V2_BASE_URL` var set in the Cloudflare dashboard; they are now ignored and can be deleted.

## Spec questions
- `plan/architecture/env-and-accounts.md` line 94 still names `ZERNIO_BASE_URL`. The var is gone; the plan line should drop it.

<!-- engineering-memory:change-description:end -->
