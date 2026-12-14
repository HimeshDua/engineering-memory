<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-ADS-SAFETY",
  "title": "Ads end-date pause, OpenAI eligibility and plain launch skill",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/ads-safety",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-ads",
  "claimId": "bef707c5-5641-4466-9659-fa76efb407cf",
  "startedAt": "2026-12-14T18:08:16.9139820+05:00",
  "updatedAt": "2026-12-14T19:20:54Z",
  "completedAt": "2026-12-14T19:20:54Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix for one area; files kept apart from open PRs 720 to 725 and the other launch branches",
  "changeRequest": {
    "provider": "github",
    "id": "738",
    "url": "https://github.com/marzigo/marzigo/pull/738",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "launch/ads-safety",
    "title": "Launch ads: pause at the end date, OpenAI requirements, plain launch skill",
    "updatedAt": "2026-12-14T19:20:57Z",
    "mergedAt": "2026-12-14T19:20:54Z",
    "closedAt": "2026-12-14T19:20:54Z"
  }
}
engineering-memory:metadata:end -->

# LAUNCH-ADS-SAFETY: Ads end-date pause, OpenAI eligibility and plain launch skill

## Summary
<!-- engineering-memory:summary:start -->
A first ad campaign launched through Marzigo is paused once its end date passes when the ads guard is on, and founders see what OpenAI, Meta and Google need before they start and that ad spend sits outside the monthly limit.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1148: ads guard pauses Marzigo-launched active campaigns past end_at through ads.pause via callTool; one email per campaign and outcome,D1149: ChatGPT ads connect form and skill state OpenAI review and billing, link the setup guide, name no country list,D1150: ads launch skill gets a before-you-start list, plain terms, and offers the daily ads guard,D1151: budget_micro is millionths of the ad account currency; billing limit dialog says ad spend is outside the limit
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
- Worker: app watch 30, core ad-guard 7 alerts 20 watch-email-settings 5, adapters zernio-ads 55, catalog contracts 1688 and no drift, skills 74, ads evals 58 and routing 25 of 25, tsc and biome clean; e2e pins not run
- Opus high rereview: P2 preview said watch changes nothing, P2 normal end got still-on email, six P3s; all fixed; watch 32, ad-guard 9, alerts 20, zernio-ads 56, skills 80, ads evals 58 and routing 25, no contract drift
- Preview e2e failed on the OpenAI ads app page test, failing on every Preview since PR 676: Previews have no Zernio key, so the app page shows not set up. Fixed the test to mark the Zernio and ads accounts set up on the connections read (c2ef25504); main merged (0e5f094a4); tests tsc and biome clean
- Merged main (docs only) at ddc7e7c5d; skills index unchanged, contracts no drift; added the release note changes/launch-ads-safety.md (D1163)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T18:08:16.9139820+05:00 — Task claimed.
- 2026-12-14T18:08:17.9733418+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T18:39:11.4492759+05:00 — Six commits pushed on launch/ads-safety; draft PR 738 open; Opus high rereview running
- 2026-12-14T23:44:47.0314158+05:00 — Himesh asked to merge all six launch PRs one by one; 738 merged fifth with a merge commit after its check job passed on ddc7e7c5d
- 2026-12-15T00:04:38.3756313+05:00 — PR 747 landed on main before the merge, so main was merged in again (clean) at 7d9d8e6e4; 738 merged after its check job passed there
- 2026-12-14T19:20:54Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **A campaign stops at its end date.** When a business has the ads guard on, a campaign Marzigo launched that the network still reports as on after its end date is paused through `ads.pause`, and the owner gets one email: it reached its end date and Marzigo set it to paused. A campaign the network already ended or paused is only marked paused, with no call and no email. Marzigo skips it when the network's end date is later, reads a date-only end as the whole day, and never touches a campaign it did not create. The guard's approval preview now says it makes this one change. (D1148)
- **ChatGPT ads say what OpenAI requires.** The connect form and the launch skill say OpenAI reviews the business and each ad and needs billing set up in ChatGPT Ads Manager, with OpenAI's setup guide. (D1149)
- **The launch skill prepares the founder.** A "Before you start" list for Meta, Google and ChatGPT, plain words for ad set, pixel and Performance Max, and after launch it offers the daily ads guard with a spend limit. (D1150)
- **Budgets name the right unit.** Every ad budget field says millionths of the ad account's currency (before, two said micro-USD). The monthly limit dialog says ad spend is billed by the ad network and is outside the limit. (D1151)

No price change. No migration. Release note: `changes/launch-ads-safety.md`.

## Plan updates

- `plan/architecture/tool-contracts` still describes ad budgets in micro-USD. The code now says the ad account's currency; `packages/catalog/test/contracts.test.ts` lists these as known differences until the plan is updated.

## How to test

1. Ads guard test: `apps/app/test/tools/watch.test.ts` runs the guard twice over campaigns past their end dates. The network gets one pause, the owner one email, and a campaign Marzigo did not create stays active.
2. Connections, ChatGPT ads: the form shows OpenAI's requirements and the guide link.
3. Billing, Change limit: the dialog says ad spend is outside the limit.

## Screens changed

- ChatGPT ads connect form; Billing limit dialog.

Screenshots: to add from the Preview.

## Checks run

- apps/app `watch.test.ts` 32; core `ad-guard.test.ts` 9, `alerts.test.ts` 20, `watch-email-settings.test.ts` 5; adapters `zernio-ads.test.ts` 56; catalog `contracts.test.ts` 1688, contracts with no drift; skills 80 after merging main; ads evals 58 of 58, routing 25 of 25; `tsc` and Biome clean.
- Not run: e2e (`newer-ad-networks`, `wallet` updated), `pnpm check`.

## Review

Opus 5.5 high reviewed the branch: no P1. Fixed: the guard's approval preview said a watch never changes anything (P2); every normal campaign end got a "still on" email (P2); skipped rows could fill the 10 a run; the email's end date; a retry line after a permanent refusal; a capped email lost for good; Amazon date-only ends; "daily" in the review skill. Then merged main.

## Follow-ups and questions

- The pause runs only for a business with the daily ads guard. A cron sweep without a watch would cover every launched campaign.
- The guard runs on its schedule, so a campaign can run up to about a day past its end on a daily guard.
- Zernio gives no time zone for a date-only end, so west of UTC the guard can pause in the last local hours of the end day.
- Two guard watches on one business can each send a pause; the email is still sent once.
- OpenAI's help page names no country list, so the copy names none.
- Whether Zernio refreshes `schedule.endDate` after an owner edits the end date in the network's own ads manager is unverified.


<!-- engineering-memory:change-description:end -->
