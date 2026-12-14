<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-MONEY",
  "title": "New wallet brakes, sign-up credit state, auto top-up limit, over-hold log",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/money-new-wallet-brakes",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-money",
  "claimId": "4807f923-efc2-41cf-9ef3-83a0c6058828",
  "startedAt": "2026-12-14T16:10:38.8601306+05:00",
  "updatedAt": "2026-12-14T17:03:04.0741606+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix set of 2026-12-14, one area per branch. Matches are keyword hits: sibling LAUNCH-* tasks own other areas and files, PR 599 is the business-link connect flow, and the historical records are closed.",
  "changeRequest": {
    "provider": "github",
    "id": "719",
    "url": "https://github.com/marzigo/marzigo/pull/719",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "launch/money-new-wallet-brakes",
    "title": "Launch money: brakes on new wallets, honest sign-up credit, late auto top-ups counted",
    "updatedAt": "2026-12-14T12:02:30Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LAUNCH-MONEY: New wallet brakes, sign-up credit state, auto top-up limit, over-hold log

## Summary
<!-- engineering-memory:summary:start -->
A stolen card can no longer turn into a large vendor bill on a fresh wallet, owners past the sign-up credit cap see that their credit is on its way, and late auto top-ups and over-hold bills become visible.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Launch audit 2026-12-14: top-up credit was spendable at once with caps up to 100,000 dollars and disputes only froze the wallet; Getting started promised sign-up credit that the 200-a-day cap could hold; late webhooks let auto top-up pass its monthly limit; over-hold bills were capped silently.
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
1. new-wallet brake: month cap is min(owner cap, NEW_WALLET_CAP_MAX_MICRO) until a card payment settles NEW_WALLET_SETTLE_DAYS, enforced by the spend_counter CHECK in the reserve batch (D1093),3D Secure on a wallet first Checkout only (D1094),signupCreditState granted, pending, none feeds Getting started, add business and the insufficient_funds hint; accepted auto top-up tries keep counting (D1095),cost_over_hold log and daily alert shared with media; cap alert keys include the cap amount (D1096, D1093)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core vitest: new-wallet-brake 9 (100-batch race), caps 13, notify 11, signup-credit 40, gates 57, autotopup 9, media 52, over-hold 2,app vitest: roles 7, signup-credit 11, business-routes 7, stripe; web: getting-started 28, add-business 2,tsc core, workflows, testing, web, app, jobs clean; biome clean; no migration,two Opus high reviews (core paths; Stripe and screens): no P1, one P2 and six P3, all fixed in db2da9e8e; spec question on the 250 dollar bound left for the owner
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:10:38.8601306+05:00 — Task claimed.
- 2026-12-14T16:10:39.6013800+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:03:04.0741606+05:00 — Draft PR passed the check job and is marked ready for review; Preview e2e runs next.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **New wallets have a spend limit.** A business whose wallet has no card payment older than 7 days (with no open or lost dispute) can spend at most $250.00 a month on paid tools, whatever monthly cap the owner set. A paid call past it is refused with: "This business's wallet is new, so it can spend at most $250.00 a month on paid tools. The limit lifts on <day>. Nothing was charged." The limit is enforced on the business's month spend counter inside the reserve batch, so parallel calls cannot pass it. Saving a higher cap still works; the Billing toast says the limit and when it lifts. The refusal's hint tells the AI not to retry before the earlier of the lift day and the month's reset. Cap alert keys now carry the cap amount, so the limit's 50 to 100 percent alerts at $250 do not swallow the owner's own cap alerts later that month (expect one repeat alert per already-alerted counter after deploy). (D1093)
- **3D Secure on the first top-up.** A wallet's Checkout asks the bank for 3D Secure until the wallet has a succeeded card payment. Later top-ups and auto top-ups are unchanged. (D1094)
- **Sign-up credit says what is true.** Getting started's audit line says "You can use your $5.00 sign-up credit for the audit." only when the credit is there, "Your $5.00 sign-up credit is on its way." when a cap held it, and nothing otherwise. No time is promised: a person gets at most 5 grants a day and a backlog past the daily cap waits longer. With the grant turned off (no `SIGNUP_CREDIT_HASH_KEY`, or an unknown environment) a held grant reads as none everywhere. The insufficient_funds hint adds one line while the grant is pending. Add a business says "New businesses get $5.00 of sign-up credit", and its success card shows "Owner, $5.00 wallet", "Owner, $5.00 credit on its way" or "Owner, $0.00 wallet". Every amount comes from `SIGNUP_CREDIT_MICRO`. (D1095)
- **Auto top-up never passes its monthly most.** A try Stripe accepted counts toward the monthly most until the webhook marks it succeeded, however late the webhook is. (D1095)
- **A bill above the hold is visible.** The charge stays at the hold. callTool now logs `cost_over_hold` and sends the team one alert a day per business once the amount over passes $1 (the D877 alert, shared with clip jobs). (D1096)

No price changes, so no Plan updates. No migration.

## How to test

1. New wallet: on a Preview, sign up, raise the monthly limit to $5,000 on Billing. The toast says paid tools can spend at most $250.00 a month until a card payment has settled for 7 days. Add credits with a Stripe test card; the Checkout page asks for 3D Secure (test card 4000 0027 6000 3184 shows the challenge). Add credits again: no 3D Secure request.
2. Sign-up credit: a new `e2e+signup...` address sees "You can use your $5.00 sign-up credit for the audit." on the audit step. Add a business from the switcher: the card says "Owner, $5.00 wallet".
3. Config: `NEW_WALLET_CAP_MAX_MICRO` (250000000) and `NEW_WALLET_SETTLE_DAYS` (7) are in every environment of cmo-app and cmo-jobs; `0` in either turns the limit off.

## Screens changed

- Getting started, audit step: the line above the copy box.
- Add a business: the footer line and the success card's wallet line.
- Billing, Change limit dialog: the saved toast gains a second line when the new-wallet limit applies.

Screenshots: to add from the Preview.

## Follow-ups

- Person step: set Stripe Radar rules for first payments in the Stripe dashboard (for example, block or review a first payment over a set amount, or when 3D Secure is not supported).
- Owner confirms the $250 a month and 7 days (recommended values, config only).
- No staff override exists to lift the limit for one wallet. A real customer who hits $250 in week one waits for the day the refusal names. Add a staff action if this happens.
- The Billing page shows the owner's cap, not the new-wallet limit, until a call is refused or the cap is saved. Show the limit there too.

## Spec questions

- 7 days is short next to card dispute windows (up to 120 days). The limit bounds the first week's loss only. Is 7 days what the owner wants, or should it also need a second payment?
- The new-wallet limit is per calendar month and lifts after any first payment settles, so "$250 at most" is not a lifetime bound. Two ways past it:
  - Month edge: pay on December 28, spend $250 in December, then $250 more from January 1 until the lift on January 4.
  - Small first payment: one $20 Checkout, wait 7 days, then a $2,500 top-up spends with no limit.

  Two options for the owner: (a) measure the $250 over the window from the first payment to the lift, not per calendar month; (b) restart the settle clock on each large top-up (above a set amount), so new money waits its own 7 days. Both need code beyond this PR; which one, or keep as is?
- A charge Stripe accepted that later fails keeps counting toward the auto top-up monthly most for that month, since no failure webhook is subscribed. This is the safe side; confirm.

## Checks run

- `npx vitest run` one file at a time, all passing:
  - packages/core: test/ledger/new-wallet-brake.test.ts (8), test/ledger/caps.test.ts (13), test/ledger/race.test.ts (2), test/billing/autotopup.test.ts (9), test/billing/signup-credit.test.ts (40), test/tools/gates.test.ts (56), test/tools/over-hold.test.ts (2), test/media.test.ts (52), test/dream-charge.test.ts (24), test/billing/webhook.test.ts (13), test/billing/local-currency.test.ts (19), test/tools/race.test.ts (4), test/start-speed.test.ts (5), test/usage/service.test.ts (4), test/approvals/task-budget.test.ts (34)
  - apps/app: test/account/roles.test.ts (7), test/billing/stripe.test.ts (10), test/auth/signup-credit.test.ts (11)
  - apps/web: src/pages/getting-started.test.tsx (28), src/pages/auth/add-business.test.tsx (2)
- `npx tsc --noEmit`: packages/core, packages/workflows, packages/testing, apps/web, apps/app (src and test, after `wrangler types`), apps/jobs (src and test): no errors.
- `npx biome check` on every changed file: no errors.
- After review fixes (one file at a time, all passing): core new-wallet-brake (9), caps (13), notify (11), signup-credit (40), gates (57), autotopup (9), media (52); app roles (7), signup-credit (11), business-routes (7); web getting-started (28), add-business (2). `npx tsc --noEmit` clean for core, workflows, web, app (src and test). Biome clean on the 19 changed files.
- No test drives the guarded new-wallet read in the cap PATCH into its failure path (the route test cannot swap the Worker's vars); the guard is a plain try/catch with one log line.
- Not run: e2e (updated: tests/account/add-business.e2e.ts, tests/onboarding/onboarding.e2e.ts, tests/wallet/signup-credit.e2e.ts; CI runs them), `pnpm check`, builds. No tool schema changed, so `pnpm contracts` was not needed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799840947&installation_model_id=444514&pr_number=719&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F719&variant=show_it_working&signature=981fa8f8be3754bee05ac6b4385440412ef3776e0bdc7e6e4a506d21f4449b3c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/719?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
