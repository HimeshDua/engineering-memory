<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CHATGPT-ADS-BUDGET-CHAT",
  "title": "ChatGPT ads budget changes work from chat",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/chatgpt-ads-budget-from-chat",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/lucid-archimedes-447230",
  "claimId": "a2acdd10-df7a-4965-8985-cde1f8da14b4",
  "startedAt": "2026-12-17T22:28:46.4868078+05:00",
  "updatedAt": "2026-12-18T10:59:27Z",
  "completedAt": "2026-12-18T10:59:27Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "781 is the setup flow and 786 is Zernio v2 connect/accounts; neither touches ads.budget direction, the confirm page or ads-review skill",
  "changeRequest": {
    "provider": "github",
    "id": "794",
    "url": "https://github.com/marzigo/marzigo/pull/794",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/chatgpt-ads-budget-from-chat",
    "title": "THECMO-290 (1 of 3): ChatGPT ads budget changes work from chat",
    "updatedAt": "2026-12-18T10:59:29Z",
    "mergedAt": "2026-12-18T10:59:27Z",
    "closedAt": "2026-12-18T10:59:27Z"
  }
}
engineering-memory:metadata:end -->

# CHATGPT-ADS-BUDGET-CHAT: ChatGPT ads budget changes work from chat

## Summary
<!-- engineering-memory:summary:start -->
A ChatGPT ads budget cut asked from chat now runs at once; a raise still needs the yes and the confirm tap, and the confirm page says Raise only when it is one.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On 13 Dec 2026 two OpenAI budget cuts from Claude on Ads Manager campaigns asked as raises (from null) and expired waiting for a confirm tap.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
liveBudgetOf read only one ad's live status, and an Ads Manager campaign with several ads has no single ad, so the budget read returned nulls and directionOf treated any doubt as a raise.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1240 read OpenAI budgets from GET /v2/campaigns/{id}, OpenAI only,D1241 unknown direction asks like a raise but says Change an ad budget,D1242 refused tap on ads.budget says the budget reads differently; an unknown that reads as a cut at the tap runs,D1243 confirm page staff view shows a visible read-only line
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix 1 (5970b2059, review P2): when the direction is unknown the confirm page shows no from amount instead of the stored budget.,Fix 2 (5970b2059, review P2): the cut-at-tap test asserts the Activity line Budget lowered from $60.00 to $40.00; new test covers a failed read on a Marzigo-made campaign.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- ads-budget-openai.test.ts 6 pass (5 failed before the fix, case 1 reproduced from null and Raise),ads.test.ts 246 pass; core approvals and gates 250 pass; catalog 1907 pass,skills:eval ads 58 of 58, routing 25 of 25
- pnpm check steps one at a time: typecheck, tsc tests, biome, 19 of 19 test tasks, all exit 0,confirm.e2e.ts 7 of 7 locally incl. new staff view case at 375 light and dark,after origin/main merge: contracts no drift, skills check ok, app and web tsc ok, 252 ads tests pass
- Opus high review: 0 P1, 2 P2, both fixed; ads and budget tests 253 of 253; draft check job passed on 5970b2059.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:28:46.4868078+05:00 — Task claimed.
- 2026-12-17T22:28:47.2023014+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T22:28:57.9489302+05:00 — Task rebound: Desktop session worktree is the task worktree
- 2026-12-17T22:46:08.7723567+05:00 — Task resumed.
- 2026-12-17T23:34:31.3707097+05:00 — Local branch ready; waiting for Himesh to approve push and draft PR, and for one read-only Zernio campaign read to confirm OpenAI budgets are returned
- 2026-12-18T13:49:09.6397535+05:00 — PR 794 draft, check job green on 5970b2059. Blocked on one real Zernio GET /v2/campaigns read plus the Ads Manager daily budget to prove dollars vs cents (if cents, raises read as cuts and skip the yes). Main moved (PR 796): docs-only conflict, merge of main committed locally, not pushed. Screenshots for the staff view still to add. 798 lands after this.
- 2026-12-18T13:49:49.8158809+05:00 — Correction to the line above: at record time plan A was still merging main (merge in progress, not yet committed).
- 2026-12-18T10:59:27Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- **ChatGPT ads budget cuts run from chat.** Marzigo now reads an OpenAI campaign's budget from the campaign itself (`GET /v2/campaigns/{id}`). Before, it read one ad's budget, and only when the campaign held exactly one ad. A campaign made in ChatGPT Ads Manager with several ads read nothing, so every cut asked as a raise and waited for a tap. That is what happened to the two cuts on 13 December (`"from": null`, `budget_raise`).
- **A change Marzigo cannot read still asks, with honest words.** It keeps the yes and the confirm tap, but the preview says "Change an ad budget" and explains why it asks. "Raise an ad budget" shows only for a known raise.
- **A refused tap says why.** If the budget reads differently at the tap and the change is now a raise, the tap is refused: "The ad's budget reads differently now than when you were asked. Ask your AI to show the change again." If it now reads as a cut, it runs, since a cut needs no yes.
- **Staff view on a confirm link says who confirms.** The server already refuses the approval read in staff view. The page showed "This link cannot be opened". It now says "Staff view is read only" and "The owner confirms this from their own sign-in. Send them this link."
- **Words.** Activity says "Budget lowered from $60.00 to $40.00 on ...". The `ads.budget` catalog text and the `rules.ts` comment match what happens now. ads-review says OpenAI pauses a campaign or ad group, never one ad (skill 1.3.4).

Decisions D1240 to D1243. Release note in `changes/feat-chatgpt-ads-budget-from-chat.md`.

## How to test

- `apps/app/test/tools/ads-budget-openai.test.ts`: 6 cases on an Ads Manager OpenAI campaign with no Marzigo row and 3 ads. Case 1 is the 13 December call. It failed before the fix with the same preview as production (`from: null`, "Raise an ad budget").
- `tests/confirm/confirm.e2e.ts`: new staff view case at 375 px, light and dark.

## Screenshots

Staff view confirm link, 375 px, light and dark: (attach)

## Plan updates

None. No price changes.

## Follow-ups

- Amazon and The Trade Desk also keep budgets on the campaign. They still read by ad, so their Ads Manager campaigns with several ads still ask on every cut.
- `directionOf` in `apps/app/src/tools/ads.ts` (existing code) takes the amount as the row's own type when the read gives no type. A read with an amount and no type could compare a daily amount against a lifetime one.
- Unit: confirmed from Zernio's v2 spec (`Campaign.budget.amount` is in the ad account currency, whole units; cent fields are named `...Cents`), which matches the fake. A live read of one ChatGPT ads campaign against Ads Manager is still welcome after release.
- Live check after release, by the owner in Claude on Z360's ChatGPT ads: report, pause and resume one campaign, cut a budget by $1 and read it back, then restore it.

## Spec questions

- The read is Zernio's last synced copy, as the ad read already was. A budget lowered in Ads Manager since Zernio's last sync could make a raise read as a cut and run with no yes. `syncedAt` cannot tell a stale copy. Should we ask Zernio for a live OpenAI budget read?
- The plan guessed the 13 December button was greyed in staff view. Staff view never reaches the button: the approval read is refused first. The real reason the tap never came is unproven.

<!-- engineering-memory:change-description:end -->
