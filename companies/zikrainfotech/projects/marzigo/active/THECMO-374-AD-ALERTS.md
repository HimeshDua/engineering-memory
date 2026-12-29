<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374-AD-ALERTS",
  "title": "Ad review, delivery, budget and status alerts reach the business that picked the ad account",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ad-alerts-shared-login",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/jolly-shtern-d17e9e",
  "claimId": "28691e50-8fc1-44d9-b749-ddeaced75ba5",
  "startedAt": "2026-12-29T15:45:28.5163677+05:00",
  "updatedAt": "2026-12-29T11:47:24Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of THECMO-374-RULE-ALERTS (PR 902), which covers ad rules only; this covers the other five ad events and stacks on that branch. PRs 900 and 901 edit other functions of the same files.",
  "changeRequest": {
    "provider": "github",
    "id": "906",
    "url": "https://github.com/marzigo/marzigo/pull/906",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/ad-alerts-shared-login",
    "title": "THECMO-374: Send ad problem alerts to every business that picked the ad account",
    "updatedAt": "2026-12-29T11:47:24Z",
    "mergedAt": null,
    "closedAt": null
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
Stacked on #902. Review and merge #902 first.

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

## Before merging

- **CI is the only check.** No tests, typecheck or lint ran on the laptop.
- **Clean up wrong picks before release**, as #902 says. The same applies here: a business that picked another client's ad account would get emails about that client's ads.
- **#900 and #901:** Git shows no text conflict, but two tests in "the error codes of a delivery problem (D1427)" will fail once both sides are in. They expect one event where there is now one for each connection. Whichever lands second changes them to read the event with `normalize()`.

## Screenshots

None. No screen changes.

## Follow-ups

- Alerts missed before this change are not sent again.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801136843&installation_model_id=444514&pr_number=906&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F906&variant=prove_it_works&signature=ba35aac89ec360c242df90904e4cda037b64838b77f871300fc03ec8ae4c30c9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/906?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
