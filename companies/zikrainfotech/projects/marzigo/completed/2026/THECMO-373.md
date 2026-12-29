<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-373",
  "title": "Ad tools: fix launch, edit checks, Meta holds, end dates and bulk link edits",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-373-ad-tools",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-373",
  "claimId": "e664a2f2-5a17-4045-a547-07444d7f87da",
  "startedAt": "2026-12-29T14:37:28.6553232+05:00",
  "updatedAt": "2026-12-29T11:19:38Z",
  "completedAt": "2026-12-29T11:19:38Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537 and 883 and the active branches touch no ad tool files; THECMO-335 (merged) fixed pause and budget live reads, this task covers launch, edit, holds, end dates and bulk edits",
  "changeRequest": {
    "provider": "github",
    "id": "900",
    "url": "https://github.com/marzigo/marzigo/pull/900",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-373-ad-tools",
    "title": "An edited Meta ad is no longer called done while Meta holds it",
    "updatedAt": "2026-12-29T11:19:41Z",
    "mergedAt": "2026-12-29T11:19:38Z",
    "closedAt": "2026-12-29T11:19:38Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-373: Ad tools: fix launch, edit checks, Meta holds, end dates and bulk link edits

## Summary
<!-- engineering-memory:summary:start -->
Owners are told when Meta holds an ad they just edited, and what to press, instead of hearing done
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Real use of the ad tools gave 8 feedback points. Five need a fix: launch cannot find campaigns made in the network's own ads manager, a wrong edit field is refused only after the yes, an edit says done while Meta holds the ad, no tool changes an end date, and the same link change on several ads needs one yes per ad. Two are supplier limits that need clearer words. One is not a problem.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
launchCampaign() reads only Marzigo's own table, while pause, budget and edit use findOwnedCampaign(). EDIT_FIELDS is checked in editAd(), after approval, not in validateEdit(). editTool() answers done: true as soon as the supplier accepts the edit and never reads issuesInfo. No tool sends endDate. ads.edit takes one ad per call.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Three stacked PRs: Meta holds, then launch and edit checks, then end dates and bulk edits; merged in that order by Himesh,A Meta edit answers sent instead of done, and one delayed queue check two minutes later emails the team when Meta holds the ad,The hold email claims the ad account mark in one conditional write, so four checks at once send one email,Plan reviewed once by an independent Opus high reviewer: 10 must-fix gaps found and fixed in the plan (spend pins, pending create race, end date approval rule, email words)
- The recorded rule stays: a campaign Marzigo made needs an end date to launch (Card 47, D1148); the owner sets a new date first with ads.schedule
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A creative or targeting edit answers sent, never done,One delayed check per Meta edit reads the ad live and queues one alert for a new hold,The hold email names the button to press and drops the payment words,ads.report reads up to 10 problem ads live and drops the passed-along alert text
2. Review: a hold Meta reports as a status change keeps its error code, so the hold email goes first and only once,Review: an ad already held before the edit is said in the answer, with no promise of an email,Review: an edit with no clear answer is still checked; ads.report keeps the one account notice and reads delivering ads first
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub run 52500141712 on PR 900 before the review fixes: typecheck and lint passed; every package passed; app tests 5345 passed, 2 failed, both mistakes in new tests and now corrected
- PR 900 draft check green on 5d72397ad (typecheck, lint, all tests, build), merged with main after PR 899. Marked ready; Preview, MCP Inspector and e2e are running.
- PR 900 fully green on 5d72397ad: main check, Preview, MCP Inspector and e2e (93 passed, 19 skipped). Ready for Himesh to merge; not merged.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:37:28.6553232+05:00 — Task claimed.
- 2026-12-29T14:37:29.6776150+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T14:39:23.8658238+05:00 — Investigation only, no code changed. Points 1, 2, 3, 4 and 7 confirmed by reading origin/main a3f18aa48 and the supplier v2 OpenAPI 2.20261229.,Launch also refuses a campaign with no end date, so point 1 needs a rule for outside campaigns with an unknown total.,issuesInfo on a stored ad read can keep a resolved issue, so the hold check must use GET /v2/ads/{adId}/live-status.,Marzigo already handles the ad.delivery_issue webhook in an alert, a possible second path for point 3. Not tested for error 2446984.,ads.edit creative already refuses ChatGPT ads before the yes, so point 5 is a wording change in validateEdit. Apple ad groups also take end dates in the v2 docs.,Waiting for the owner to agree the split and the open choices before a plan is written.
- 2026-12-29T14:56:36.4054237+05:00 — Plan version 2 written after review 1; second review running; worktrees for the three PRs are ready
- 2026-12-29T15:03:33.7096675+05:00 — Plan reviewed a second time and fixed (version 3); PR 1 and PR 2 are being built at the same time in their own worktrees
- 2026-12-29T15:41:53.6081448+05:00 — Pushed the eight review fixes and the two test corrections to PR 900; third check run started
- 2026-12-29T15:52:55.1918696+05:00 — PR 899 merged into main first, so main was merged into PR 900 locally and the one import conflict in webhook-v2.ts was fixed; the push waits for the running check.
- 2026-12-29T11:19:38Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

After an ad edit, Marzigo said "done" even when Meta was holding the ad until a person pressed "Review and publish". The owner had no reason to look, so the ad could stay off.

Now:

- **The answer is honest.** A creative or targeting edit answers `status: "sent"`, with a note that the network may still review or hold the ad.
- **Marzigo looks again.** Two minutes after a Meta edit, it reads the ad live. A new problem sends one email to the people who get ad alerts today.
- **The email says what to do.** For Meta's hold (code 2446984) it says to open Meta Ads Manager and press "Review and publish". It no longer blames a payment problem or says nothing was changed.
- **One email per hold.** Four ads edited together on one ad account send one email. An older alert never hides a new hold.
- **`ads_report` shows the reason.** It reads up to 10 Meta ads with a problem live, and drops the passed-along alert text on those ads. That text is the likely source of "you don't need to do anything".

No migration. No price change.

## Merge order

Part 1 of 3 for THECMO-373. Merge this one first:

1. This PR: Meta holds.
2. #901: launch and edit checks.
3. #903: end dates and bulk edits.

## How to test

CI runs the new tests. The main ones:

- `apps/jobs/test/ad-edit-check.test.ts`: one email for a hold, one for four checks at once, none for a problem that was there before the edit, none when no live read worked, one after a retry.
- `apps/app/test/tools/ads.test.ts`: a Meta edit never answers `done: true`, and queues the check.
- `apps/app/test/tools/ads-insight.test.ts`: no reassuring text beside an open problem, and a cleared problem leaves the report.
- `packages/core/test/ad-event-alerts.test.ts`: the words of the hold email.

No live ad was touched.

## Plan updates

- `ads.edit` output gains `status` (`sent`). `done` is left out for creative and targeting changes.
- `ads.report` output describes `issue` and `untrusted_issue_reason` on an ad.

## Screenshots

None: no screen changed.

## Follow-ups

- Nobody has seen Meta's reply for error 2446984 through our supplier yet. The tests use the documented format, so check the first real hold.
- If the supplier's webhook arrives before the check and has no code, the team still gets today's payment wording first.
- Staging deploys both Workers together, so a check queued in that minute can be dropped. Production deploys the jobs Worker first.

## Spec questions

None.


<!-- engineering-memory:change-description:end -->
