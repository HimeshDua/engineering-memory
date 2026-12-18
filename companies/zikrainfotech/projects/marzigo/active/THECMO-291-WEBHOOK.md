<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-291-WEBHOOK",
  "title": "Zernio v2 webhook handles ad account status and truncated balance events",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "claude/zernio-v2-webhook-gaps-cdba14",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-webhook-gaps-cdba14",
  "claimId": "c6160a75-028c-42bc-b711-7b6a18212e10",
  "startedAt": "2026-12-18T15:21:24.5311731+05:00",
  "updatedAt": "2026-12-18T15:47:34.7026450+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR B of THECMO-291 wave 3 part 2: webhook-v2 gaps only; PR A (THECMO-291-GUARD) and PR C touch other files",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-291 (B): v2 webhook handles ad account status and truncated balance events. Draft PR body in side-session notes pr-body-thecmo-291-b.md. Not pushed; waits for Himesh approval.
<!-- engineering-memory:change-description:end -->
