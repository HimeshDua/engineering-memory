<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ZERNIO-AD-ACCOUNTS",
  "title": "Marzigo opens the ad account (Google, Microsoft, LinkedIn, TikTok)",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-ad-accounts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/zernio-ad-accounts",
  "claimId": "3b2736c4-7e7c-4c43-bf00-379ca4141671",
  "startedAt": "2026-12-31T15:36:48.7386684+05:00",
  "updatedAt": "2026-12-31T16:11:10Z",
  "completedAt": null,
  "fixCount": 12,
  "relatedTaskIds": [],
  "overlapDecision": "Only keyword matches with finished Zernio, ads and Stripe tasks. None opens ad accounts through Zernio or holds ad money.",
  "changeRequest": {
    "provider": "github",
    "id": "941",
    "url": "https://github.com/marzigo/marzigo/pull/941",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/zernio-ad-accounts",
    "title": "Open an ad account for a business and pay for its ads with ad money",
    "updatedAt": "2026-12-31T16:11:10Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ZERNIO-AD-ACCOUNTS: Marzigo opens the ad account (Google, Microsoft, LinkedIn, TikTok)

## Summary
<!-- engineering-memory:summary:start -->
A business with no ad account can let Marzigo open one on Google, Microsoft, LinkedIn or TikTok and pay for its ads by card, with no fee on top. Built and switched off.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
New businesses cannot run ads until they open and verify their own ad account on each network, which takes days and often fails. Himesh asked to use Zernio's ad accounts for it, for four networks.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No fee on ad money, 0 markup: decided by Khaja Samiuddin in the team chat on 2026-12-31, in answer to Himesh's 7 percent idea (D1465).,A guard every 15 minutes keeps each account inside the money its business paid in (D1466).,One account per network, four networks chosen by Himesh, shipped switched off by a release flag, on in production only since staging shares the Zernio account (D1467).
- A refund frees room in the 30 days only when Stripe says it succeeded, and an open payment page keeps its place until Stripe says it was not paid (D1465).
- The review's question, the answer and the reason of a refusal live only at the provider; no email, tool, approval or row carries them (D1467).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. First review round: gaps in ad money and the spend guard closed (commit 29aa8ce55).
2. Second round, money: refunds look at Stripe before every send, late payment pages keep their place, partly lost disputes count (commit b91879045).
3. Second round, guard: one sync at a time with its own token, unconfirmed limits do not count, unreachable accounts keep their share, late reports never win.
4. Second round, access: an account is filed only from the business's own profile, a refused opening's login is protected, every change names its application.
5. A Stripe 409 (the first request with this key still runs) is never a final refusal, so a refund waits and cannot be paid twice (commit 32b1b4c01).
6. Papers for the review can be uploaded: Workers refuse redirect "error" in fetch, so the upload uses "manual" (commit eedc764b3).
7. Ad account emails are on the list of platform emails, so they never use the email allowance or the wallet (commit eedc764b3).
8. Third review, spend guard: spend a month or a closed account still had on the way stays reserved (new columns counted_at and carried_micro), a held day with no charge yet is put on file, and the team hears when the guard cannot reach every business.
9. Third review, access: an account moved to another profile or application at the provider is never written to, a yes for one application opens no account under another one, and a raw reply never shows the legal name of an opened account.
10. Third review, openings: an opening whose answer got lost waits one day before the owner can ask again, and the team hears after 30 minutes.
11. Third review, refunds: the job looks for the other refunds of the business at Stripe first, so one payment is not paid back twice.
12. Migration 0118_managed_ads_carried is separate from 0117, because the shared Preview database had already run 0117.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- New: packages/core/src/ad-money, packages/core/src/managed-ads, apps/app/src/ads/managed-routes.ts, the Ad accounts page and its e2e test, migration 0115, docs/runbooks/ad-accounts.md.,Changed: Stripe webhook, ads connections and clean-up paths, zernio.run policy (reads and pauses of these accounts are closed), team alerts and owner emails.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 941 check job green on 6de86dd03 with main merged in: typecheck, lint, build, all tests, tool contracts and skill evals.
- Not run yet: the e2e test and the Preview (they need the PR marked ready), a look at the page at 375 px, dark and axe, and a real account.
- PR 941 ready run green on 6de86dd03: check, Preview, MCP Inspector and e2e (587 passed, 84 skipped). The four ad accounts page tests pass, with 375 px, light, dark and axe.
- Still not done: a person looking at the page, a second review of the last fixes, and a real account.
- Third independent review of PR 941 found 24 problems: 7 in money, 17 in the guard and access. 23 are fixed with tests. The last one, two budget cuts at the same moment that end as an unsigned raise, was already on main and gets its own change. The last fixes were not reviewed again.
- PR 941 run 52991469528 green on 1349b1979 after the third review: typecheck, lint, build, contracts, skill checks and 17,695 tests (22 skipped), then Preview, MCP Inspector and e2e.
- Not done: a person looking at the page, a real account, a second review of the last fixes.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T15:36:48.7386684+05:00 — Task claimed.
- 2026-12-31T15:36:49.8475910+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T17:44:31.7210746+05:00 — Draft PR 941 opened. Both review rounds found real issues; the fixes of the second round were not reviewed again.
- 2026-12-31T17:44:32.8888072+05:00 — PRs 938 and 940 take migrations 0115 and 0116 and merge first; managed_ads is generated again on top after that.
- 2026-12-31T18:38:42.4990265+05:00 — PRs 938 and 940 merged into the branch; the migration is now 0117_managed_ads. The first full test run had 16 failures, all fixed.
- 2026-12-31T19:47:58.7661811+05:00 — PR 941 marked ready for review on the owner's word. It stays one PR: the owner said no to splitting it.
- 2026-12-31T21:11:18.2814743+05:00 — The owner asked to run the review, fix what it finds, merge PR 941 when green and update this record.
- 2026-12-31T21:11:20.3967649+05:00 — Open before it is switched on: the team decides on the shared balance, a lawyer reads the ad money terms, four Stripe events and the new ads events are added to the live webhooks, and one small Google test with our own business.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A business with no ad account can let Marzigo open one on Google, Microsoft, LinkedIn or TikTok, and pay for its ads by card in Marzigo. **It ships switched off.** Nothing changes for anyone until a person follows `docs/runbooks/ad-accounts.md`. Decisions: D1465, D1466, D1467.

Asked for by Himesh. Khaja Samiuddin decided on 2026-12-31 that Marzigo adds no fee.

## How it works
1. **Ad money.** The business pays $20 to $500 at a time, at most $1,000 in 30 days. It is a balance next to credits, every dollar is for ads, and what is not spent goes back to the card.
2. **Opening.** The owner gives the legal details once on the new page. They go straight to the provider and are never kept here. The review's questions and the reason of a refusal stay there too: owners and admins read them fresh on the page. One account per network.
3. **The guard.** Every 15 minutes it books the reported spend, sets each account's monthly limit to what is left, and pauses the ads when the money is used up. An ad starts only when the money covers two days of its budget.
4. **Running ads.** The account becomes a normal ads connection, so every ads tool works on it. New tools: `ads.account_open`, `ads.account_status`, `ads.account_manage`.

## What to look at first
- Money: `packages/core/src/ad-money` (top-up, refund, dispute) and the Stripe webhook.
- Spend: `packages/core/src/managed-ads/{plan,sync,guard}.ts`.
- One business never reaches another one's account: `packages/core/src/managed-ads/open.ts` and `protect.ts`.

## Known limits
- Marzigo pays the card costs, about $3.20 on a $100 payment.
- A refund made in Stripe's dashboard in the same second as one from the page can pay the money back twice. The runbook says never to do that.
- The provider counts a month from the 1st in UTC. Until the guard's next run, 15 minutes at most, last month's limit applies to the new month, and what the old month's last hours cost is not known until the report has it.
- An opening whose answer got lost blocks a second try on that network for up to one day. The team hears about it after half an hour.
- Not checked with Stripe: whether it allows a refund of a disputed payment that was partly lost.
- Production only: staging shares the same provider account, so an account opened there would spend real money.

## Before it is switched on
- [ ] The team decides who tops up the shared balance, how much it holds, and who answers a suspended account.
- [ ] A lawyer reads the terms for ad money.
- [ ] Four new Stripe events are added to the live webhook, and the new ads events to the provider's webhook (runbook, "Switch it on").
- [ ] One small Google test with our own business.

## Checks
- Reviewed three times by a second reviewer. The second round found 27 problems and the third found 24, in money, spend limits and access. All are fixed but one, which is already on `main` (see Follow-ups). The last fixes were **not** reviewed again.
- The third round changed the most in these places: what a month or a closed account still had on the way stays reserved, an account that was moved at the provider is never written to, a yes for one application opens nothing under another one, and a refund first looks for the business's other refunds at Stripe.
- The check job is green on this branch with main merged in: typecheck, lint, build, every test, the tool contracts and the skill checks. No test was run on the laptop.
- The first full run found 16 failing tests. Two were real mistakes in this change: papers for the review could never be uploaded, and the ad account emails were missing from the list of Marzigo's own free emails. One was a sentence on the page that broke the wording rules. All are fixed.
- While merging PR 938: a refund that Stripe says is still being worked on (a 409) was read as refused, which could put the money back on the balance and also on the card. It now waits. It has its own test.
- The Preview, the MCP Inspector and e2e are green too. The four tests of this page pass: the feature off, the first visit, a pause and a payment, and the fit at 375 px in light and dark with no serious axe issue.
- Those e2e tests answer the page's calls themselves. No person has looked at the page yet.
- No real account was opened and no money moved.

## How to test
1. On the Preview, open `/app/ad-accounts`: with the switch off, there is no such page and no link to it.
2. The e2e test in `tests/ad-accounts` answers the page's calls itself, so it shows the page as it is once the feature is on.
3. Money, guard and opening: the tests in `packages/core/test/{ad-money,managed-ads}`, `apps/app/test/ads` and `apps/jobs/test/managed-ads.test.ts`, all against fakes.

Migrations: `0117_managed_ads` adds tables and one column. `0118_managed_ads_carried` adds two more columns. It is separate because the shared Preview database had already run 0117.

No release note: nobody can see this yet.

## Follow-ups
- Already on `main`: two budget cuts for one campaign at the same moment can end as a raise nobody signed. It gets its own change.
- Pictures of the page.
- A link to the page in the sidebar. Today it is reached from Connections.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801313008&installation_model_id=444514&pr_number=941&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F941&variant=show_it_working&signature=f48a3235e4f3185c585e471b0969ddd522f76084973ff61a60c71606838a83f7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/941?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
