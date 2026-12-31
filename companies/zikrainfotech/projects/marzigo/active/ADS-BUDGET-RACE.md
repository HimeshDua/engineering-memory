<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ADS-BUDGET-RACE",
  "title": "Two ad budget changes at the same moment never end in an unapproved raise",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ads-budget-race",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/ads-budget-race",
  "claimId": "58e7cc74-2c56-40f2-bb6a-170d37602586",
  "startedAt": "2026-12-31T21:23:03.9460048+05:00",
  "updatedAt": "2026-12-31T21:42:14.0180998+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T21:23:03.9460048+05:00 — Task claimed.
- 2026-12-31T21:23:06.7223093+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T21:42:14.0180998+05:00 — Committed locally as f43eb843e on fix/ads-budget-race. Not pushed: waits for Himesh's yes, then a draft PR. Follow-ups: an applied Google recommendation takes no turn; pin the budget type that is sent.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned draft PR against main: two budget changes on one campaign at the same moment no longer end in a raise the owner did not approve. ads.budget takes a turn per campaign, reads the budget again right before the write, and sends nothing when the amount, type or direction moved. The PR names what stays open and which other ad paths are covered.
<!-- engineering-memory:change-description:end -->
