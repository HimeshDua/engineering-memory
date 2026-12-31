<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AUTO-TOPUP-SAFE-CHARGING",
  "title": "Auto top-up part 1: safe charging (asked by Ansar)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/auto-topup-safe-charging",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/auto-topup-safe-charging",
  "claimId": "2dd24c87-49f1-4189-804c-fa7cb46699a8",
  "startedAt": "2026-12-31T16:01:49.6113143+05:00",
  "updatedAt": "2026-12-31T12:49:54Z",
  "completedAt": "2026-12-31T12:49:54Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "PR 934 (D1463) and PR 719 (D1095) are merged; this builds on them with one open try per wallet and unknown-result recovery",
  "changeRequest": {
    "provider": "github",
    "id": "938",
    "url": "https://github.com/marzigo/marzigo/pull/938",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/auto-topup-safe-charging",
    "title": "Auto top-up part 1: charge a card once, and stop when it keeps failing",
    "updatedAt": "2026-12-31T12:49:56Z",
    "mergedAt": "2026-12-31T12:49:54Z",
    "closedAt": "2026-12-31T12:49:54Z"
  }
}
engineering-memory:metadata:end -->

# AUTO-TOPUP-SAFE-CHARGING: Auto top-up part 1: safe charging (asked by Ansar)

## Summary
<!-- engineering-memory:summary:start -->
Auto top-up now makes one charge for one need: a slow or lost answer from Stripe can no longer charge a card twice, and a bad card pauses it with an email. Asked by Ansar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A lost answer from Stripe, a late webhook or two signals at once could start a second charge, and a declined card was tried again and again.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
A try was closed by time, before anyone knew if Stripe had charged the card, and nothing stopped a new one after that.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1468: one open try per wallet; a try whose result is unknown stays open until Stripe answers.
- D1469 to D1471: emails, pauses after declines, and how refunds and link payments count.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. One open try per wallet, held by a unique index, so two signals never start two charges.
2. An unclear answer from Stripe keeps the try open as checking; a job looks it up at Stripe, and only the signed webhook adds credit.
3. After a decline it waits 1 hour, then 24 hours, then pauses; the emails and the Billing page say why.
4. Staff can close a top-up that Stripe does not show, after one more check at Stripe.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/billing: autotopup.ts, autotopup-results.ts, autotopup-recovery.ts, webhook.ts, stripe.ts.
- apps/jobs (recovery job every 5 minutes), apps/app admin route Close top-up, the Billing page row and the billing emails.
- Migration core 0115_auto_topup_safe_charging. Decisions D1468 to D1471. Runbook docs/runbooks/auto-top-up.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI check job green on c2fb61a3e: typecheck, lint, all tests and build. The PR was marked ready on 2026-12-31; Preview, MCP Inspector and e2e started.
- On c2fb61a3e the Preview, MCP Inspector and e2e are green too (133 e2e tests passed, 83 skipped on a Preview by design). Not tested yet: a real run on staging with Stripe's test cards, because Previews do not run cmo-jobs.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T16:01:49.6113143+05:00 — Task claimed.
- 2026-12-31T16:01:50.6532685+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T17:10:46.1864510+05:00 — Two GPT-6.3 Astra high reviews of the draft: 10 findings (9 fixed, 1 written in the runbook), then 12 (10 fixed, the rest rejected or a follow-up). They found real money problems.
- 2026-12-31T17:26:00.9957569+05:00 — First full CI test run: all packages pass except one list test in the app (the new staff route Close top-up was missing from the write matrix). Added it and pushed c2fb61a3e.
- 2026-12-31T12:49:54Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Auto top-up now charges a card once for one need, and stops by itself when a card keeps failing. Part 1 of 2: part 2 lets the owner choose the amounts. Suggested by Ansar. Decisions: D1468 to D1471.

**The problem.** A try stopped counting after one hour. If Stripe charged the card and its answer or the webhook got lost, the next low balance could charge the card a second time. I found this by reading the code. Nobody has reported it.

## What changes for owners
- One automatic top-up at a time. While one is open, the card is not charged again.
- After a decline it waits 1 hour, then 24 hours, and pauses at the third. It pauses at once when the bank says to stop, or the card is expired, lost or removed.
- The emails and the Billing page say why it waits, in plain words.
- A payment by hand with a card that works starts it again.

## How it works
- A unique index allows one open try for each wallet (`queued`, `charging`, `paid`, `checking`, `needs_action`).
- Right before the charge, a second guarded write checks the switch, card, amount, need, pause and month again.
- Every request to Stripe is counted, and the wallet is checked again before a repeat. A refusal after a lost answer stays unclear, because the first request may have charged the card.
- An unclear answer keeps the try open as `checking`. A job looks it up at Stripe every 5 minutes for the first hour, then once an hour. It never adds credit: only the signed webhook does.
- A payment that went back in full before its credit closes its try at Stripe's refund event, and can never add credit later.
- An email about a try goes out only while it still fits.
- When Stripe shows nothing, staff close the try in the console with proof. The console asks Stripe once more first.

## Choices to check
- A refusal of our own Stripe key pauses no wallet. It tells staff.
- Older tries have no saved card on their row, so the unique index skips them. The migration can ship with the code.
- Older tries that ended with `charge_error` got no answer from Stripe, so the card may have been charged. The migration opens them as `checking`, and the job looks them up. One that Stripe does not show closes by itself after 3 days.
- A link payment that started before this release counts as automatic. This happens once at most.

## How to test
1. CI: `packages/core/test/billing/autotopup*.test.ts` and `apps/jobs/test/autotopup.test.ts`. The race tests are in "everything at once" and "queues one try when ten 402s race".
2. Staging, with Stripe's test cards: a card that works, one that declines, and one that needs confirmation.
3. Admin console, Queues, Failed payments: a `checking` top-up has "Close top-up".

Previews do not run `cmo-jobs`, so the recovery job runs only on staging.

## Before the merge
- [ ] Staging test with Stripe's test cards, right after the merge and before a release.
- [ ] Before and after pictures of the Billing row.

## Follow-ups
- A receipt email is lost when the queue refuses it right after a credit. This is an old gap for every payment, not only auto top-up.

## After the release, by a person (`docs/runbooks/auto-top-up.md`)
- [ ] Add the event `payment_intent.payment_failed` to the Stripe webhook, on staging and on production.
- [ ] Watch Queues, Failed payments for an hour. Older top-ups with an unclear result wait there while the job looks them up.

Migration: `0115_auto_topup_safe_charging`. It adds columns and indexes, and sets those older tries to `checking`.

<!-- engineering-memory:change-description:end -->
