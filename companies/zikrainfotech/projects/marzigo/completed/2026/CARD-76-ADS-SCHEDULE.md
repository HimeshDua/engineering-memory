<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CARD-76-ADS-SCHEDULE",
  "title": "Card 76: ad hours and busy periods (ads.schedule)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "card-76/ads-schedule",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/awesome-darwin-d6d124",
  "claimId": "372388e9-75fd-4007-8cb8-64ed298f951b",
  "startedAt": "2026-12-04T14:58:50.6085943+05:00",
  "updatedAt": "2026-12-04T11:53:23Z",
  "completedAt": "2026-12-04T11:53:23Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "PR 614 closes conversion-goal writes in zernio.run policy (D939); this task builds ads.schedule and only moves the D923 schedule refusal, a different rule",
  "changeRequest": {
    "provider": "github",
    "id": "617",
    "url": "https://github.com/marzigo/marzigo/pull/617",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "card-76/ads-schedule",
    "title": "Card 76: ad hours and busy periods (ads.schedule)",
    "updatedAt": "2026-12-04T11:53:26Z",
    "mergedAt": "2026-12-04T11:53:23Z",
    "closedAt": "2026-12-04T11:53:23Z"
  }
}
engineering-memory:metadata:end -->

# CARD-76-ADS-SCHEDULE: Card 76: ad hours and busy periods (ads.schedule)

## Summary
<!-- engineering-memory:summary:start -->
The AI can now set the hours a Google Ads campaign runs and plan a one-time Meta budget increase for a busy period, with the owner seeing old and new hours and tapping the confirm link for any raise.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
ads.schedule was a not-ready row, and zernio.run refused ad schedules and busy-period budgets with no tool named (D923).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D941: one job per call; Google hours need the chat yes with before and after hours, and the signed tap when they drop a bid adjustment.
- Busy periods are one-time MULTIPLIER increases on Meta and always need the signed tap; no bidModifier field is offered.
- Pins are rebuild server fields: hours now, bid drop, live Meta budget, type and currency.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. ads.schedule tool, adapter, catalog row, contracts and Zernio fake (D941).
2. 2. zernio.run routes the two writes to ads_schedule; other schedule writes stay refused.
3. 3. Review fixes: live Meta budget and currency, hours re-read before the write, strict time and bid parsing, a preview that never throws.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/ads/schedule.ts, apps/app/src/tools/ads.ts, packages/adapters/zernio/ads-schedule.ts
- packages/core/src/approvals/rules.ts, packages/core/src/zernio-run/policy.ts, packages/catalog/src/server-fields.ts
- packages/testing/src/handlers/zernio.ts, skills/marzigo-ads-launch/SKILL.md, docs/decisions.md D941
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- App Vitest ads, zernio-run and connector 482 passed; core policy and approvals 419; catalog 1877; tsc and Biome clean; pnpm contracts no drift.
- CI check job passed before the merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T14:58:50.6085943+05:00 — Task claimed.
- 2026-12-04T15:38:54.6433618+05:00 — Owner chose: ads.schedule only from card 76; hours-only change needs chat yes with before and after hours (2026-12-04).,D940 (D939 taken by PR 614). Tests commit 4b538fb8, build commit 9c70e355.,Hidden risk found: Zernio replace drops bid adjustments, which can raise bids, so that case needs the confirm tap.,Checks: core approvals and policy 411 pass; app ads schedule 11 pass; zernio-run app 118 pass; catalog 1877 pass (validator timeout once under load, passes alone); contracts no drift; tsc clean in app, core, catalog, adapters, testing; Biome clean.,Worktree note: branch moved from card-76-ads-schedule to awesome-darwin-d6d124 because session tools may write only in their own worktree; old worktree is clean and detached, removal needs owner OK.
- 2026-12-04T15:55:24.9993464+05:00 — Reviews: reviewer agent found 4 real gaps (stale or unreadable hours read, lost read error, no Idempotency-Key on busy period, no usage row test); Codex astra high found stale reads, saved-budget fallback and rounded bid pins (real, fixed) and replay conflict after success (rejected: shared by every rebuild pin, fails safe, follow-up).,Renumbered D940 to D941 (D940 taken on origin/zernio/rule-pause-alert). Merged origin/main twice (PR 614, PR 615); kept both policy.ts rules.,After merge: core 433 pass, catalog contracts 1678 pass, app ads/zernio-run/connector 390 pass, tsc clean app and core, Biome clean, contracts no drift.,Draft PR 617 opened.
- 2026-12-04T15:57:52.7841827+05:00 — Task rebound: Session tools may write only in their own worktree; the empty card-76-ads-schedule worktree was removed with the owner's OK
- 2026-12-04T16:09:26.4324127+05:00 — Teammate review of PR 617: fixed live Meta budget (accounts/live), hours re-read before the PUT, unreadable non-numeric bidModifier or minutes, busy times need a zone; pushed 1542426a.,Checks: app ads, zernio-run and connector Vitest 478 passed; adapters and testing tsc clean; Biome clean; pnpm contracts no drift.,Follow-up in PR: busy-period Idempotency-Key changes after a lost reply when pins change (finding 3).
- 2026-12-04T16:30:23.7085654+05:00 — Merged origin/main (PR 616, D940) into the branch as ac48ee46 and pushed with the owners yes.,Second teammate review (two Codex passes): no tap bypass, tenancy or zernio.run gap. Fixed live currency pin, a preview that never throws, budget wording, an expiring test date; pushed bf21c48d.,Checks: app ads, zernio-run and connector Vitest 482 passed; core policy and approvals 419; catalog 1877; app tsc clean; pnpm contracts no drift.
- 2026-12-04T16:54:12.2010572+05:00 — PR 617 squash-merged at bf21c48d as 9c7289ea by the reviewing session at the owner's request. No visible screen change, so no screenshots.
- 2026-12-04T11:53:23Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

