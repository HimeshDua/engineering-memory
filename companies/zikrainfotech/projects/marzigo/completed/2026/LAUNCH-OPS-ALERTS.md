<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-OPS-ALERTS",
  "title": "Vendor alerts, daily cron alerts, ledger check, health rate limit",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/ops-alerts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-ops",
  "claimId": "a8a2a25f-2e84-47e3-87cb-725a484f18ee",
  "startedAt": "2026-12-14T18:08:47.1191460+05:00",
  "updatedAt": "2026-12-14T19:43:09Z",
  "completedAt": "2026-12-14T19:43:09Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix for one area; files kept apart from open PRs 720 to 725 and the other launch branches",
  "changeRequest": {
    "provider": "github",
    "id": "739",
    "url": "https://github.com/marzigo/marzigo/pull/739",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "launch/ops-alerts",
    "title": "Launch ops: alerts before customers notice, a daily wallet check, health rate limit",
    "updatedAt": "2026-12-14T19:43:12Z",
    "mergedAt": "2026-12-14T19:43:09Z",
    "closedAt": "2026-12-14T19:43:09Z"
  }
}
engineering-memory:metadata:end -->

# LAUNCH-OPS-ALERTS: Vendor alerts, daily cron alerts, ledger check, health rate limit

## Summary
<!-- engineering-memory:summary:start -->
The Marzigo team now hears when media tools stop on the OpenRouter key, when Zernio keeps failing, when a daily job fails once, or when a wallet drifts from its ledger, before customers report it.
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
- D1152: OpenRouter key limit and 402 send one throttled ops alert; told claim only when sent,D1153: Zernio vendor errors counted per UTC hour in KV, alert at 10,D1154: cron steps carry a cadence; daily steps alert on first failure,D1155: daily read-only wallet vs ledger check at 06:29 UTC, one alert for up to 20 wallets,D1156: /health/deep limited to 120 a minute per IP via RL_IP,D1157: new-wallet brake report SQL and manual data requests runbook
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
- Worker: core ops-alert 12 reconcile 1 brake 2, adapters openrouter 56, app media-openrouter 214 health 7, jobs vendor-outage+usage 6 cron 5 wallet-check 3 media-job 5, tsc and biome clean,Lead: merged main (PR 727 test_data step) at e029687d0, jobs tsc src and test, cron-steps cron wallet-check 8 of 8
- Opus high rereview: P2 burst told-claim on failed send, P2 runbook missed support, pictures and ai-raw R2 prefixes, P3 key limit named as credit, P3 Zernio count noise; all fixed; ops-alert 13, media-openrouter 214, jobs vendor-outage 3 media-job 55 cron-steps 3 support 26
- Preview e2e: sign-up credit test looked for a Payments table, but Billing lists payments as a list since the 2026-12-08 Settings redesign; test reads the list now (666f847f8); main merged; tests tsc and biome clean
- Merged main (docs only) at a2208ddd9; skills index unchanged, contracts no drift; added the release note changes/launch-ops-alerts.md (D1163)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T18:08:47.1191460+05:00 — Task claimed.
- 2026-12-14T18:08:47.7531564+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T18:42:31.8293308+05:00 — Seven commits plus a main merge pushed; draft PR 739 open; Opus high rereview running
- 2026-12-15T00:21:44.1610306+05:00 — Himesh asked to merge all six launch PRs one by one; 739 merged last with a merge commit after its check job passed
- 2026-12-14T19:43:09Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for the team

- **The OpenRouter key stopping media tools reaches the team.** A key limit or a 402 sends one ops alert (throttled per key, a failed send is not throttled), and the owner hears "media tools are paused, try later". Calls in a burst wait for the one send, so a reply says the team was told only when the alert went out. A daily media job alerts when the key has under $5 left under its spending limit. (D1152)
- **Repeated Zernio failures reach the team.** cmo-jobs counts Zernio vendor errors from the usage queue per UTC hour and sends one alert at 10 or more. Customer errors, one account's `posting_limit`, and tools that name another vendor do not count. (D1153)
- **A once-a-day cron step alerts on its first failure.** Each step has a cadence, "repeating" (the default) or "daily"; 21 daily steps are marked. (D1154)
- **Each wallet is checked against its ledger once a day.** At 06:29 UTC, one read-only query checks that held money equals the open holds and that balance plus held equals what came in minus what went out. One alert names up to 20 wallets. (D1155)
- **/health/deep is rate limited per IP.** 120 a minute through the existing `RL_IP` binding, then 429 with `Retry-After: 60`. The release soak makes about 30 a minute. (D1156)
- **New-wallet brake report and data requests runbook.** `scripts/new-wallet-brake-report.sql` lists each business the brake holds down now, for release checks. `docs/runbooks/data-requests.md` covers a manual export and delete within 30 days, with every R2 prefix that holds a business's or a person's files. No export or delete tool exists yet. (D1157)

No price change. No migration. Release note: `changes/launch-ops-alerts.md`.

## How to test

1. Tests: core `ops-alert`, `ledger/reconcile`, `ledger/new-wallet-brake-report`; adapters `openrouter`; app `health`, `tools/media-openrouter`; jobs `vendor-outage`, `usage`, `cron-steps`, `cron`, `wallet-check`, `media-job`.
2. On staging after deploy: the first `wallet_ledger` run may alert for seeded wallets that have no ledger rows (see questions).

## Checks run

- core ops-alert 12, reconcile 1, brake report 2; adapters openrouter 56; app media-openrouter 214, health 7; jobs vendor-outage and usage 6, cron-steps and cron 5, wallet-check 3, media-job (smoke, credit, key) 5.
- After the review round: core ops-alert 13, app media-openrouter 214 (a burst whose send fails says nothing about the team), social balance 7, jobs vendor-outage 3, media-job 55, cron-steps 3, support 26.
- After merging main (PR 727 added the `test_data` step): jobs `tsc` for src and test, cron-steps, cron and wallet-check 8 of 8, Biome clean.
- `tsc` clean in core, adapters, testing, app and jobs; Biome clean; no dashes.
- Not run: `pnpm check`, full suites, e2e.

## Review

Opus 5.5 high reviewed the branch: no P1. Fixed: burst callers said the team was told when the one send failed (P2); the runbook missed `support/`, `pictures/` and `ai-raw/` in R2 (P2); the low-credit alert read the key's limit, now named as such (a credit read needs a management key); the Zernio count took `posting_limit` and `local.*` tools. The wallet invariant was checked against every wallet writer and holds. Then merged main again.

## Follow-ups and questions

- main's docs/decisions.md has D1012 twice (not from this PR).
- Media jobs in the cmo-jobs Workflow that hit the key limit get the hint but no alert.
- Other adapters (dataforseo, google, composio, litescrape) still say "the Marzigo team has been told" without an alert.
- Zernio failures from cron, webhooks and mixed-vendor tools are not counted.
- Staging and Preview wallets seeded with a balance and no ledger row show as mismatched. Mute the check there, or fix the seed?
- The wallet check scans every ledger row daily. Fine at launch size.
- Owner: who builds the export and delete script behind the 30-day promise?


<!-- engineering-memory:change-description:end -->
