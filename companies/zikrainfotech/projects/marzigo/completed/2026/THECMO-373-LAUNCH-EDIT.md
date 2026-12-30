<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-373-LAUNCH-EDIT",
  "title": "Ad tools PR 2: launch outside campaigns, check edit fields before the yes, clearer limits",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-373-launch-edit",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-373-launch-edit",
  "claimId": "77f087eb-3aea-4a79-bff0-21d37a26ad81",
  "startedAt": "2026-12-29T14:49:52.6308284+05:00",
  "updatedAt": "2026-12-30T16:24:24.2864710+05:00",
  "completedAt": "2026-12-29T11:40:08Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Second of three stacked PRs for THECMO-373; launch and edit checks only, holds are in THECMO-373 and dates and bulk edits in THECMO-373-DATES-BULK",
  "changeRequest": {
    "provider": "github",
    "id": "901",
    "url": "https://github.com/marzigo/marzigo/pull/901",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-373-launch-edit",
    "title": "Launch campaigns made in the ads manager, and check ad edits before the yes",
    "updatedAt": "2026-12-29T11:40:11Z",
    "mergedAt": "2026-12-29T11:40:08Z",
    "closedAt": "2026-12-29T11:40:08Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-373-LAUNCH-EDIT: Ad tools PR 2: launch outside campaigns, check edit fields before the yes, clearer limits

## Summary
<!-- engineering-memory:summary:start -->
Owners can launch a paused campaign that was made in the network's own ads manager, after they see every budget and end date, and a wrong ad edit is refused before the yes and not after it.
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
- A launch of a campaign made in the ads manager uses its own path and writes no ad_campaign row,The approval pins every budget, end date and switch, and a difference at the tap stops the launch,A passed end date is refused; no end date gives a warning and the tap
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. ads.launch finds campaigns made in the network ads manager and shows every budget, end date and switch before the yes (D1428),ads.edit refuses unknown fields before the yes, lists the allowed ones and reads link_url as linkUrl (D1429),ChatGPT ads edit and budget messages say what to do next
2. Review: a timed outside launch whose budgets do not all fit in the preview is refused,Review: a Meta campaign with a scheduled budget raise is refused before the yes and again before the write,Review: one filtered lookup per connection, removed ad sets left out, every budget named in the reply
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI run on feb9392f5: typecheck, lint and every package passed except the app, with 5377 passed and 7 failed. All 7 were test mistakes: 2 already fixed in PR 900, and 5 read the hint inside the error instead of beside it. Fixed and pushed.
- PR 901 draft main check green on e5cf33aa0 (typecheck, lint, all tests, build). Marked ready; Preview, MCP Inspector and e2e are running.
- PR 901 fully green on 7fe321b66, with main (PR 900) merged in: main check, Preview, MCP Inspector and e2e (83 passed). Ready for Himesh to merge; not merged.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:49:52.6308284+05:00 — Task claimed.
- 2026-12-29T14:49:53.7707999+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:25:10.2024200+05:00 — Built and opened as draft PR 901 on top of PR 900; independent review running; CI not reported yet
- 2026-12-29T11:40:08Z — Change request merged.
- 2026-12-30T16:24:24.2864710+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

**Launching.** `ads_launch` could only find campaigns Marzigo made. A paused campaign made in the network's own ads manager answered "not found", even though `ads_pause` could stop it.

Now it finds them, and the owner sees everything before the yes:

- **Every budget, end date and switch** of the campaign, its ad sets and its ads. All of it is part of the approval. If any of it changes before the tap, the launch stops and asks again.
- **Meta is read live.** Other networks come from the last copy Marzigo has, and the preview says "may be out of date".
- **Nothing is guessed.** A value Marzigo cannot read says "Not known", and no total is made up.
- **Refused before the yes:** a campaign that is already on, one whose end date has passed, one with more than 25 ad sets with their own budgets, one that may be a campaign Marzigo is still creating, and a Meta campaign with a scheduled budget raise (a "busy period"), because Marzigo cannot show that in full.
- **Timed launches** of these campaigns are refused when their budgets do not all fit in the stored preview.
- **No end date** gives a clear warning that it spends until someone pauses it.
- Campaigns Marzigo made keep today's rules. Their approval now also covers the end date.

**Edit checks.** `ads_edit` asked for a yes first and refused a wrong field name after it. It now refuses before the yes, lists the allowed fields, and reads `link_url` as `linkUrl`.

**Clearer messages for ChatGPT ads.**

- An ad there cannot be edited, so the message says to make a new ad in the same ad group, then pause the old one.
- A budget change says why it needs the extra tap: OpenAI does not give Marzigo today's budget.

No migration. No price change.

## Merge order

Part 2 of 3 for THECMO-373. #900 is merged, and `main` is merged into this branch. Merge this one next, then #903.

## How to test

CI runs the new tests. The main ones:

- `apps/app/test/tools/ads-launch-outside.test.ts`: outside Meta and OpenAI campaigns, another business's campaign, each changed value between preview and tap, a pending create, end dates, and budgets in USD and in a currency with no cents.
- `apps/app/test/tools/ads.test.ts`: unknown fields get no approval, and both field forms give the same approval.

No live ad was touched.

## Before the release

A timed launch approved before this is released stops with "the call changed" and must be approved again, because the approval now also covers the end date. Nothing is spent. Check for waiting `ads.launch` jobs first.

## Plan updates

- `ads.launch` input: `campaign_id` also takes a campaign made in the network's own ads manager. The tool description says so too.
- `ads.edit` input: `fields` lists every allowed creative and targeting field.

## Screenshots

None: no screen changed.

## Follow-ups

- Meta's live campaign fields were checked against the documented format only. Check the first real launch of an outside campaign.
- The time format of Meta's scheduled budget raises is not documented. Marzigo refuses the launch when it cannot read one. Check one real reply.
- "Pause all" does not cover campaigns made outside Marzigo. The launch reply says so.
- Someone should ask the supplier whether `campaignBudget` in the ad live status is a live value for OpenAI. If it is, the extra tap can go.

## Spec questions

None.


<!-- engineering-memory:change-description:end -->
