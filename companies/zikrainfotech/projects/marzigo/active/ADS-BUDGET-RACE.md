<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ADS-BUDGET-RACE",
  "title": "Two ad budget changes at the same moment never end in an unapproved raise",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ads-budget-race",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/ads-budget-race",
  "claimId": "58e7cc74-2c56-40f2-bb6a-170d37602586",
  "startedAt": "2026-12-31T21:23:03.9460048+05:00",
  "updatedAt": "2026-12-31T22:48:01.9715737+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "949",
    "url": "https://github.com/marzigo/marzigo/pull/949",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/ads-budget-race",
    "title": "Stop two ad budget changes at once from ending in an unapproved raise",
    "updatedAt": "2026-12-31T17:33:33Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ADS-BUDGET-RACE: Two ad budget changes at the same moment never end in an unapproved raise

## Summary
<!-- engineering-memory:summary:start -->
An ad budget no longer goes up without the owner's yes when two budget changes on one campaign arrive at the same moment: Marzigo makes one, stops the other and asks to look again.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Two budget cuts asked at the same moment could end in a raise nobody approved: 100 dollars now, one call asks 20, the other 80, and the 80 lands last. Found by the third independent review of PR 941 on 2026-12-31.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
ads.budget compared the new amount with the live budget once, when the call's arguments were bound. A cut runs with no approval, and nothing checked the budget again before the write.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1506: one budget change at a time per network and campaign, on the vendor limiter's one-slot lease (vendor_slot, no migration), and a second live read right before the write.
- The turn's key is the campaign with no business in it: an ad or ad set can reach the campaign's budget, and two businesses can hold one ad account.
- A turn ends by itself after 150 seconds. A write with no clear answer keeps its turn until then.
- A call that names no budget type also pins a budget for the whole run, so its yes is never sent as an amount a day. A daily one pins nothing new, so pending timed daily changes still run.
- When the budget type cannot be read as the call is asked, the call must name it. A later read no longer fills it in.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. ads.budget takes a turn per campaign, reads the budget again and sends nothing when it moved since the check or the owner's yes (approval_mismatch, budget_changed).
2. 2. A yes for a budget for the whole run is no longer sent as a daily amount when the type changed in between.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/ads/budget-turn.ts (new), budgetMoved and budgetTool in apps/app/src/tools/ads.ts
- Tests: apps/app/test/tools/ads.test.ts (D1506), apps/app/test/ads/budget-turn.test.ts (new)
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Three read-only Codex reviews. The first two found real issues (budget type not pinned, test hangs, wording), fixed. The last found no code bug, only test cleanup and one sentence, fixed after it.
- No tests, typecheck or lint were run on the laptop. The race tests run for the first time in CI.
- decision-ids check passed for D1506.
- CI on 9293669ab: typecheck and lint passed, and all race tests passed on their first run (ads.test.ts, budget-turn.test.ts). One new ChatGPT ads test failed because its faked failure hit the campaign lookup; fixed in f46e23646, CI running.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T21:23:03.9460048+05:00 — Task claimed.
- 2026-12-31T21:23:06.7223093+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T21:42:14.0180998+05:00 — Committed locally as f43eb843e on fix/ads-budget-race. Not pushed: waits for Himesh's yes, then a draft PR. Follow-ups: an applied Google recommendation takes no turn; pin the budget type that is sent.
- 2026-12-31T22:00:38.9290028+05:00 — Pushed and opened as draft PR 949 with Himesh's yes. CI has the first run of the race tests.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Two budget changes on one campaign at the same moment no longer end in a raise the owner did not approve.

Before: the budget was read once, when the call was asked. $100 now, one call asks $20, another asks $80. Both count as cuts, so neither asks. The $20 lands, then the $80 lands, and the budget went from $20 to $80 with no yes.

Now `ads.budget`:

1. takes a turn on the campaign, so one budget change runs at a time;
2. reads the budget again right before it writes;
3. sends nothing when the budget moved, and says: "This budget changed a moment ago, from $100.00 to $20.00. Nothing was changed. Check the budget, then ask for the change again."

An approved raise is held to what the owner saw, in the same way: the amount and the type. Before, a yes for $80 for the whole run could be sent as $80 a day when another change switched the type in between.

The turn is a one-slot lease of the limiter Marzigo already uses for DataForSEO (`vendor_slot`), so there is no migration. It ends by itself after 150 seconds, so a call that died cannot block a campaign for longer. A second call waits 15 seconds, then says another change is still running. Decision: D1506.

## Which paths are covered

| Path | Covered? |
|---|---|
| `ads.budget`, every network, campaign, ad set and ad | Yes: turn and second read |
| `ads.edit` creative, targeting, bulk | Cannot change a budget: these refuse budget fields |
| `ads.edit` apply a Google recommendation | Can change a budget. It always needs the yes and the confirm link. It takes no turn |
| `ads.launch` | Sets no budget. It turns ads on at the budget they have |
| `ads.schedule` busy period (Meta) | Sets no budget amount. It has its own yes and confirm link |
| `ads.create`, `ads.boost` | Only new, paused ads |
| `zernio.run` | A budget or bid change is sent to `ads.budget` |

## What this does not close

- A change made in the network's own ads manager, or by an applied Google recommendation, between our second read and our write. The networks take no "only if it is still X" with a budget write.
- It trusts the network's live read to be up to date.
- A write with no clear answer keeps the campaign's turn until the 150 seconds end. A write that lands even later cannot be ruled out.

The ads money check from marzigo/marzigo#941 stays as it was.

## After the release

A yes, or a timed budget change (a cut too), that was asked before the release is refused when all three hold: Marzigo made the campaign, its budget is for the whole run, and the call named no budget type. Nothing is sent, and it must be asked again. Daily budgets are not affected.

When Marzigo cannot read the budget type as the call is asked, the call must now name it. Before, a later read could fill it in.

## How to test

CI runs it: `apps/app/test/tools/ads.test.ts` (tests marked D1506) and `apps/app/test/ads/budget-turn.test.ts`.

- Two cuts at once, in both orders, on Meta and Google: the first lands, the second is stopped.
- A second change sends nothing while the first one is still on its way.
- An approved raise is stopped when a cut landed after its check, and when the budget type changed.
- A turn whose call died opens again. A write with no answer keeps its turn.
- A budget type that could not be read when the call was asked is asked for (`ads-budget-openai.test.ts`).

No tests, typecheck or lint were run on the laptop. No screen changed, so there are no screenshots.

## Follow-ups

- Let an applied Google recommendation take the same turn.
- Pin the budget type that is sent. Today the preview and the write each read it from Marzigo's record. A wrong type needs three approved changes, one of them within milliseconds of the ask, so it is left out here. The fix would refuse every pending timed budget change once.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801328415&installation_model_id=444514&pr_number=949&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F949&variant=show_it_working&signature=5ac8139792504758f618c11fce002b19c0878c9c27e7929576f20fa5cd41d15b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/949?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
