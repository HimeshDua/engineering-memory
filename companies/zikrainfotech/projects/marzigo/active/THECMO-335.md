<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-335",
  "title": "Ad launch and budget: never report a wrong result from the ads service's old copy",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-335-ads-launch-live-status",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/dazzling-vaughan-aba863",
  "claimId": "5c6d9811-1948-4ea6-b999-24ea3c38ae6b",
  "startedAt": "2026-12-23T16:55:53.1187706+05:00",
  "updatedAt": "2026-12-23T12:10:04Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-334 (PR 848, merged) fixed ad pauses only. This covers what ads.launch and ads.budget report when the write reply or stored budget is old.",
  "changeRequest": {
    "provider": "github",
    "id": "850",
    "url": "https://github.com/marzigo/marzigo/pull/850",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-335-ads-launch-live-status",
    "title": "THECMO-335: Check the network's live status before saying what an ad launch did",
    "updatedAt": "2026-12-23T12:10:04Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-335: Ad launch and budget: never report a wrong result from the ads service's old copy

## Summary
<!-- engineering-memory:summary:start -->
An ad launch now says what really happened: Marzigo checks with the ad network when the answer is unclear, and says when a launch is not confirmed instead of calling it paused or launched.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The ads service answers a launch with its stored copy of the campaign. An old copy still says paused, so the tool stored the campaign as active, logged it as launched and answered paused.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1375: one live read when a launch reply says off; not confirmed is an ok result with a warning, still paused at the network is an error and the row is kept as unknown.
- D1375 after review: a launch the network still shows paused is also an ok, not confirmed result, because an error makes the confirm page say nothing ran.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- ads.launch for campaigns and The Trade Desk ad groups: apps/app/src/tools/ads.ts, packages/adapters/zernio/ads-manage.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of app and adapters (source and tests), Biome on the four edited files and the docs check pass. No tests run locally; CI on draft PR 850 runs them. One independent read-only review, findings fixed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T16:55:53.1187706+05:00 — Task claimed.
- 2026-12-23T16:55:54.1599367+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T16:56:03.2088710+05:00 — Task rebound: Work happens in the desktop session's own worktree; the planned path was never created.
- 2026-12-23T17:10:21.5053442+05:00 — Draft PR 850 opened, not merged. Open: owner answer on the budget case where the stored amount equals the request, and approval of the repeated tool failure alert proposal.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-335 (Ad pauses show a false "still running" error after the campaign is already paused), part of THECMO-334 (Work on Team's Feedback and Fails Activites of Marzigo 23/Dec/2026).

## What changed

The ads service answers a launch with its stored copy of the campaign. That copy can be old, so it can still say "paused" after the network turned the campaign on. PR 848 fixed this for pauses. This does the same for launches.

| The reply | The network, read once | What `ads.launch` says now |
|---|---|---|
| Does not say off | Not read | `active`, as before |
| Says off | On | `active` |
| Says off | Still paused, unclear, or cannot be read | `not_confirmed`, with a note that it may be running and spending |

- Before, an old reply answered `status: paused` while Activity said "Launched". This was read in the code. It was not seen failing in production.
- It uses the live read from PR 848. The Trade Desk ad group launch uses it too. That network has no live read, so an old reply there ends as not confirmed.
- A launch that is not confirmed is stored as live, so a pause all covers it.
- A second launch now says "This campaign was already launched" and how to try again. It said "already live", which nobody had confirmed.

`ads.budget` is unchanged. It does not use the write's reply, so an old reply cannot change its answer.

## How to test

New tests cover an old reply with the network on, still paused, and not readable; a normal reply with no extra read; a pause that lands during the check; and The Trade Desk ad group. Typecheck and lint pass locally. No tests were run locally: this draft's check job runs them.

## Follow-ups

- `ads.budget`: when the stored budget already equals the amount asked for, the tool sends nothing and answers "same". The stored amount can be old, so the real budget can stay higher. This needs an owner decision.
- Activity titles every launch "Turned an ad on", also one that is not confirmed. The line under it says "not confirmed yet".
- `ads.report` can show an unconfirmed launch as paused when the ads service's copy is old.
- The Trade Desk ad group launch: a lost reply, or a pause at the same moment, can leave the stored campaign paused while the ad group is on. This is also on `main`. A pause all still covers it.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800619804&installation_model_id=444514&pr_number=850&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F850&variant=prove_it_works&signature=15783dee4a0a4be333005251e0a12f4f4de8d10f420620185f440664229901eb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/850?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
