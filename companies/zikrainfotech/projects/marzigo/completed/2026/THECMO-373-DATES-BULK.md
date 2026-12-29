<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-373-DATES-BULK",
  "title": "Ad tools PR 3: change end dates and edit several ads with one yes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-373-dates-bulk",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-373-dates-bulk",
  "claimId": "e137bff2-cfff-4acb-9fa9-8d5207283091",
  "startedAt": "2026-12-29T14:50:09.2562895+05:00",
  "updatedAt": "2026-12-29T11:54:41Z",
  "completedAt": "2026-12-29T11:54:41Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Third of three stacked PRs for THECMO-373; end dates and bulk edits only, holds are in THECMO-373 and launch and edit checks in THECMO-373-LAUNCH-EDIT",
  "changeRequest": {
    "provider": "github",
    "id": "903",
    "url": "https://github.com/marzigo/marzigo/pull/903",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-373-dates-bulk",
    "title": "Change ad end dates, and edit several ads with one yes",
    "updatedAt": "2026-12-29T11:54:44Z",
    "mergedAt": "2026-12-29T11:54:41Z",
    "closedAt": "2026-12-29T11:54:41Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-373-DATES-BULK: Ad tools PR 3: change end dates and edit several ads with one yes

## Summary
<!-- engineering-memory:summary:start -->
Owners can move or remove the end date of a Meta or Reddit ad set from chat, with a tap for anything that can spend more, and can make one creative change on 2 to 10 ads with one yes.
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
- End dates are a job of ads.schedule on Meta and Reddit; Apple is left out because Marzigo does not connect Apple ads,An end date change needs the tap unless a live read shows the new date is earlier,Bulk edits take 2 to 10 ads and creative changes only
- D1430: a new end date counts as a budget raise and needs the tap, unless it is earlier, read live, and on a daily budget.,D1431: an edit of several ads pins the exact ads, gives each its own result, and always ends as finished so no ad is edited twice.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. A campaign keeps the latest end date of all its ad sets; only the owner removing a date clears it, and an old Reddit copy never moves it earlier.,2. An edit of several ads is refused when the approval prompt would cut it, direct or timed.,3. A timed end date before its own run is refused before the yes.,4. A bulk edit keeps the reconnect link in each refused ad result.,5. A failed save after the network took a date is tried twice, then said in the reply; the same date can be set again to repair the record.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI run on e5a62f29f (before the review fixes): every package passed except the app, 5438 passed and 7 failed, all test mistakes, now fixed. An independent reviewer closed all 9 findings by reading. The run on the final code is going.
- PR 903 fully green on d45abde82, with main (PRs 900 and 901) merged in: main check, Preview, MCP Inspector and e2e. No live ad account was touched. Himesh asked for the merge when green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:50:09.2562895+05:00 — Task claimed.
- 2026-12-29T14:50:10.4373071+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:52:51.9176078+05:00 — Draft PR 903 opened on top of PR 901; first CI run and an independent review are running.
- 2026-12-29T15:57:22.4712784+05:00 — Independent review of PR 903 found 2 must-fix and 4 smaller problems; all are being fixed: the stored end date follows the latest ad set, the approval prompt can never cut a bulk change, a timed end date before its run is refused.
- 2026-12-29T11:54:41Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

**End dates.** No tool could change when an ad set stops. `ads_schedule` now takes `end_date` for one Meta or Reddit ad set.

- **A tap for anything that can spend more.** A later date, a first date, or no date needs the owner's tap on the confirm link. The one exception is an earlier date on a daily budget that Meta confirms just then.
- **An earlier date on a lifetime budget needs the tap too**, because the same money is spent faster.
- **The owner sees** the end date now, the new one, the budget and what the change can cost. A value Marzigo cannot read says "Not known". Reddit has no live read, so its values say "may be out of date".
- **Taking the date away** works on Meta with a daily budget only. Reddit and lifetime budgets are refused before the yes. The preview warns that the ads then spend until someone pauses them.
- **If anything changes before the tap**, the date or the budget, nothing is sent and the owner is asked again.
- **Marzigo keeps the latest end date of all the campaign's ad sets**, so a launch never names too few days or too low a total. Only the owner taking a date away clears it. A copy that may be old never moves it earlier.
- If Marzigo's own record is behind, setting the same date again brings it in line.
- A timed end date that is not after its own run time is refused before the yes.
- The ad guard and its email now count campaigns with no end date.

**One change on several ads.** `ads_edit` now takes `ad_ids`, 2 to 10 ads, for one creative change such as a new link.

- **One preview names every ad**, and one yes covers exactly those ads.
- **One ad that cannot take the change stops the call before the yes.**
- **Each ad has its own result:** `sent`, `refused`, `unknown` or `not_sent`. One failed ad never hides the others, and no ad is edited twice.
- On Meta, one check looks at all the ads a few minutes later and emails the team if Meta holds one.
- **Nothing is hidden.** A change too long for the AI app's own approval prompt is refused before the yes, now or timed.
- If a sign-in ends half way, each refused ad carries the link to sign in again.

No migration. No price change.

## Merge order

Part 3 of 3 for THECMO-373. #900 and #901 are merged, and `main` is merged into this branch. This is the last part.

## How to test

CI runs the new tests. The main ones:

- `apps/app/test/tools/ads-end-date-bulk.test.ts`: the approval for each kind of date and budget, refusals before the yes, the stored date, and an edit of several ads with a refusal, a missing answer and a time limit.
- `packages/adapters/test/zernio-ads-end-date.test.ts`: what is read from and sent to each network.
- `packages/core/test/approvals/ad-schedule.test.ts`: which changes need the tap.

No live ad was touched.

## Plan updates

- `ads.schedule` input: new `end_date`, and `platform` also takes `reddit`. Output: `ad_set_id`, `end_at` and `note`.
- `ads.schedule` title: "Ad hours, busy periods and end dates".
- `ads.edit` input: new `ad_ids`. Output: new `results`.

## Screenshots

None: no screen changed. One line in the activity list now reads "Set when ads run".

## Follow-ups

- Meta's live end date fields were checked against the documented format only. Check the first real change.
- The ads launch skill does not mention end dates yet.
- After an edit of several ads, the email names one held ad for each ad account.
- Reddit gives no live values. When Marzigo has no stored date for a Reddit campaign, the first one can come from an old copy.

## Spec questions

None.


<!-- engineering-memory:change-description:end -->
