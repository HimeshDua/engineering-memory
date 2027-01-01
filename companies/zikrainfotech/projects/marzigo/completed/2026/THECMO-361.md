<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-361",
  "title": "Stop the daily charge for an account Zernio lists as disconnected",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-361-broken-login-charge",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-361",
  "claimId": "d895dad3-14e7-40a1-870b-eb619ff27278",
  "startedAt": "2026-12-30T18:40:26.2843160+05:00",
  "updatedAt": "2027-01-01T21:33:53.9627012+05:00",
  "completedAt": "2026-12-30T15:40:19Z",
  "fixCount": 11,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished tasks share the words zernio and billing. THECMO-282 parks accounts a wallet cannot pay for; THECMO-362 asks about a leaver's accounts. This one stops the charge for an account whose login broke while its wallet can pay.",
  "changeRequest": {
    "provider": "github",
    "id": "927",
    "url": "https://github.com/marzigo/marzigo/pull/927",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-361-broken-login-charge",
    "title": "THECMO-361: stop the daily charge when an account's login breaks",
    "updatedAt": "2026-12-30T15:40:22Z",
    "mergedAt": "2026-12-30T15:40:19Z",
    "closedAt": "2026-12-30T15:40:19Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-361: Stop the daily charge for an account Zernio lists as disconnected

## Summary
<!-- engineering-memory:summary:start -->
A business no longer pays the daily charge for an account whose login broke, once Zernio lists it as disconnected; the charge starts again when the account is connected. Asked by Sami.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Zernio does not bill an account it lists as disconnected (measured 2026-12-30: 2 such accounts, 0 on the bill), but Marzigo kept charging the business $0.0667 a day for it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The daily charge looked only at accounts being removed or unpaid. Nothing kept how Zernio lists an account, so a disconnected one was charged like a working one.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1456: an account Zernio lists as disconnected is not charged until it is connected again. One Zernio lists as connected and only asks to sign in again is still charged, and the owner is told.
- Himesh approved the build on 2026-12-30. Sami's choice is not written on the ticket.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. connection.zernio_disconnected_at (core migration 0113) says since when; the webhook, the daily health check and each Connections sync set and clear it.
2. The hourly charge, the first-day charge and the unpaid pause skip a row that has it, inside the same batch, so a disconnect during a run is not charged.
3. An unpaid pause ends when the login breaks; after a reconnect the hourly run charges or pauses it afresh. A parked account is unparked only once it is connected.
4. The reconnect email, the account page, Social accounts, Billing and the help article say if the charge stopped or goes on.
5. An account paused as unpaid keeps its unpaid time through a broken login and is paused again once connected, so a parked one is never unparked without a payment (review finding).
6. The email and account page say the charge goes on until a disconnect, for an account that only needs a new sign-in; a list email says it per account (review finding).
7. The leaver list of THECMO-362 shows no monthly cost for an account that lost its connection, and its pop-up no longer says the AI can still use a kept account that must be connected again.
8. An account is no longer paused as unpaid when its day was paid between the failed debit and the pause (Codex finding).
9. A Zernio list that does not say how an account is connected keeps the row as it is, so a stopped charge does not start again (Codex finding).
10. Billing counts only charged accounts at the daily price; the others get their own line (Codex finding).
11. A removed account that comes back through an unclear Zernio list starts its 14 unpaid days only once it is connected (Codex recheck finding).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core billing, social, ads, alerts and connections; packages/adapters zernio; apps/jobs health check; apps/app and apps/web account and billing screens; apps/www help article connect-again.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent review by Opus 5.6 at extra-high effort of commit 6551a8537: no wrong charge, two P2 findings and five small ones, fixed in 50dd2b8b2.
- The new SET rule was run on an in-memory SQLite table: ten state changes, all as expected.
- GitHub check job green on the first commit 6551a8537.
- Second independent review by Opus 5.6 at extra-high effort of the code combined with PR 926 (842ba3ad3): no wrong charge; one old test and one pop-up text fixed.
- GitHub check job, Preview and MCP Inspector green on 4a833cae3; the new help text was read on the Preview.
- Independent Codex review (GPT-6.2-Sol, high) of 4a833cae3 in two scopes: 13 points, 4 real ones fixed in 33445cb16, the rest older than this change, already covered or at most one day of charge.
- Codex recheck (GPT-6.2-Sol, high) of 33445cb16: one rare case and three weak tests, all fixed in the next commit; the changed SQL rule was run on an in-memory SQLite table, 11 cases as expected.
- All GitHub checks green on the merged head d1523be2a: check job, Preview, MCP Inspector and e2e (462 passed, 7 passed on a retry, 80 skipped).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T18:40:26.2843160+05:00 — Task claimed.
- 2026-12-30T18:40:28.0715186+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T19:30:01.0842448+05:00 — PR 926 (THECMO-362) merged first on 2026-12-30, because both change the same account code. PR 927 holds the combined code and merges when every check is green.
- 2026-12-30T19:30:09.1067701+05:00 — Open question, no ticket yet: an owner who works alone and quits while timed jobs run keeps paying, and nobody notices. THECMO-368 does not catch it, because it counts timed jobs as use. Suggested: after 60 days with no person using Marzigo, email the owner with one button to pause everything. Sami would decide.
- 2026-12-30T19:36:24.8924052+05:00 — PR 927 at 4a833cae3 holds all review fixes and the merged PR 926 code. Its GitHub check is still running; the Preview, MCP Inspector and e2e come next. Himesh approved the merge once every check is green. Owed before a release: an answer from Sami on the charge rule.
- 2026-12-30T19:56:35.5809696+05:00 — Follow-up without a ticket: listAccounts ignores the more-pages flag of Zernio, so a list cut short would read as removed accounts and the clean-up could remove them at Zernio. Older than this change.
- 2026-12-30T20:39:01.5932445+05:00 — Ready to merge at d1523be2a; Himesh asked for the merge once green. Not released. Owed before a release: the answer of Sami on the ticket. Owed after: one before and one after screenshot of an account page, and a look at the first production run after the release.
- 2026-12-30T15:40:19Z — Change request merged.
- 2027-01-01T21:33:53.9627012+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When a connected account's login stops working, its daily charge ($0.0667) now stops from the next day. It starts again when the account is connected.

Why: our supplier does not bill us for such an account, but we kept charging the business. Measured on 30 December 2026: both disconnected accounts were missing from the supplier's bill, and the 184 billed accounts matched the day's charge.

There are two kinds of broken login, and the owner is now told which one it is:

| The supplier says | Our charge | The owner reads |
|---|---|---|
| Disconnected | Stops | "No daily charge until you reconnect it." |
| Connected, but sign in again | Goes on, because the supplier's docs say it bills us | "It goes on while the account waits for a new sign-in. Disconnect the account to stop it." |

- New column `connection.zernio_disconnected_at` (core migration 0113, expand only). It is set by the webhook at once, by the daily health check, and by each sync of the Connections page.
- The hourly charge, the first-day charge and the "unpaid" pause all skip an account that has it. The check sits inside the charge's own batch, so a disconnect during a run is not charged.
- An account that was paused as unpaid stays owed for: after a reconnect it is paused again with a new 14-day clock, and works only after a real charge.
- The reconnect email, the account's page, Social accounts, Billing and the help article say if the charge stopped or goes on. The staff console shows "not charged".
- A list that does not say how an account is connected changes nothing: a stopped charge stays stopped.
- An account is no longer paused when its day was paid between the failed charge and the pause.
- Billing counts only charged accounts at the daily price. The others get their own line: "1 account is not charged until you reconnect it."
- The list of a leaving person's accounts (THECMO-362) shows no monthly cost for an account that lost its connection, and says to connect it again before the AI can use it.
- Decision: D1456.

Himesh asked for this fix. Sami's choice is not written on the ticket yet.

## How to test

1. On the Preview, open Social accounts with a disconnected account: its row reads "No charge until you reconnect".
2. Open that account's page: Charge reads "No daily charge until you reconnect it."
3. An account that only needs a new sign-in still shows the daily price, with the line that it goes on.

Tests: no charge while disconnected, charge again after a reconnect, a disconnect in the middle of a charge run (wallet full and wallet empty), a payment or a disconnect between a failed charge and the pause, three runs racing, ad accounts, the unpaid clock, parked accounts, webhook and daily check in both directions, the email texts and the screens.

## Known limits

- Not measured: whether the supplier really bills an account that is connected but asks for a new sign-in. No account was in that state.
- Days charged before this change are not given back (2 accounts at most).
- A webhook that arrives late or out of order can hold the wrong state until the next daily check or the next visit to Connections, so one day's charge can be wrong. The same can happen once while the new version rolls out.

## Follow-ups

- `listAccounts` ignores the supplier's "there are more pages" flag. A list cut short would read as removed accounts, and the clean-up could then remove them at the supplier. This is older than this change and needs a fix of its own.
- The "remove a person" pop-up does not say that a kept account is paused for an unpaid charge (THECMO-362).
- An account the supplier no longer lists at all is still charged until someone opens Connections.
- The reconnect email for an account that is still charged can repeat about once a week, because each daily charge moves the row's `updated_at`. This is older than this change.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
