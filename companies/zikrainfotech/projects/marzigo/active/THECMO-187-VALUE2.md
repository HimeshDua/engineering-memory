<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-VALUE2",
  "title": "Zernio missed value: store stock and pause-only ad rules",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-stock-ad-rules",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-value2",
  "claimId": "f04afc73-1cc8-47ee-a13a-faaf1cd2615a",
  "startedAt": "2026-12-04T00:37:11.6299569+05:00",
  "updatedAt": "2026-12-04T08:32:09Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Missed value ideas 3 and 6 of the THECMO-187 audit. PR 601 did ideas 2 and 5; PR 598 closed ad rules, which this stacks on and opens for pause-only rules.",
  "changeRequest": {
    "provider": "github",
    "id": "603",
    "url": "https://github.com/marzigo/marzigo/pull/603",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-stock-ad-rules",
    "title": "Store stock and pause-only ad rules (D937, THECMO-187 missed value)",
    "updatedAt": "2026-12-04T08:32:09Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-187-VALUE2: Zernio missed value: store stock and pause-only ad rules

## Summary
<!-- engineering-memory:summary:start -->
A store owner can set stock (0 marks an item sold out) through store.products_update with undo, and the AI can add an ad rule that only pauses ads when a cost goes over a limit.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
THECMO-187 audit missed value ideas 3 and 6: no tool set store stock, and ad rules were closed even when they only pause ads.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Stock runs on the Zernio store route only; the parked Composio route refuses it before the ask (D207, D734).,Stock undo adjusts by the difference, so stock that came in or sold since is kept.,zernio.run opens ad rules only when every action is pause; a change without actions may only rename or set enabled false.,Rule paths have no account in the Zernio spec, so BY_ITS_READ lets zernio.run call them by id after the rule read proves the business owns it on a picked ad account.,Dayparting, busy-period budget raises, value rules and rule activity undo stay closed: each can raise spend.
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
- Tests first: 14 core and 15 app tests failed before the change.,Core policy 200, abilities, skills and store core tests 338, catalog 1832, adapters zernio-commerce 23, app zernio-run, store, store-composio and skills 268: all pass.,Spec diff over 1,429 Zernio operations: zernio.find offers exactly 5 more, all ad rule operations.,Typecheck of core, adapters, catalog, testing and app; Biome on changed files; contracts and skills checks show no drift.
- Codex review (gpt-6-astra high) found one real issue: stock undo by a fixed amount could add stock after a partial failure or retry. Fixed with a guarded set back, 3 tests.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T00:37:11.6299569+05:00 — Task claimed.
- 2026-12-04T01:58:45.5446324+05:00 — PR 603 review (two gpt-6-astra xhigh passes, verified by lead): 4 P1 (merge with main leaves two STOP_WORDS declarations and 9 conflicted files, main blanket ad rule refusal must be replaced; stock undo overwrites a sale between read and set; undo can restore stock never removed after a partial failure; two skill evals fail, so CI skills step fails), 5 P2 (rule ownership merges ad account picks across connections; paused connection bypass by rule id; rule preview counted as a write after merge; preview lacks resolved variant, location and old count; empty stock reply counted as success), 1 P3 (D926 taken on main). Not posted, not fixed.
- 2026-12-04T02:03:31.8334148+05:00 — Task resumed.
- 2026-12-04T13:32:34.4421286+05:00 — Decision renumbered to D937 after D926, D928, D934 and D936 were taken on main.,Fixed eight Sonnet review findings: stock undo adjusts by the difference after a confirmed write, empty stock answer is unknown, preview shows counts, evals updated, rule held to its own connection picks and pause state, rule preview sent as a check.,Codex high review found a retried undo double add; fixed by striking confirmed stock steps and rereading the saved undo after the claim.,Checks run: typecheck of five packages, contracts and skills check, about three thousand targeted tests, two offline skill evals.,PR base moved from the merged stacked branch to main; pushed 9834e6c8, waiting for the check job.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

THECMO-187 Zernio audit, Missed value ideas 6 and 3 (D937).

**Store stock (idea 6)**
- `store.products_update` takes `stock` rows per product: `variant_id`, `location_id` and `available`. `available: 0` marks an item sold out.
- Marzigo reads the product's stock first. A variant or location left out is filled in only when the store has just one. Otherwise the answer lists them, with each location's count.
- The approval shows each variant and location with its count now and after (`stock_changes`).
- A variant Shopify does not count stock for is refused, with the step to turn tracking on.
- The undo of a stock write is saved only once the store's answer confirms every count it set. An answer missing one is `status_unknown`, with no undo saved for it.
- Undo adds back the difference (`mode: adjust`), only while each count still reads what the change set. A count already back is skipped. A count that moved since refuses the undo and changes nothing. A sale made while the undo runs stays sold.
- Each stock undo step the store confirms is struck from the saved undo, so a retried undo never adds the same stock twice. An undo reads the saved undo again once it holds the claim, so two overlapping undos run a step once.
- The store must have granted `inventory.write`. If it has not, the answer is the usual Shopify approval page.
- A store on the older Composio connection is refused before the owner is asked. That route is parked (D207, D734).

**Pause-only ad rules (idea 3)**
- zernio.run makes, changes, turns off and deletes ad rules whose one action is `pause`. Pausing only lowers spend.
- A new rule, or a change that sends `actions`, must have every action `pause`. A change with no `actions` may only rename the rule or set `enabled` to false.
- Still closed: undoing what a rule did, value rules, ad schedules (dayparting) and planned budget raises for busy periods. Each can raise spend, and a budget raise needs the confirm link.
- Zernio documents a rule's own paths (`/v1/ads/rules/{ruleId}` and its preview) with no account. These are called by the rule's id alone (`BY_ITS_READ`). Marzigo reads the rule first. The rule must name one of this business's ads connections. That connection must not be paused or disconnected. The rule's ad account must be picked on that same connection (D260). This check runs before the owner is asked and again before the call.
- `POST /v1/ads/rules/{ruleId}/preview` goes out as a check (D921). Like every other check, it still asks for the yes.

**Skills**
- `marzigo-ads-review` 1.2.0: offers a pause rule as one of the changes, and says how to turn one off.
- `marzigo-product-copy` 1.0.5 and `marzigo-catalog-sync` 1.0.4: say stock can be set. Their eval cases check the new sentences.

## Checks run

- Tests first for each fix: the new stock tests (adjust undo, sale during undo, failed write, missing count, retried undo, preview rows) and rule tests (other connection's pick, paused connection) failed before their fix.
- Tests that pass: core policy and store 285; catalog 1,858; adapters 379; app store, store-composio, zernio-run, ads and skills 464, then store and store-composio 139 after the last fix.
- Typecheck of adapters, catalog, testing, core and app. Biome on changed files. `pnpm contracts` and `pnpm skills:check` show no drift.
- `pnpm skills:eval -- marzigo-catalog-sync --offline` 8 of 8, `marzigo-product-copy --offline` 7 of 7, routing 100 percent.
- Reviews: Sonnet review (8 findings, all fixed). Codex (gpt-6-astra, high) on the fixes: 2 findings. The retried undo one is fixed. The other was my wording: the rule preview still asks for a yes, like every check. Codex recheck (gpt-6.1-sol, medium) of the retry fix: one finding, overlapping undo requests, fixed. That race has no automated test; the sequential retry has one.
- Not run: live Shopify or Meta calls, Preview, e2e, MCP Inspector.

## Plan updates

- `plan/architecture/tool-contracts`: `store.products_update` gains `updates[].stock`, and its description says it sets stock. The contract test lists both as known differences until the plan is updated.

## Follow-ups

- Rule alerts (`notify` with `send`) stay closed. Opening them would need a check on the Slack or mailbox account the alert goes to.
- Check posts (ad preview, post validation, rule preview) change nothing but still ask for a yes. Letting them skip the yes would be its own decision.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798920546&installation_model_id=444514&pr_number=603&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F603&variant=proof_this_pr&signature=4fde18d11550fd8f31b587788b1ba8865d6b17ef8e34d01e4813b330991605da"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/603?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
