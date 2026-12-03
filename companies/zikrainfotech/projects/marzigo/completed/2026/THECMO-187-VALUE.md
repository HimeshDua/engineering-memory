<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-VALUE",
  "title": "Zernio audit missed value: end a discount early, free Instagram competitor lookups",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-missed-value",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-value",
  "claimId": "5e89b186-85a1-41a4-b4f2-c9ded4723da1",
  "startedAt": "2026-12-04T00:14:13.4495810+05:00",
  "updatedAt": "2026-12-03T20:40:52Z",
  "completedAt": "2026-12-03T20:39:48Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Missed value filter of THECMO-187 audit (ideas 2 and 5). Other filters are PRs 596-598, different files.",
  "changeRequest": {
    "provider": "github",
    "id": "601",
    "url": "https://github.com/marzigo/marzigo/pull/601",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/zernio-missed-value",
    "title": "End a discount now and free Instagram rival lookups (D924, THECMO-187 missed value)",
    "updatedAt": "2026-12-03T20:39:52Z",
    "mergedAt": "2026-12-03T20:39:48Z",
    "closedAt": "2026-12-03T20:39:48Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-187-VALUE: Zernio audit missed value: end a discount early, free Instagram competitor lookups

## Summary
<!-- engineering-memory:summary:start -->
An owner can end a leaked store discount at once through the AI, and rival Instagram lookups are free before paid research.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
An owner could not stop a leaked Shopify discount through the AI (store_discount_create only creates), and the research skills paid for Instagram rival lookups that Instagram gives for free through zernio.run.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
zernio.run closed every discount write, and the competitor and trends skills only knew the paid research.social_posts.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D924: owner chose 2 of 6 missed value ideas; the other 4 wait for the owner.
- zernio.run allows only POST on one discount's state with active false, after a yes and an owner read; every other discount write stays closed.
- Hashtag search is for topics only; business discovery gives a rival's baseline; research.social_posts stays the paid fallback.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. End a discount now through zernio.run, and free Instagram lookups first in the research skills (ae9b352f).
2. Review fixes: zernio.run text allows ending a discount, admin fallback, hashtag search for topics only with the 30 per 7 days limit, offers routing (f1f3d4e3).
3. Merged main with 597 and 598 (de96d625), then merged as 95332e8c.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/zernio-run/policy.ts and its tests
- packages/catalog/families/store.yaml and zernio.yaml, generated catalog and contracts
- skills marzigo-offers, marzigo-trends, marzigo-competitor-profile and the offers evals
- docs/decisions.md D924
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Core policy tests 202 pass after merging main; app zernio.run and connector catalog 147 pass; catalog 1858 pass
- pnpm contracts no drift; pnpm skills:check; offline skill evals 100 percent routing
- Two gpt-6-astra xhigh review passes: discount policy, ownership and money clean; 5 text gaps fixed
- CI check job passed on de96d625 before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T00:14:13.4495810+05:00 — Task claimed.
- 2026-12-04T00:24:36.0551223+05:00 — Owner chose missed value ideas 2 and 5. Tests commit a8bf451c (8 fail on main), feature commit 4995ffeb, D924.,Checks: core policy 190, app zernio-run 95, catalog 1858, core skills 56, app skills/catalog/store 153 pass; contracts no drift; skills:check ok; tsc core clean; Biome clean.
- 2026-12-04T00:27:41.6910478+05:00 — Codex review (gpt-6.1-sol, medium) found 1 real issue: future discount writes could pass. Fixed in ae9b352f with 6 tests. Draft PR 601 opened.
- 2026-12-04T00:40:56.9857401+05:00 — PR 601 review (two gpt-6-astra xhigh passes, verified by lead): discount policy, tenancy and money clean (40 service scenarios, 1,443 ops diffed). 2 P2 (trends skill uses hashtag search for per-account baselines it cannot give; zernio.run description still says discounts are refused) and 3 P3 (store.discount_create ending steps miss the Composio route; offers skill does not route "end a discount"; hashtag 30 per 7 days limit not stated). Not posted, not fixed.
- 2026-12-04T00:41:40.2513775+05:00 — Task resumed.
- 2026-12-04T00:47:07.0232609+05:00 — Review fixes pushed as f1f3d4e3: zernio.run description allows ending a discount, store.discount_create admin fallback, trends hashtag search for topics only with the 30 per 7 days limit, offers routes end-a-discount (2 routing cases). Checks: contracts, skills:check, catalog 1858 pass, offline evals 100 percent routing.
- 2026-12-04T01:21:20.6272695+05:00 — Merged main (597 and 598) into the branch as de96d625: kept both policy rule blocks and test blocks, zernio.run description keeps 597 text plus ending a discount, D924 after D923, generated files regenerated. Core policy 202, catalog 1858, app zernio.run and connector catalog 147 pass, core tsc clean.
- 2026-12-03T20:39:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The Zernio audit (THECMO-187) listed 6 "missed value" ideas. The owner chose 2 of them. This PR builds both (D924). Neither needs a new tool.

- **End a discount early.** Juniper Street Bakery could not stop a code that leaked. store_discount_create only creates.
- **Free Instagram rival lookups.** Instagram's own business discovery and hashtag search cost $0 through zernio.run. The research skills only used the paid research.social_posts.

## What changed

**Ending a discount now**
- zernio.run offers `POST /v1/commerce/discounts/{discountId}/state` with `active` set to false. It asks for the owner's yes first, and the discount id must be the business's own (read first).
- Ending a discount stops the code at once. Customers pay the list price again, so no price goes above it.
- Starting a discount is refused: `active` true, `active` as text, or no body. Starting one changes what customers pay.
- Changing, deleting or adding codes to an existing discount is refused as "not offered yet". The refusal says how to end one. Before, it pointed to store_discount_create, which only creates.
- A new discount still goes through store_discount_create.
- `store.discount_create` now says how to end a discount early. The offers skill has the steps. On a store connected through the older Composio route, it gives the owner the admin steps.

**Free Instagram lookups first**
- The competitor profile skill tries business discovery first for an Instagram rival, in a quick scan too: the rival's public profile and recent posts, for $0.
- The trends skill tries business discovery first for a rival's posts. Hashtag search is used for topics only: its posts come from many accounts, so they cannot give one account's normal. Instagram allows 30 hashtags per account in 7 days.
- Both need the business's Instagram connected through Facebook Login, and a Business or Creator account for the rival. If the lookup fails, the skill falls back to the paid research.social_posts.

## How it was checked

- First commit: tests only. 8 core policy tests fail on `main`.
- A diff of every operation in Zernio's current spec, before and after: only the 4 discount operations changed.
- Core policy tests: 190 pass. App zernio.run tests: 95 pass, including a full end-a-discount flow (find it, yes, sent with `active: false`, start refused).
- Catalog: 1,858 pass. `pnpm contracts`: no drift. Skills: `pnpm skills:check` up to date, versions bumped (competitor profile 1.8.1, trends 1.1.2, offers 1.1.6). Core skill tests 56 pass. App skills, connector catalog and store tests 153 pass.
- `tsc` clean on core. Biome clean.
- `pnpm skills:eval` for the offers, trends and competitor profile skills, offline (naming a skill skips the model suite): all cases pass, routing 100 percent.
- Codex review (gpt-6.1-sol, medium, read-only) found 1 issue, fixed in the third commit. A discount write Zernio might add later (for example `PATCH /v1/commerce/discounts`, or another method on the state path) would have passed. Now every discount write is closed except a new discount (routed) and `POST` on one discount's state. 6 tests cover it. Core policy tests: 196 pass.

## Review fixes

Two review passes (gpt-6-astra, xhigh) found the discount policy, ownership and money paths clean: 40 service scenarios, and a diff of 1,443 operations moved only the 4 discount verdicts. They found 5 text gaps, all fixed:
- The `zernio.run` description says ending a discount runs there after a yes, and other discount changes are refused. Before, it said discounts are refused, so the AI could turn down a request it can do. PR 597 edits the same line; the second of the two to merge keeps this wording.
- `store.discount_create` gives the store admin steps when `zernio_run` finds no store account (a store on the older route).
- The trends skill uses hashtag search for topics only, and names Instagram's limit of 30 hashtags in 7 days.
- The offers skill now routes "end a discount" and "stop a promo code" requests. Two routing cases cover it.
- Checks: `pnpm contracts` no drift, `pnpm skills:check` up to date (offers 1.1.7, trends 1.1.3), catalog 1,858 pass, offline skill evals 100 percent routing.

## How to test

```bash
pnpm test --filter @cmo/core -- zernio-run-policy
```

## Follow-ups

- The 4 other "missed value" ideas wait for the owner: Meta call and message ads, pause-only ad rules, Facebook Page images and greetings, store stock.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/601?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
