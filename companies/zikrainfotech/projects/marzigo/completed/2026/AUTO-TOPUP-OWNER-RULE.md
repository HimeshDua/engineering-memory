<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AUTO-TOPUP-OWNER-RULE",
  "title": "Auto top-up part 2: the owner sets the rule (asked by Ansar)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/auto-topup-owner-rule",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/auto-topup-owner-rule",
  "claimId": "69b0a7fe-667d-4330-9995-10b8ca9dd638",
  "startedAt": "2026-12-31T16:02:05.0419648+05:00",
  "updatedAt": "2026-12-31T13:19:17Z",
  "completedAt": "2026-12-31T13:19:17Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Stacked on AUTO-TOPUP-SAFE-CHARGING; PR 934 is merged",
  "changeRequest": {
    "provider": "github",
    "id": "940",
    "url": "https://github.com/marzigo/marzigo/pull/940",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/auto-topup-owner-rule",
    "title": "Auto top-up part 2: the owner sets when, how much, and the most in a month",
    "updatedAt": "2026-12-31T13:19:19Z",
    "mergedAt": "2026-12-31T13:19:17Z",
    "closedAt": "2026-12-31T13:19:17Z"
  }
}
engineering-memory:metadata:end -->

# AUTO-TOPUP-OWNER-RULE: Auto top-up part 2: the owner sets the rule (asked by Ansar)

## Summary
<!-- engineering-memory:summary:start -->
The owner of a wallet can choose when auto top-up adds credits, how much it adds, and the most it adds in a month, on the Billing page. Asked by Ansar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Every business had the same fixed rule (below $5, add $20, at most $100 a month), and an owner could only switch it on or off.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
New feature: the three amounts came from settings of the server, with no place for an owner to choose them.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1473: three amounts, saved together, with a record of who agreed to what; the $2,500 highest monthly amount waits for a yes from the team.
- D1474 and D1475: which signals ask for a top-up, and when a paid call may take one.
- D1476: automatic card charges carry the unscheduled label.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The Billing page has Change: when the balance falls below, how much to add, and the most to add in a month.
2. A save charges only the amount its button named; when the balance or the rule changed meanwhile, nothing is saved or charged.
3. A save of the amounts never touches the switch, and the switch can always be turned off.
4. A signal at the owner's own line, on save and once an hour, and one email when the month has no room for one more top-up.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/billing: autotopup.ts, autotopup-rule.ts, rules.ts; packages/core/src/notify; apps/jobs/src/billing.ts.
- apps/app/src/billing (routes.ts, overview.ts), apps/web/src/pages/settings/billing-auto-top-up.tsx, tests/billing/wallet.e2e.ts.
- Migration core 0116_auto_topup_owner_rule. Decisions D1473 to D1476. Stripe package 23.4.0.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI check job green on 43e5da4bb, which holds main with part 1: typecheck, lint, all tests and build.
- On 43e5da4bb the Preview, MCP Inspector and e2e are green too (309 e2e tests passed, 35 skipped; the five new tests of the rule form ran). Not tested yet: a real charge on staging with Stripe's test cards, because Previews do not run cmo-jobs.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T16:02:05.0419648+05:00 — Task claimed.
- 2026-12-31T16:02:06.1335069+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T17:10:53.4063090+05:00 — First GPT-6.3 Astra high review of the draft: 9 findings, 4 fixed (own save address, a second check for a paid call, the lost monthly email, one test), 5 rejected with reasons.
- 2026-12-31T17:25:57.1161479+05:00 — Second independent review (Codex Astra, high): 16 findings. Fixed 12 of them: an old tab could turn auto top-up on again, a save could charge without the button saying so, the switch could not be turned off on a paused wallet, 20,00 read as 2000 dollars, and smaller ones. Rejected the rest with reasons: one wallet pays for one business, and cmo-jobs is released before cmo-app.
- 2026-12-31T17:46:08.5046014+05:00 — Correction of the second review: of 16 findings 14 were fixed (one of them in the docs) and 2 did not apply.
- 2026-12-31T17:46:11.5623149+05:00 — Himesh said on 2026-12-31 to merge both PRs when every check is green: PR 938 first, then PR 940. The $2,500 highest monthly amount still waits for a yes from the team before a release.
- 2026-12-31T13:19:17Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The owner of a wallet now chooses when auto top-up adds credits, how much it adds, and the most it adds in a month. Part 2 of 2. Suggested by Ansar. Decisions: D1473 to D1476.

Part 1 is merged: https://github.com/marzigo/marzigo/pull/938

## What changes for owners
- The Auto top-up row on the Billing page has **Change**: three amounts, and one sentence that repeats the rule in words.
- Saving below the line charges at once, and the button says so first: "Save and add $50".
- The row shows what was added this month: "$100 of $300 added this month."
- One email a month says that the month has no room for one more top-up.
- Auto top-up can be turned off at any time, also while the wallet is paused.
- **An owner who changes nothing keeps today's rule:** below $5, add $20, at most $100 a month. One small difference: the balance is compared in whole cents, so $4.996 still reads as $5.00.

## How it works
- A saved rule has three signals: the charge that crosses the owner's line, the save itself, and a check once an hour. All ask at the one door from part 1, so together they start one top-up.
- A paid call that one top-up cannot cover charges nothing when the balance is above the line. The AI app hears how much is missing.
- The page sends the charge it named, and the server works it out again. When the two differ, because the balance or the rule changed meanwhile, nothing is saved or charged and the owner looks again.
- A save of the amounts leaves the switch alone, so an old tab never turns auto top-up on again.
- The rule has its own save address, so an older server refuses it while a release runs.
- Each save keeps who, when, the amounts and the version of the words on the screen (`autotopup_change`).
- A saved card's charge tells the bank it is an `unscheduled` one, as Stripe asks for top-ups.

## Reviews
Two independent reviews of the whole change, 25 points in all. The real ones are fixed, each with a test. The largest: an old tab could turn auto top-up on again, and a save could charge when the button did not say so.

## Open questions
- [ ] The highest amount an owner may set for a month: **$2,500**, the same as the largest top-up by hand.
- [ ] The starting amount for a month stays at **$100**.

## How to test
1. CI: `packages/core/test/billing/autotopup-rule.test.ts` (the race test is in "everything at once"), `apps/app/test/billing/stripe.test.ts` and `tests/billing/wallet.e2e.ts`.
2. Preview, Settings, Billing: open Change, try a line above the amount, then save a good rule. Look at it at 375 px, in light and dark.
3. Staging, with Stripe's test cards: save a rule above the balance and see one charge. Do it once with a card and once with Link, and check that only the card's payment has the label.

Previews do not run `cmo-jobs`, so the charge itself and the hourly check run only on staging.

## Before the release
- [ ] The two answers above.
- [ ] The staging test above, right after the merge.
- [ ] Before and after pictures of the Billing row.

## Plan updates
- `plan/architecture/tech-stack.md`: `stripe` 23.0.0 becomes 23.4.0 (API `2026-12-16.endive`).

Migration: `0116_auto_topup_owner_rule`, it only adds.

<!-- engineering-memory:change-description:end -->
