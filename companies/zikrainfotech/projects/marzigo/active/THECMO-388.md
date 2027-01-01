<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-388",
  "title": "Show which sales came from AI assistants",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-388-ai-sales",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-388-ai-sales",
  "claimId": "2cb9f1e0-6db7-4c5f-8bcf-adbfd6450f2a",
  "startedAt": "2027-01-01T17:58:15.7283125+05:00",
  "updatedAt": "2027-01-01T15:18:18Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No open pull request or active task splits store sales by AI assistant; the page size fix is its own task and pull request.",
  "changeRequest": {
    "provider": "github",
    "id": "973",
    "url": "https://github.com/marzigo/marzigo/pull/973",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-388-ai-sales",
    "title": "THECMO-388: Show which sales came from AI apps",
    "updatedAt": "2027-01-01T15:18:18Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-388: Show which sales came from AI assistants

## Summary
<!-- engineering-memory:summary:start -->
Store reports show how many Shopify orders, and how much money, came through AI apps such as ChatGPT.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Owners could not see which sales came from AI apps. Analytics sees visits only, and an order placed inside an AI app opens no page on the store.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1525: count from the store own orders in store.report, never with the supplier tracking feature; nothing is sent to ad platforms,Himesh agreed on 2027-01-01 to fix the broken store reports first, then build this,An order without a source is named unknown, never zero; paid ads in AI apps are kept apart
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. store.report returns ai_sales and untrusted_sales_channels; store.orders names the sales channel of each order
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/store/ai-sales.ts (new), orders.ts, Zernio commerce adapter, store.report schema, skills marzigo-store-digest, marzigo-weekly-report, marzigo-ai-visibility
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent read-only review by Claude Opus (Codex was out of quota) found two real issues. Both are fixed: orders without a visit read as zero; a paid ad could count as a free sale
- CI check job passed on PR 973 after one rerun; the first run failed on an unrelated timing test in packages/adapters/test/zernio.test.ts (50 ms window)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T17:58:15.7283125+05:00 — Task claimed.
- 2027-01-01T17:58:18.0695350+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T18:41:20.7411107+05:00 — PR 973 is a draft and holds the fix from PR 970 too; merge 970 first. Still owed: one real or test AI order as proof, and the real channel name Shopify saves
- 2027-01-01T20:18:39.8138882+05:00 — PR 970 merged by Himesh on 2027-01-01. Main was merged into PR 973 to clear a conflict in packages/adapters/test/zernio-commerce.test.ts
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A store report now shows which sales came through AI apps such as ChatGPT, Gemini and Copilot (THECMO-388).

An AI app can bring a sale in two ways, and the report splits them:

| How | What happened | Where we read it |
|---|---|---|
| Sent the buyer | The app linked to the store and the person bought there | The order's last visit |
| Placed the order | The app placed the order itself, with no store visit | The order's sales channel |

Example: Tidewell Candle Co. asks for last week's sales. The reply has the usual totals, plus "ChatGPT sent 2 orders, $42.50" and "Copilot placed 1 order, $52.20".

- Each order counts once. Its money is already part of the sales total.
- Paid ads in AI apps are kept apart, so a store that buys ChatGPT ads does not read them as free sales.
- An order with no known source is shown as unknown, never as zero.
- The store digest and the weekly report show the number. The AI visibility skill keeps paid AI ads apart in Google Analytics.

It reads orders Marzigo already reads. Nothing new is stored, and nothing is sent to an ad platform, so the Europe consent rule stays as it is. Nothing moves from Composio to Zernio. Decision: D1525.

## How to test

After a release, ask for the store's sales for the last 30 days on a connected Shopify store. The reply has `ai_sales`, and `untrusted_sales_channels` lists where orders were placed.

New tests cover each app, paid ads, orders without a source and the sums. No tests were run locally; CI runs them.

## Not proven yet

- **No real AI order was read yet.** The ticket asks for one real or test order as proof.
- **The channel name is a guess.** Shopify does not document the name it saves on an order an AI app placed. We match on the word (ChatGPT, Copilot, Gemini, Meta AI). The report also lists every sales channel it saw, so a missed name is visible.
- The number is a minimum: some AI apps hide where a visitor came from.

## Follow-ups

- Zernio now marks Shopify test orders. The report still counts them and says so.
- WooCommerce stores and stores connected through Composio do not get this number.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+store+with+60+orders+still+reports+all+of+them&expires=1801402779&installation_model_id=444514&pr_number=973&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F973&variant=claim&signature=0a782814b66b4da4c5fe14d649c1b240525362d657497c6c6b6255e33646be95"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgc3RvcmUgd2l0aCA2MCBvcmRlcnMgc3RpbGwgcmVwb3J0cyBhbGwgb2YgdGhlbSIsIjYwIG9yZGVycyJd.083b8f4d70d1fb541a49db62b4a91d94/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgc3RvcmUgd2l0aCA2MCBvcmRlcnMgc3RpbGwgcmVwb3J0cyBhbGwgb2YgdGhlbSIsIjYwIG9yZGVycyJd.083b8f4d70d1fb541a49db62b4a91d94/light.svg"><img alt="Prove that a store with 60 orders still reports all of them" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgc3RvcmUgd2l0aCA2MCBvcmRlcnMgc3RpbGwgcmVwb3J0cyBhbGwgb2YgdGhlbSIsIjYwIG9yZGVycyJd.083b8f4d70d1fb541a49db62b4a91d94/dark.svg" width="390" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/973?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
