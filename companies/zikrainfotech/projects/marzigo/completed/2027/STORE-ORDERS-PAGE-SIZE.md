<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "STORE-ORDERS-PAGE-SIZE",
  "title": "Store reports and order lists fail on every Zernio store",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/store-orders-page-size",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/store-orders-page-size",
  "claimId": "fadfc363-2d21-4dde-9766-1321df8b433e",
  "startedAt": "2027-01-01T17:57:12.5661069+05:00",
  "updatedAt": "2027-01-01T14:57:49Z",
  "completedAt": "2027-01-01T14:57:49Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No open pull request or active task touches packages/core/src/store/orders.ts or the Zernio order adapter; this only lowers the order page size to the documented 25.",
  "changeRequest": {
    "provider": "github",
    "id": "970",
    "url": "https://github.com/marzigo/marzigo/pull/970",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/store-orders-page-size",
    "title": "Fix store reports: ask for 25 orders a page, the most Zernio takes",
    "updatedAt": "2027-01-01T14:57:52Z",
    "mergedAt": "2027-01-01T14:57:49Z",
    "closedAt": "2027-01-01T14:57:50Z"
  }
}
engineering-memory:metadata:end -->

# STORE-ORDERS-PAGE-SIZE: Store reports and order lists fail on every Zernio store

## Summary
<!-- engineering-memory:summary:start -->
Owners can read their Shopify store's sales and orders again; every such report had failed since 18 December 2026.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
store.report and store.orders failed on every store connected through Zernio from v0.2.100 (18 December 2026): 93 failed reads in production up to 1 January 2027, none worked.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Zernio API v2 takes at most 25 orders a page and answers 400 above that; Marzigo still asked for 100, which v1 accepted. The test fake lowered 100 to 25 silently, so tests passed.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The page size is 25 and sits beside the endpoint (ORDER_PAGE_MAX),The test fake refuses more than 25, as the real API does
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/store/orders.ts, packages/adapters/zernio/commerce.ts, packages/testing/src/handlers/zernio-commerce.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI check job (typecheck, lint, tests, build) passed on the draft pull request
- Independent read-only review (Claude Opus, since Codex was out of quota) found no defect
- PR 970 is green on all checks with the Preview and browser tests
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T17:57:12.5661069+05:00 — Task claimed.
- 2027-01-01T17:57:14.9304757+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T14:57:49Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Store reports and order lists work again for a Shopify store connected through Zernio.

Zernio's new API takes at most 25 orders a page and refuses a higher number. Marzigo asked for 100, so every read of sales or orders failed since v0.2.100 (18 December 2026). In production, 93 store reads failed this way up to 1 January 2027, and none worked.

- The limit is now 25, kept beside the endpoint that has it (`ORDER_PAGE_MAX`). Zernio sent at most 25 a page before too, so a report still reads the same 1,000 orders in the same 40 pages.
- Our tests missed this because the fake Zernio accepted 100. It now refuses more than 25, like the real one.

I checked the limits of the other store lists in Zernio's spec. Orders was the only one over its limit.

## How to test

After the release, ask for the store's sales for the last 7 days on the connected store. The report shows orders and a total instead of an error.

New tests read 60 orders through the report, the counts, a search and the plain list, and check that no page asks for more than 25. No tests were run locally; CI runs them.

## Follow-ups

- Zernio now marks Shopify test orders. The report still counts them and says so.
- The count of sales from AI apps (THECMO-388) comes next in its own pull request. It needs this fix first.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/970?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
