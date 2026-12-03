<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-RUN-POLICY",
  "title": "zernio.run policy: block refunds, order edits, leads, tracking sites, payment settings, partnerships",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-run-policy",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-run-policy",
  "claimId": "da1e7b7d-3539-41a1-ab00-202c1bffa780",
  "startedAt": "2026-12-03T21:31:10.3137603+05:00",
  "updatedAt": "2026-12-03T17:09:13Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR changes packages/core/src/zernio-run or adapters/zernio; overlaps are keyword matches on perf and Cloudflare work",
  "changeRequest": {
    "provider": "github",
    "id": "594",
    "url": "https://github.com/marzigo/marzigo/pull/594",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/zernio-run-policy",
    "title": "zernio.run policy: close money, forwarding and access writes (D920, THECMO-187)",
    "updatedAt": "2026-12-03T17:09:13Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-187-RUN-POLICY: zernio.run policy: block refunds, order edits, leads, tracking sites, payment settings, partnerships

## Summary
<!-- engineering-memory:summary:start -->
zernio.run can no longer refund, cancel or edit store orders, add priced variants, make leads or tracking sites, turn on sales forwarding, or grant partnership access with a plain yes.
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
1. Review fixes from the second Astra pass (35aeab05): bulk product state refuses action delete; a Business Profile verification start routes to local_verify; primaryForGoal set to anything but false is refused on any write; D920 says 20 writes.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- After 35aeab05: core zernio-run-policy 181 pass (3 new cases failed first); app zernio-run 93 pass; tsc core and Biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T21:31:10.3137603+05:00 — Task claimed.
- 2026-12-03T21:37:12.2610366+05:00 — Root cause: OFF_LIMITS is a denylist by path shape; Zernio added order, lead, tracking-site, sales-settings and partnership paths the list did not name.,Fix (D920): orders and draft-orders rule before MONEY, new-variant rule, leads and tracking-sites rules, -settings by allowlist (OPEN_SETTINGS = bluesky), partnership(-x)+ in ACCESS.,Checks: classify diff over every spec operation, 20 writes now off_limits, no GET changed; core policy 176, app zernio-run 93, jobs zernio-catalog 6, core context and browser-connect 51 pass; tsc and biome clean.,Commits on fix/zernio-run-policy: b16b5dbd failing tests, b648d2a9 fix. Not pushed.
- 2026-12-03T21:41:44.5497497+05:00 — Codex review (gpt-6-astra high) found one real issue: POST products/{productId}/options with createVariants made new variants. Fixed in checkArguments (any value but false or absent refused), commit 7a2393b7. Core policy 177 and app zernio-run 93 pass; tsc and biome clean.,PR planned: Card-style title "zernio.run policy: close money, forwarding and access writes (D920)". Not pushed; waiting for the owner.
- 2026-12-03T22:10:13.2506466+05:00 — Pushed 35aeab05 to PR 594 with the three review fixes and the D920 count; PR body updated. Follow-up left open: conversion goal biddable switches.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The Zernio audit (THECMO-187) found writes that `zernio.run` let through with only the owner's one yes. Some move a customer's money, some forward people's details or sales past Marzigo's consent check, and some give another account access. The policy file says such writes are routed or blocked, never opened. These were open because the off-limits list names path shapes one by one, and Zernio added paths it did not name.

## What changed

`zernio.run` now refuses these writes as off limits. The AI gets the reason and "Nothing ran and nothing was charged." (D920)

- Orders: refunds, cancels (they refund and email the buyer by default), edits, shipping address changes, draft orders and their invoices.
- New store variants, and new options sent with `createVariants` (each new variant carries a price).
- `POST /v1/leads`: it starts lead workflows and forwards a Lead event like a real form entry.
- Tracking sites: creating one installs Zernio's tag and adds a forwarding rule for every picked ad account. The tag and proxy checks stay open.
- Stripe, Chargebee, Paddle and Whop settings: `forwardSales` sends every later sale to the ad networks.
- Partnership boost access, approved creators and ad codes.

Account settings are now open by list (`OPEN_SETTINGS`, Bluesky post languages only), so a settings path Zernio adds later stays closed.

Review fixes (second Astra pass, fourth commit):

- Bulk product state change: `action: "delete"` is refused, because the delete is permanent in the store. Activate, deactivate and archive stay open.
- Starting a Business Profile verification (`POST /v1/accounts/{accountId}/gmb-verifications`) routes to `local_verify`. Google then calls, texts, emails or mails the business, and `local_verify` asks for the owner's yes on what goes where. The options list and the code entry stay open.
- `primaryForGoal` set to anything but false is refused on any write (ads conversion destinations and actions, and account conversion destinations). A primary conversion steers automated bidding at once. Secondary conversions stay open.
- D920 now says 20 closed writes (it said 17).

The orders rule sits before the billing rule, so a draft order invoice gets the order reason, not "billing and spending limits".

## How it was checked

- A script ran `classify()` over all 1,443 operations in Zernio's spec, on `main` and on this branch. 20 writes changed to off limits. No read changed.
- `packages/core/test/zernio-run-policy.test.ts`: 181 pass. The new cases fail on `main` (first commit) and pass after the fix. The three review-fix cases failed before the fourth commit.
- `apps/app/test/tools/zernio-run.test.ts` 93 (rerun after the fourth commit), `apps/jobs/test/zernio-catalog.test.ts` 6, core context and browser-connect 51: all pass.
- `tsc` and Biome clean on `packages/core`.
- Codex review (read-only) found the `createVariants` path. It is fixed in the third commit.
- Two Astra xhigh review passes. Pass 1 found no bypass. Pass 2 found the three gaps fixed in the fourth commit.

## How to test

```bash
pnpm test --filter @cmo/core -- zernio-run-policy
```

## Follow-ups

- Still open: turning a conversion goal's `biddable` on or off (`PATCH /v1/ads/conversions/goals`, `PATCH /v1/ads/campaigns/{campaignId}/conversion-goals`). It also changes what bidding counts. Close it if the owner wants the same line as primary conversions.
- Longer term: the off-limits layer is a denylist by path shape. An allowlist of open writes per group would keep every new Zernio write closed by default.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798908334&installation_model_id=444514&pr_number=594&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F594&variant=start_proof&signature=5d1d2442e410e37b95193eeba9ea34f3b0239ea9ddc283b282a007d51826573f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/594?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
