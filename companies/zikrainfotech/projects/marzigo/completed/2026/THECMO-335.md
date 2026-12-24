<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-335",
  "title": "Ad launch and budget: never report a wrong result from the ads service's old copy",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-335-ads-launch-live-status",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/dazzling-vaughan-aba863",
  "claimId": "5c6d9811-1948-4ea6-b999-24ea3c38ae6b",
  "startedAt": "2026-12-23T16:55:53.1187706+05:00",
  "updatedAt": "2026-12-24T09:31:42Z",
  "completedAt": "2026-12-24T09:31:42Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-334 (PR 848, merged) fixed ad pauses only. This covers what ads.launch and ads.budget report when the write reply or stored budget is old.",
  "changeRequest": {
    "provider": "github",
    "id": "850",
    "url": "https://github.com/marzigo/marzigo/pull/850",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-335-ads-launch-live-status",
    "title": "THECMO-335: Check the ad network before saying what a launch or budget change did",
    "updatedAt": "2026-12-24T09:31:45Z",
    "mergedAt": "2026-12-24T09:31:42Z",
    "closedAt": "2026-12-24T09:31:42Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-335: Ad launch and budget: never report a wrong result from the ads service's old copy

## Summary
<!-- engineering-memory:summary:start -->
Marzigo no longer trusts an old saved copy of an ad campaign: a launch says when it is not confirmed, and a budget change runs without a yes only when the ad network itself proves it is not a raise.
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
- D1377 (revises D1240): an ads.budget change runs without a yes only when the network itself gave today's budget and the new amount is not higher. Proven reads: Meta, TikTok, Pinterest, Google. LinkedIn, Reddit, Snapchat, X, Amazon, OpenAI and The Trade Desk ask on every change.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Budget direction no longer comes from Zernio's stored copy; the preview marks the last known amount as one that may be out of date.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- ads.launch for campaigns and The Trade Desk ad groups: apps/app/src/tools/ads.ts, packages/adapters/zernio/ads-manage.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of app and adapters (source and tests), Biome on the four edited files and the docs check pass. No tests run locally; CI on draft PR 850 runs them. One independent read-only review, findings fixed.
- Budget part: Biome, tsc for app, adapters, testing and core, contracts, skills and docs checks passed locally; one independent Opus review, four findings fixed; no tests run locally, CI runs them on PR 850.
- PR 850 at f09eb0679: check job, Preview, MCP Inspector and e2e (76 passed, 1 local-only test skipped) all green; GitHub says mergeable.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T16:55:53.1187706+05:00 — Task claimed.
- 2026-12-23T16:55:54.1599367+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T16:56:03.2088710+05:00 — Task rebound: Work happens in the desktop session's own worktree; the planned path was never created.
- 2026-12-23T17:10:21.5053442+05:00 — Draft PR 850 opened, not merged. Open: owner answer on the budget case where the stored amount equals the request, and approval of the repeated tool failure alert proposal.
- 2026-12-23T18:21:33.1250294+05:00 — Budget fix pushed to draft PR 850 at f09eb0679 with main merged in; waiting for the check job, then mark ready. Owner merges.
- 2026-12-23T18:41:58.6223556+05:00 — PR 850 is ready and green. The owner merges it. After the release, timed budget changes on the seven networks with no proven read must be scheduled again.
- 2026-12-24T09:31:42Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-335 (Ad pauses show a false "still running" error after the campaign is already paused), part of THECMO-334 (Work on Team's Feedback and Fails Activites of Marzigo 23/Dec/2026).

## What changed

The ads service often answers with its stored copy of a campaign. That copy can be old. PR 848 fixed this for pauses. This fixes it for launches and budget changes. Both gaps were read in the code. Neither was seen failing in production.

### Launch (D1375)

| The reply | The network, read once | What `ads.launch` says now |
|---|---|---|
| Does not say off | Not read | `active`, as before |
| Says off | On | `active` |
| Says off | Still paused, unclear, or cannot be read | `not_confirmed`, with a note that it may be running and spending |

- Before, an old reply answered `status: paused` while Activity said "Launched".
- A launch that is not confirmed is stored as live, so a pause all covers it. A second launch says "This campaign was already launched" and how to try again.
- The Trade Desk ad group launch does the same. That network has no live read, so an old reply there ends as not confirmed.

### Budget (D1377, revises D1240)

A budget change now runs without a yes only when the ad network itself gave today's budget and the new amount is not higher.

| Example | Before | Now |
|---|---|---|
| Saved copy $50, really $20, asked for $30 | Counted as a cut, ran with no yes | Asks for the yes and the confirm tap |
| Saved copy $20, really $50, asked for $20 | Sent nothing, answered "same" | Where the network can be read: a cut, sent at once. Elsewhere: asks, then sends |

## Please read before you merge

**1. Seven networks now ask for a yes on every budget change, cuts included.**

| Network | Lowering a budget |
|---|---|
| Meta, TikTok, Pinterest (campaign or ad set), Google (campaign) | Still runs at once |
| LinkedIn, Reddit, Snapchat, X, Amazon, ChatGPT ads (OpenAI), The Trade Desk | Now asks for the yes and the confirm tap, every time |

- On these seven, no read in the vendor's API is sure to give today's budget, so Marzigo cannot prove a change is a cut. On X and Amazon the API answers the network's budget or the saved one, and does not say which.
- ChatGPT ads cuts ran with no yes since D1240 (17 December). This brings that tap back.
- A change named by its ad also asks, except on Google.
- The preview shows the last known amount as "$50.00 (may be out of date)" and says the change can raise or lower spend.

**2. Budget changes already scheduled on those seven networks are refused once.** Each sends a "job failed" alert at its time and has to be scheduled again. The same happens to two smaller groups: one named by its ad (except on Google), and one on Meta, Google, TikTok or Pinterest for a campaign made in the network's own ads manager when no budget type was named.

Ad hours, busy periods and the guard that pauses ended campaigns do not use this rule.

## How to test

New tests cover both examples above on Meta, Google, TikTok and Pinterest, the networks that always ask, a failed read, a timed change, and an old launch reply. The first example fails on the code before this change. One independent review of the spending rule was done and its four findings are fixed. Typecheck, lint, contracts, skills and docs checks pass locally. No tests were run locally: CI runs them.

## Follow-ups

- Ask the vendor to say which budget values it read live. That could remove the tap on X, Amazon, LinkedIn, Reddit and Snapchat.
- Activity titles every launch "Turned an ad on", also one that is not confirmed. The line under it says "not confirmed yet".
- `ads.report` can show an unconfirmed launch as paused when the ads service's copy is old.
- The Trade Desk ad group launch: a lost reply, or a pause at the same moment, can leave the stored campaign paused while the ad group is on. This is also on `main`. A pause all still covers it.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
