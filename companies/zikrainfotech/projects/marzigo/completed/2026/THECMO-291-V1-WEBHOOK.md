<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-V1-WEBHOOK",
  "title": "THECMO-291 (D): remove the Zernio v1 webhook",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v1-webhook-removal",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v1-webhook",
  "claimId": "2beac6d6-ef6a-4571-9dca-4b9b709fa754",
  "startedAt": "2026-12-21T16:17:51.1732820+05:00",
  "updatedAt": "2026-12-21T12:34:59Z",
  "completedAt": "2026-12-21T12:34:59Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR D of THECMO-291: removes the v1 webhook route and twin pairing; earlier records (B webhook gaps, C settle, A guard) are merged and named D as the next step",
  "changeRequest": {
    "provider": "github",
    "id": "820",
    "url": "https://github.com/marzigo/marzigo/pull/820",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/zernio-v1-webhook-removal",
    "title": "THECMO-300 (D): remove the Zernio v1 webhook",
    "updatedAt": "2026-12-21T12:35:02Z",
    "mergedAt": "2026-12-21T12:34:59Z",
    "closedAt": "2026-12-21T12:34:59Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-291-V1-WEBHOOK: THECMO-291 (D): remove the Zernio v1 webhook

## Summary
<!-- engineering-memory:summary:start -->
No visible change: Marzigo now takes Zernio events only on the v2 webhook, removing the v1 route that stops working in March 2027.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Zernio ends v1 on 2027-03-07. The v1 webhook route, its secret and the v1/v2 pairing stayed after the v2 webhook went live in production on 2026-12-21.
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
- 2026-12-21T16:17:51.1732820+05:00 — Task claimed.
- 2026-12-21T16:17:52.0407146+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-21T16:47:46.7655813+05:00 — Built on feat/zernio-v1-webhook-removal (4 local commits, D1311). Not pushed. Merges only after the owner deletes ZERNIO_WEBHOOK_SECRET in the vault and the v1 webhook 6ad08aea944277567a6ddd1e, after the 2026-12-24 log check.,Waiting on the owner to remove the ZERNIO_WEBHOOK_SECRET line from .dev.vars.example (agent edits of that file are blocked by permissions).
- 2026-12-21T17:36:19.4488046+05:00 — PR 820 merged by the owner on 2026-12-21 12:34 UTC (merge c2a30ad17), before the planned 24 December cutover; not released yet (latest v0.2.102).
- 2026-12-21T12:34:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-300 (Zernio webhooks v2). Part of the Zernio v2 move, THECMO-291. Stack: this PR (D), then PR E, #821 (`feat/zernio-v1-host-removal`), on top.

**Do not merge yet.** This merges only after the owner removes `ZERNIO_WEBHOOK_SECRET` from the vault and deletes the v1 webhook `6ad08aea944277567a6ddd1e` in Zernio (about 2026-12-24, after the overlap).

### What changed
- Marzigo receives Zernio events only on `POST /webhooks/zernio/v2`. The v1 route, the v1 signature check (`verifySignature`, `signBody`) and the `ZERNIO_WEBHOOK_SECRET` entry in `scripts/secrets-map.json` are gone.
- The v1/v2 pairing is gone: `apps/app/src/webhooks/twin.ts` and `twinKeyOf`. Every v2 delivery runs, deduped on its own event id. The v2 conversion to the v1-shaped body, the archive format and staff replay are unchanged.
- Tests build an event in the v1 body shape and send it as a signed v2 delivery (`packages/testing/src/zernio-v2-delivery.ts`, `apps/app/test/support/zernio-webhook.ts`). `pnpm replay:webhook` does the same and now needs `ZERNIO_WEBHOOK_SECRET_V2`.
- Three e2e tests that check a bad signature now post to the v2 route.
- The `zernio-v1-guard` test has no "D" entries left (D1311).
- Runbooks now describe the v2-only state.

### How to test
- `cd packages/catalog && npx vitest run test/zernio-v1-guard.test.ts`
- `cd apps/app && npx vitest run test/social test/inbox test/tools/social.test.ts test/tools/social-inbox.test.ts test/tools/watch.test.ts test/tools/schedule-alerts.test.ts test/admin/zernio-replay.test.ts test/connections/connect-return.test.ts`
- `cd packages/adapters && npx vitest run test/zernio.test.ts test/zernio-webhook-v2.test.ts`

### Before merge (owner)
1. Confirm 3 days of clean v2 deliveries in the `cmo-app` logs (about 2026-12-24).
2. In Infisical (production), delete `ZERNIO_WEBHOOK_SECRET` at `/` and its references in `/workers/app` and `/workers/jobs`. Wait for the syncs.
3. Delete the v1 webhook `6ad08aea944277567a6ddd1e` in Zernio.

The runbook `docs/runbooks/zernio-webhooks.md` has these steps, and an optional cleanup of the old `zernio_twin` pairing rows.

### Follow-ups
- PR E removes the v1 host, the v1 path patterns and `WEBHOOK_SECRET_NAME`.
- `.dev.vars.example` still lists `ZERNIO_WEBHOOK_SECRET=`: remove that line by hand.
- A v2 delivery has no sample flag, so a Zernio test balance sample is no longer marked `test: true` in the team alert.
- A v2 ad event with no ads connection now answers `unmapped` (200) where v1 answered 400.

### Checks run (D and E together)
- v1 guard: 7 of 7.
- App webhook, inbox and social tests: 25 files, 756 of 756.
- Zernio adapter tests: 25 files, 685 of 685. Core Zernio tests: 99 of 99.
- `tsc --noEmit`: 0 errors in adapters, core, testing, app, jobs and tests.
- Independent review (Opus, read-only): no correctness bugs; its runbook gap is fixed.
- Not run locally: e2e and the full `pnpm check` (CI runs them).

### Spec questions
None.

No release note: nothing visible changed.

<!-- engineering-memory:change-description:end -->
