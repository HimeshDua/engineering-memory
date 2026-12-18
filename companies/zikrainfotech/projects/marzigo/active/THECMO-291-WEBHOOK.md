<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-WEBHOOK",
  "title": "Zernio v2 webhook handles ad account status and truncated balance events",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "claude/zernio-v2-webhook-gaps-cdba14",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-webhook-gaps-cdba14",
  "claimId": "c6160a75-028c-42bc-b711-7b6a18212e10",
  "startedAt": "2026-12-18T15:21:24.5311731+05:00",
  "updatedAt": "2026-12-18T15:59:29.5725385+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR B of THECMO-291 wave 3 part 2: webhook-v2 gaps only; PR A (THECMO-291-GUARD) and PR C touch other files",
  "changeRequest": {
    "provider": "github",
    "id": "805",
    "url": "https://github.com/marzigo/marzigo/pull/805",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-v2-webhook-gaps",
    "title": "THECMO-291 (B): v2 webhook handles ad account status and truncated balance events",
    "updatedAt": "2026-12-18T10:58:53Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-291-WEBHOOK: Zernio v2 webhook handles ad account status and truncated balance events

## Summary
<!-- engineering-memory:summary:start -->
Owners keep getting ad account status alerts, and the Marzigo team keeps getting Zernio balance alerts, once Zernio's v1 webhook is turned off: the v2 webhook now handles both events.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The v2 webhook answered unmapped for ad_account.status_changed (it names no ads connection and sends raw platform statuses) and for a truncated balance.low or balance.empty (no read in v2), so only the v1 webhook could alert on them.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
v2's AdAccount carries no connection or profile id and its status is the platform's raw value; v2's balance_alert has no GET, and the balance twin key used the amount a truncated copy loses.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1281: Marzigo maps raw ad account statuses to v1 words with its own table; an unknown current or previous value answers unmapped and is logged,D1282: a truncated balance event runs without amounts; the balance twin key drops the amount,D1283: connections come from Marzigo own ad account picks, one v1 body per connection under <v2 id>:<connection id>; account status marks skip a status no newer than the one told
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. v2 ad_account.status_changed handled through adAccountHolders and per-connection bodies,truncated balance events run with no read,review fixes: unknown previous status unmapped, numeric status read, one alert per business
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/webhook-v2.ts,packages/core/src/ads/picks.ts,packages/core/src/ads/events.ts,apps/app/src/zernio/routes.ts,docs/runbooks/zernio-webhooks.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc src and test: adapters, core, app pass,biome on changed files clean,adapters full suite 71 files 1884 tests pass,core full suite 267 files 4090 tests pass on first commit; ad-events and ad-event-alerts 37 tests pass after review fixes,app: 10 Zernio webhook test files 436 tests pass,independent Opus high review: no blocking findings; 3 should-fix fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T15:21:24.5311731+05:00 — Task claimed.
- 2026-12-18T15:21:25.3102224+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T15:21:36.0445248+05:00 — Task rebound: Session worktree created by the app before the claim
- 2026-12-18T15:59:22.2148950+05:00 — Change-request branch mismatch accepted: Rebind recorded the app worktree branch before the local rename to feat/zernio-v2-webhook-gaps
- 2026-12-18T15:59:29.5725385+05:00 — Merged origin/main (PR 801), pushed feat/zernio-v2-webhook-gaps, opened draft PR 805 at head 85a2d59a1; parent session watches CI
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The v2 Zernio webhook now handles the two events only the v1 webhook handled. The v1 webhook can be turned off without owners or the Marzigo team missing an alert.

- `ad_account.status_changed`: v2 names the ad account but no ads connection, and sends the platform's own status. Marzigo finds the live ads connections whose business picked that ad account (its own picks, no new Zernio read). It then runs one v1 body for each connection, under the event id `<v2 id>:<connection id>`. The business is still matched by the handler from the connection and its profile, never from the event (D1283).
- Platform statuses (Meta, Google, TikTok, X) become v1's four words through Marzigo's own table. An unknown current or previous value answers `unmapped`, with the value in the log reason (D1281).
- A truncated `balance.low` or `balance.empty` runs without its amounts; the team email already leaves them out. The balance twin key drops the amount, so the truncated copy still pairs with the v1 copy (D1282).
- A business with two connections that picked one ad account hears once: an ad account status no newer than the one already told is skipped.
- Runbook: "Cutover blockers" now lists no blocker, only the log checks to run before the overlap ends.

No release note: nothing visible changed.

## How to test

- `pnpm test --filter @cmo/adapters` (the `zernio-webhook-v2` tests: the twin matrix now includes `ad_account.status_changed`, the status table, and truncated balance events).
- `cd apps/app && npx vitest run test/social/zernio-webhook-v2.test.ts`: signed v2 deliveries send the same alert as their v1 twins, a paired v1 and v2 delivery sends one alert, two businesses each hear once, and a failed read or queue answers 503 and the resend alerts once.
- Only production has a Zernio webhook; staging cannot receive these events.

## Follow-ups

- Zernio publishes no table from raw ad account statuses to v1's words. Before ending the overlap, check the logs for `unmapped` lines and for two ad account emails for one change (runbook, "Cutover blockers").
- PR D (remove the v1 route and twin code) can start once this merges.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800183533&installation_model_id=444514&pr_number=805&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F805&variant=show_it_working&signature=acbde548f31c61ad061749081de5857e21de7dd6a84f4b2b8c2992d224e66124"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/805?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