This PR builds only the `ads.schedule` part of card 76 (agreed with the owner on 2026-12-04). Decision: D941.

`ads.schedule` moves from "coming soon" to launch, with two jobs, one per call:

- **Google ad hours.** Zernio's write replaces every window, so Marzigo first reads the hours the campaign runs now. The preview shows the hours now beside the new ones. An empty list runs the ads around the clock.
- **Meta busy period.** A one-time budget increase by a percentage on a campaign or ad set, sent as Meta's MULTIPLIER with an Idempotency-Key.

Approval rules:

| Call | What the owner gives |
|---|---|
| New hours that drop no bid adjustment | The chat yes (owner's choice) |
| New hours that drop a bid adjustment | The signed confirm tap: a window at 50% of the bid goes back to the full bid |
| Any busy period | The signed confirm tap (D87, hard rule 6) |
| Any call from a key-based client | The signed confirm tap |

Where the tap is needed, the tap is the owner's yes, as in `ads.budget`. There is no separate chat yes before it.

Safety details:

- No `bidModifier` field in the input. Marzigo never sends one.
- A failed, stale or partly unreadable read of the hours refuses the call with the read's own reason. Nothing is written blind. A bid adjustment or minute that is present but not a number counts as unreadable.
- Right before the write, Marzigo reads the hours again. If they differ from what the owner saw, the call is refused and nothing changes.
- The pins (`bound_hours_now`, `bound_drops_bids`, `bound_budget_micro`, `bound_budget_type`, `bound_budget_currency`) are `rebuild` server fields. If the hours or the budget change before the yes or the tap, the approval stops matching.
- A busy period pins only the budget Meta holds now, read live through `GET /v1/ads/accounts/live`. The ad read's budget can be the synced copy, so it is not used. The currency comes from the same read and is pinned too (`bound_budget_currency`). When Meta does not say the budget or its currency, the preview says "not known".
- Meta applies the percent to the budget during the period. So the preview says, for example, "$30.00 a day if the budget is still $20.00 a day then".
- The preview never throws. callTool still asks for the yes when a preview fails, so a failed campaign lookup shows the name as "not known" and keeps the hours now, the dropped bid adjustments and the budget.
- Hours are checked before the yes: quarter hours, end after start, at most 6 a day, no overlap. A busy period must be on quarter hours, in the future, and end after it starts. Each time must be a real date and time with a zone (Z or an offset).
- `zernio.run` still refuses both writes, and its refusal now names `ads_schedule` (D923 follow-up). Other writes on those paths stay "not offered yet".
- The `marzigo-ads-launch` skill (1.5.0) lists the tool and what is still not ready.

Files: `apps/app/src/ads/schedule.ts` (new), `packages/adapters/zernio/ads-schedule.ts` (new), `apps/app/src/tools/ads.ts`, `packages/core/src/approvals/rules.ts`, `packages/catalog/src/server-fields.ts`, `packages/core/src/zernio-run/policy.ts`, the catalog row and schema, generated contracts, the Zernio fake, tests and docs.

## How to test

- `cd apps/app && npx vitest run test/tools/ads.test.ts -t "ad hours and busy periods"` (19 tests)
- `cd packages/core && npx vitest run test/approvals/ad-schedule.test.ts test/zernio-run-policy.test.ts`
- `pnpm contracts`
- On the Preview, with a Google test campaign: ask the AI to run ads Monday to Friday 08:00 to 18:00. Check that the preview shows the hours now and after.

Checks run locally: tsc for app (src and test), core, catalog, adapters and testing; Biome on the changed files; `pnpm contracts` (no drift); `pnpm skills:check`; Vitest for app ads, zernio-run and connector (482 passed), core approvals, policy and catalog (433 passed) and catalog contracts (1678 passed). The full `pnpm check` runs in CI.

Reviews: the repo `reviewer` agent and one Codex (gpt-6-astra, high) pass. Fixed: stale and unreadable reads, the lost read error, the Idempotency-Key, the saved-budget fallback, exact bid percentages and the $0 usage row test. A teammate review then found four more, all fixed: the busy-period budget now comes from Meta's live read, the hours are read again before the write, an unreadable bid adjustment is refused, and times need a zone. A second teammate review (two Codex passes) found no way to skip the tap, reach another business or bypass zernio.run. Fixed from it: the busy period currency, a preview that could fail and still ask, the budget wording, and a test date that would expire. Not done: reading Meta's budget again right before the POST. The tap's binder already reads it live a moment before, and Meta applies the percent at the period's time anyway, so the wording is the real fix. Not changed: retrying a call that already ran, with the same `idempotency_key`, answers a conflict, not the first result, because its pins changed. Nothing runs twice. Every rebuild-pin tool works this way (`ads.budget` too). See the follow-ups.

No screens changed, so there are no screenshots and no e2e.

## Plan updates

- `plan/architecture/tool-contracts/ads.json`, `ads.schedule`: the input now has a day enum, quarter-hour `HH:MM` times, at most 42 windows, required `busy_period` fields and an optional `ad_set_id`. The output adds `hours` and `around_the_clock`. The release is now "At launch". `ADS_RELEASED` in `packages/catalog/test/contracts.test.ts` declares this.
- `plan/product/rate-card.csv`: no price change ($0).

## Spec questions

1. The plan contract's `confirm_link` line for `ads.schedule` says only key-based clients need the link. D87 and hard rule 6 need it for a budget raise, so a busy period and a bid-dropping hours change need it in chat too. Should the plan line be updated?
2. Should ad hours exist for Meta too? Zernio has no Meta dayparting route today.

## Follow-ups

- Fixed-amount (ABSOLUTE) and repeating (WEEKLY, MONTHLY) busy periods.
- Reading busy periods (the GET is open in `zernio.run` today).
- Replaying a finished call that has rebuild pins returns a conflict, not the first result. This is a core idempotency design question, not specific to this tool.
- Busy period key after a lost reply: `createKey` hashes the pins too. If the reply is lost and the owner approves again after the budget changed, the new call sends a new Idempotency-Key. Meta refuses an overlapping period, so no second increase runs, but the owner sees an error. A key from the call's own arguments only would be cleaner.
- callTool asks for the yes even when a preview fails (`packages/core/src/tools/call.ts`). For a high-risk call, refusing would be safer. This PR only makes the `ads.schedule` preview never throw.
- The rest of card 76: own keys, ChatGPT and Reddit ads, Local Services, `apps.*`.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/617?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
