<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374-AD-ALERTS",
  "title": "Ad review, delivery, budget and status alerts reach the business that picked the ad account",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ad-alerts-shared-login",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/jolly-shtern-d17e9e",
  "claimId": "28691e50-8fc1-44d9-b749-ddeaced75ba5",
  "startedAt": "2026-12-29T15:45:28.5163677+05:00",
  "updatedAt": "2026-12-29T12:39:08Z",
  "completedAt": "2026-12-29T12:39:08Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of THECMO-374-RULE-ALERTS (PR 902), which covers ad rules only; this covers the other five ad events and stacks on that branch. PRs 900 and 901 edit other functions of the same files.",
  "changeRequest": {
    "provider": "github",
    "id": "906",
    "url": "https://github.com/marzigo/marzigo/pull/906",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/ad-alerts-shared-login",
    "title": "THECMO-374: Send ad problem alerts to every business that picked the ad account",
    "updatedAt": "2026-12-29T12:39:11Z",
    "mergedAt": "2026-12-29T12:39:08Z",
    "closedAt": "2026-12-29T12:39:08Z"
  }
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
- CI check job (typecheck, lint, tests, build) passed on the first version, commit 8212c49cc.
- All CI checks passed on e82f7dad4 with PR 902 included: check job, Preview, MCP Inspector and e2e (44 passed, 5 local-only skipped). Not proven yet with a real event in production.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T15:45:28.5163677+05:00 — Task claimed.
- 2026-12-29T15:45:29.6739017+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:45:44.0912695+05:00 — Task rebound: Desktop session works in its own worktree; the planned path was never created
- 2026-12-29T15:55:00.5172850+05:00 — Committed locally on fix/ad-alerts-shared-login, stacked on PR 902. Not pushed; waits for the owner's yes.
- 2026-12-29T15:55:01.3665675+05:00 — Two adapter tests in PRs 900 and 901 must read the event with normalize() once both sides are merged.
- 2026-12-29T17:15:28.9807916+05:00 — PRs 900 to 904 and PR 902 merged first; main is merged into the branch and the two D1427 tests read the event with normalize().
- 2026-12-29T17:15:32.5876722+05:00 — The owner said to merge PR 906 when every check is green, after PR 902.
- 2026-12-29T12:39:08Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Builds on #902, which is merged.

## What changed

Alerts about a rejected ad, an approved ad, a delivery problem or a spent budget now reach every business that picked the ad account. Before this, a business could hear nothing when several businesses share one ads login.

**Why it happened:** the ads supplier keeps each ad under one connection and sends one event for it. Marzigo chose the business from that connection, which can belong to another business.

**What production showed (read only):**

- 22 Google Ads review events (21 November to 27 December 2026) were about an ad account that a business on another connection had also picked. None came again on that business's own connection.
- 11 rejections and 6 approvals were told to no one. 5 approvals reached one of two businesses.

**What happens now:**

- **Who hears:** each business that picked the ad account, and never one that only owns the connection. The webhook runs one copy for each connection, each with its own event id, as ad rules (D1432) and ad account statuses (D1283) already do. Meta status changes go the same way.
- **No repeats:** a resent event sends nothing new. A business with two connections to the ad account hears one result once.
- **The person who launched the ad** is found on any connection of the business, so they still get their email.
- **Nobody picked the ad account:** nothing is told and nothing is stored, so staff replay cannot reopen that event.

Decision: D1433. It extends D1432 and D1283.

## How to test

Automated:

- `apps/app/test/social/zernio-webhook-v2.test.ts`: all five events with a shared login, two businesses that both picked the ad account, an ad account nobody picked, two connections of one business, a resent event, and a refused queue.
- `packages/adapters/test/zernio-webhook-v2.test.ts`: how the event is routed, and when the connection it names is read.
- `packages/core/test/ad-events.test.ts`: one result told once, and the person who launched the ad.
- `apps/app/test/social/zernio-ad-events.test.ts`: updated to the new event ids.

**Not proven yet:**

- Meta and TikTok: no ad account there was shared in production, so check the first one.
- A spent budget event: none has ever arrived.

## Before release

- **Clean up wrong picks first.** An alert goes to every business that picked the ad account. A business that has another client's ad account picked would get emails about that client's ads. Those picks must be fixed before this reaches production.

## Before merging

- **CI is the only check.** No tests, typecheck or lint ran on the laptop.
- **#900 and #901 are merged into this branch.** Two of their tests now read the event as one copy for each connection.

## Screenshots

None. No screen changes.

## Follow-ups

- Alerts missed before this change are not sent again.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
