<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-CONNECT",
  "title": "Zernio v2: connect, accounts and files",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-c-connect",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-connect-16db70",
  "claimId": "434d6c0e-6dc9-43c9-a019-1bdd4f9d8016",
  "startedAt": "2026-12-17T17:25:24.8376542+05:00",
  "updatedAt": "2026-12-17T17:59:38Z",
  "completedAt": "2026-12-17T17:59:38Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 1 group of THECMO-215 plan rev 4 (connect, accounts, files); earlier THECMO-215 records cover client, posts, inbox, webhooks",
  "changeRequest": {
    "provider": "github",
    "id": "786",
    "url": "https://github.com/marzigo/marzigo/pull/786",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/zernio-v2-c-connect",
    "title": "THECMO-215 (4): Zernio v2 connect, accounts and files",
    "updatedAt": "2026-12-17T17:59:40Z",
    "mergedAt": "2026-12-17T17:59:38Z",
    "closedAt": "2026-12-17T17:59:38Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-215-CONNECT: Zernio v2: connect, accounts and files

## Summary
<!-- engineering-memory:summary:start -->
Zernio connect, accounts and files calls moved from API v1 to v2 (PR 786, THECMO-215 group 4); owners see no change, v1 ends 2027-03-07.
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
- 2026-12-17T17:25:24.8376542+05:00 — Task claimed.
- 2026-12-17T17:25:25.6259959+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-17T17:25:45.9486828+05:00 — Task rebound: Desktop session worktree; claimed with a planned path never created
- 2026-12-17T18:23:54.6737392+05:00 — 2026-12-17 checks: adapters 1751 tests pass; apps/app social, connections and tools suites pass; jobs zernio files pass; turbo typecheck 20 of 20; biome clean; pnpm contracts no drift; no /v1/ paths left in the four adapter files
- 2026-12-17T18:35:18.2021075+05:00 — Reviewer pass: 3 defects fixed (hostedSelection on hosted connects, running disconnect not marked removed, unknown disconnect outcome is status_unknown). Decisions D1210 to D1215. Head 7c482366d, not pushed.
- 2026-12-17T18:53:51.6068818+05:00 — Merged origin/main (D1205 parking, THECMO-288); disconnect unparks first on v2; head d91516ed8, not pushed
- 2026-12-17T19:20:39.0336045+05:00 — PR 786 opened; Sonnet review fixes pushed (pick tenancy, lost pick reply, createProfile recovery, decisions renumbered D1219 to D1224); head c501ef5b7
- 2026-12-17T19:57:09.3020732+05:00 — Checks run: turbo typecheck 20 of 20; adapters 1774 tests; apps/app social 189, connections 42, drive-accounts 19; jobs zernio and connect-cleanup 29; pnpm contracts no drift; biome clean. e2e not run locally.,Sonnet review: 6 findings fixed (pick tenancy by profile, lost pick reply recovery, createProfile recovery, D1213 and D1210 wording, decisions renumbered D1219 to D1224),Handoff: draft PR 786 head 37470ae22 after merging main; waits for PR 785 to merge, then merge main again (shared fake and routes.ts), rerun checks, push once. Parent session marks ready and merges.
- 2026-12-17T22:33:20.0266349+05:00 — PR 786 is ready; the parent session merges it on Himesh's yes,Main moved 4 times (PRs 787 to 790) and caused docs-only conflicts in decisions.md and progress.md, resolved by keeping both sides,e2e failed once on head 33e1e250c in sign-in setup and Library large-video; both are outside this PR (no tests changed, no Zernio or connect files involved) and the same code passed on f9d1435b6,MCP Inspector failed once on head 1a815dfcd at the sign-in test 'the signed-in person has no business'; reported by the parent session as outside this PR (sign-up does not call Zernio) and passed on 3 earlier heads,Main merged again with PR 781 (setup flow, no conflicts); new head 087fecd6c is on a full CI run
- 2026-12-17T17:59:38Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

No release note: nothing visible changed.

Zernio's API v1 ends on 2027-03-07. This moves the connect, accounts and files calls to API v2 (THECMO-215, group 4). Tool contracts do not change (`pnpm contracts`: no drift).

- Profiles tie to their business by `externalId` (`marzigo-business-<orgId>`). The create key `cmo-profile-<orgId>` is unchanged. Stored profile and account ids keep working.
- Every connect is `POST /v2/connections` with a strict body per platform. Platforms that can show a pick send `hostedSelection: true`, so the service's own picker runs as on v1. Google Analytics and Search Console keep Marzigo's picker, now on the connection id.
- Bluesky, Telegram and the Discord channel pick are on v2. A write is never sent twice: a 5xx on a write is `status_unknown`.
- Disconnect is `DELETE /v2/accounts/{id}` with a 10 minute key, and follows the job. A job still running is not marked removed; an unreadable outcome is `status_unknown`. D1205 (unpark before removing a parked account) still applies.
- Files creates carry an Idempotency-Key built from the approval.
- 0 `/v1/` paths are left in `accounts.ts`, `chat-connect.ts`, `files.ts` and `account-client.ts` (about 29 before).
- New exports for the ads group to reuse in wave 2: `startConnection`, `readConnection`, `completeConnection`, `listAccountRows`.
- Decisions: D1219 to D1224.

## How to test

```bash
pnpm contracts
npx turbo run typecheck --concurrency=1
cd packages/adapters && npx vitest run
cd apps/app && npx vitest run test/social test/connections test/tools/drive-accounts.test.ts test/tools/import-accounts.test.ts test/tools/social-chat-networks.test.ts
cd apps/jobs && npx vitest run test/zernio.test.ts test/connect-cleanup.test.ts
```

Run on this branch at its merge with `origin/main`: typecheck 20 of 20, adapters 1771 tests, `apps/app` 22 files and 804 tests, jobs and parking suites, contracts no drift. e2e was not run locally.

## Follow-ups

- `listPendingItems` and `selectPendingItem` in `google-data.ts` are dead now. Wave 2 can delete them.
- `calendar.ts` events and list stay on v1.
- `GET /v1/accounts` and `/v1/connect/:platform/ads` stay in the shared fake for the ads group.
- A Telegram code asked before the move reads as expired (codes live 15 minutes).
- The v2 Shopify body has no `reconnectAccountId`, so a Shopify reconnect link omits it.

- The v2 return sends `error_message`, not `error_reason`.
- A Drive file save that is retried after a lost reply answers `status_unknown` (its upload url differs, so the key is refused). No duplicate is made. A folder create replays.

## Open questions

- Does `GET /v2/profiles/{id}` return `description` for profiles made on v1? The code accepts either `externalId` or the old description.
- Is a Search Console option's `id` the site URL? `data-pick.ts` uses it as both the name and the stored site.

## Live checks for Himesh

1. `GET /v2/accounts/<stored v1 id>`, including a login with several ad accounts.
2. `GET /v2/profiles/<id>` returns `description`.
3. A real Telegram code and its status on v2.
4. A hosted connect return carries `connectionId` and `accountId`.
5. A Google or Microsoft health check returns `scopeAreas`.
6. Real WordPress failure behaviour: a `failed` connection or an HTTP error.
7. A Search Console option's `id` is the site URL.
8. A Discord or Slack hosted connect shows the service's picker and returns with an `accountId`.

Staging has no Zernio webhooks, so webhook-driven parts are proven only by unit and route tests.

## Merge order

This PR and the ads PR (#785) both edit `packages/testing/src/handlers/zernio.ts` and `apps/app/src/zernio/routes.ts`. Whichever merges second must merge main again.

## Plan updates

Plan updates: none

<!-- engineering-memory:change-description:end -->
