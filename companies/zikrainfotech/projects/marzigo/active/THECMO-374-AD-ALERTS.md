<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374-AD-ALERTS",
  "title": "Ad review, delivery, budget and status alerts reach the business that picked the ad account",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ad-alerts-shared-login",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/jolly-shtern-d17e9e",
  "claimId": "28691e50-8fc1-44d9-b749-ddeaced75ba5",
  "startedAt": "2026-12-29T15:45:28.5163677+05:00",
  "updatedAt": "2026-12-29T15:55:01.3665675+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of THECMO-374-RULE-ALERTS (PR 902), which covers ad rules only; this covers the other five ad events and stacks on that branch. PRs 900 and 901 edit other functions of the same files.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-374-AD-ALERTS: Ad review, delivery, budget and status alerts reach the business that picked the ad account

## Summary
<!-- engineering-memory:summary:start -->
Alerts about a rejected or approved ad, a delivery problem or a spent budget now reach every business that picked the ad account, also when several businesses share one ads login.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Zernio sends one ad event under one connection. When one ads login serves several businesses, the event could name another business's connection, and the business that picked the ad account heard nothing.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The v2 webhook matched the five ad events by the connection they name. In production 22 Google Ads review events (21 Nov to 27 Dec 2026) were about an ad account picked on another live connection, with 0 twin events there; 11 rejections and 6 approvals were told to no one.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1433: every ad event that names an ad account runs once for each connection whose business picked it, as D1283 and D1432 do.
- The network comes from the event; the connection it names is read only when the network is not known.
- When nobody picked the ad account nothing is stored, so staff replay cannot reopen the event.
- Only Google Ads is proven in production; Meta and TikTok rest on the same one connection per ad.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Rejected, approved, delivery, budget and Meta status events run once for each connection whose business picked the ad account.
2. The person who launched the ad is found on any connection of the business (found in review).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/webhook-v2.ts: pickedBodies replaces adRuleBodies.
- packages/core/src/ads/events.ts: a review result at the same moment as the last one is skipped.
- packages/testing/src/zernio-v2-delivery.ts: the v2 test event names the network as Zernio does.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Production check with read-only queries and stored bodies.
- One independent Opus review by reading: one real finding, fixed; two low ones left because the vendor spec requires the fields.
- Tests, typecheck and lint not run: CI runs them after a push.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T15:45:28.5163677+05:00 — Task claimed.
- 2026-12-29T15:45:29.6739017+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:45:44.0912695+05:00 — Task rebound: Desktop session works in its own worktree; the planned path was never created
- 2026-12-29T15:55:00.5172850+05:00 — Committed locally on fix/ad-alerts-shared-login, stacked on PR 902. Not pushed; waits for the owner's yes.
- 2026-12-29T15:55:01.3665675+05:00 — Two adapter tests in PRs 900 and 901 must read the event with normalize() once both sides are merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
