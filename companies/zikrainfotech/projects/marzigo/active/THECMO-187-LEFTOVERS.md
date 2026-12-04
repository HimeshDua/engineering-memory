<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-LEFTOVERS",
  "title": "Zernio audit leftovers: close biddable, pin channel publishing, fee wording, preview flag",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-leftovers-d939",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-leftovers",
  "claimId": "43427483-4fa8-4dd7-bd73-1f3f40e5dd18",
  "startedAt": "2026-12-04T14:39:59.6130778+05:00",
  "updatedAt": "2026-12-04T14:49:18.4171395+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier THECMO-187 tasks are merged and covered different items; this covers the four leftovers agreed on 2026-12-04",
  "changeRequest": {
    "provider": "github",
    "id": "614",
    "url": "https://github.com/marzigo/marzigo/pull/614",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/zernio-leftovers-d939",
    "title": "Zernio audit leftovers: close conversion goal writes, pin sales channels, fee and preview wording (D939, THECMO-187)",
    "updatedAt": "2026-12-04T09:48:57Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-187-LEFTOVERS: Zernio audit leftovers: close biddable, pin channel publishing, fee wording, preview flag

## Summary
<!-- engineering-memory:summary:start -->
The AI can no longer change which conversion goals ad bidding uses, and the fee and approval screens say what really happens.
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
- 2026-12-04T14:39:59.6130778+05:00 — Task claimed.
- 2026-12-04T14:49:04.6912237+05:00 — Four leftovers in one draft PR 614 with decision D939: conversion goal writes closed, sales channel publishing pinned, fee wording and rate card note, preview flag for checks.,Checks run: typecheck of five packages, contracts and skills check, core 221, catalog 1875, jobs 6, app zernio-run 119 plus social, media fee and ads. Codex focused review found no bugs.,Rule alerts and ads.schedule were spun off to separate sessions.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The THECMO-187 Zernio audit left six items open. A review chain (two Fable 5.2 passes, two Astra xhigh checks, a final Fable pass) settled them on 2026-12-04. This PR does the four that need a change now (D939). Rule alerts and ad schedules run in their own sessions.

## What changed

**1. Conversion goals that steer bidding are closed in zernio.run**
- Any write to `/v1/ads/conversions/goals` is refused. On Google Ads, turning a goal's `biddable` on or off moves every campaign that follows the account goals.
- `/v1/ads/campaigns/{campaignId}/conversion-goals` is refused too. It takes no account today, and the rule keeps it shut if it gains one.
- Same reason D920 refused `primaryForGoal`. This revises D920, which had left the goals open.
- Reads stay open. New custom goals stay open: one does nothing until a campaign's goals point at it.

**2. Sales channel publishing is pinned**
- `POST /v1/commerce/products/{productId}/channels` (and the collection one) already ran through zernio.run behind the yes. Marzigo reads the product or collection owner first. No test or decision recorded it.
- Tests now pin it: it asks first, and a product Marzigo cannot prove is the business's own is refused.
- It saves no undo, and the yes shows channel ids, not names.

**3. Big media fee wording**
- The fee preview now says: "The fee still applies if the post then fails on every network." D921 keeps the fee.
- The rate card note said $0.05 per GB. The price is $0.015 per GB since D851. The note now says so.

**4. The preview says when a check changes nothing**
- `changes_something` in the zernio.run preview was true for every non-GET. A check such as the ad rule preview now shows false. It still asks for the yes (D937).

## Checks run

- Tests first for item 1: the conversion goal test failed before the policy rule. The two channel pins passed at once, since publishing was already open.
- Tests that pass: core policy 221; catalog 1,875; jobs catalog sync 6; app zernio-run 119; app social, media fee and ads (in the same run, 431 of 432 before the one search test was updated).
- Typecheck of testing, catalog, core, app and jobs. Biome on changed files. `pnpm contracts` shows no drift after `contracts:write`. `pnpm skills:check` up to date.
- Codex review (gpt-6.1-sol, medium): no bugs found. It could not fetch the live vendor schema, so how Zernio treats a foreign channel id is unverified.
- Not run: Preview, e2e, MCP Inspector, live Shopify or Google Ads calls.

## Plan updates

- `plan/product/rate-card.csv` row `social.media_gb`: the notes column still says "$0.05 per GB". The price is $0.015 (D851). Copy the code's note back.

## Follow-ups

- zernio.run never asks for a missing Shopify grant (`missingGrant` in `packages/core/src/store/grants.ts`). A store without the sales channels grant gets a generic refusal with no Shopify approval link. Ending a discount (D924) has the same gap.
- Owner question: is a yes that shows raw channel ids enough? May the AI publish to a Google channel while Merchant Center listings stay "coming soon" (D119)? If not, close the channel paths or add a `channels` field to `store.products_update` with names and a before and after preview.
- Rule alerts (email when a rule pauses an ad) and `ads.schedule` (card 76) are being built in separate sessions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798969736&installation_model_id=444514&pr_number=614&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F614&variant=get_evidence&signature=7707a5a45b5891ba7b8990d4f6152a4739d5e0a291078565e7e983009965393a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-light.svg"><img alt="Get evidence" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark-3x.png" width="123" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/614?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
