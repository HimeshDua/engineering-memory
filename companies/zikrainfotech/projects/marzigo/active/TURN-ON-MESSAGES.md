<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "TURN-ON-MESSAGES",
  "title": "Turn on every comment and message feature",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/turn-on-messages",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/turn-on",
  "claimId": "c2103c6f-c652-40f8-8289-609536f2ed0a",
  "startedAt": "2027-01-01T23:39:44.6333460+05:00",
  "updatedAt": "2027-01-01T23:43:15.1650927+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "The branch and PR of this task itself, made before the record.",
  "changeRequest": {
    "provider": "github",
    "id": "984",
    "url": "https://github.com/marzigo/marzigo/pull/984",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/turn-on-messages",
    "title": "Turn on every comment and message feature, keep the live Terms and Privacy pages",
    "updatedAt": "2027-01-01T18:41:16Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# TURN-ON-MESSAGES: Turn on every comment and message feature

## Summary
<!-- engineering-memory:summary:start -->
Every comment and message feature is on for all businesses with the next release, and the Terms and Privacy pages stay as they are live today.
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
- None recorded.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T23:39:44.6333460+05:00 — Task claimed.
- 2027-01-01T23:39:54.7739320+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T23:41:26.1538578+05:00 — Himesh asked for every merged comment and message feature to be on in the next production release, and for the new Terms and Privacy pages not to go live now.,Migration 0127 writes the switch rows for all businesses (D1548): owner.waiting_email, owner.weekly_report, social.reply_and_dm, social.rule_words, social.dm_button, social.follow_up, reviews.auto_ask, inbox.lost_events.,Himesh confirmed review requests with the words: yes turn it on. A lawyer has not answered yet if they count as marketing (D1494).,Terms and Privacy equal v0.2.109 word for word (D1549). Revert commit ff08e2341 to publish the new text later.,Independent review by a fresh Opus agent (Codex was out of quota) found no burst, no backlog and no customer message without a yes. Its real findings are fixed: the MCP Inspector tool list and two public texts.,Not proven: that the production Zernio key belongs to an owner or admin. Without it lost events are not fetched and the team gets an alert.
- 2027-01-01T23:43:15.1650927+05:00 — Task rebound: Planned path used to claim; the real worktree is turn-on.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Every comment and message feature is on for all businesses with the next release. One migration, `0127_turn_on_messages`, writes the switch rows (D1548).
- On: the email about people who wait, the Monday email, a private message with a public reply, every post with spellings and first names, the button, the quiet chat follow-up, review requests, and asking for lost events again (production only).
- Each answer, follow-up and review request still needs the owner's own yes first. The two emails go to owners and admins by themselves, and each person can turn them off.
- Terms and Privacy keep the text that is live today (D1549). The new text left `main` in one commit of its own. Revert "Keep the live Terms and Privacy pages for now" to publish it later.

## To turn one off again
Set its row in `release_flag` to 0. It holds at the next send.

## How to test
- `packages/core/test/messages/switches.test.ts` runs the real migration and checks every switch.
- `packages/catalog/test/alert-events.test.ts` checks that the two emails are choices in `alerts.set`.

## Before the release
- At Zernio, add `comment.updated` and `comment.deleted` to the production webhook, and check that the production key may read deliveries (docs/runbooks/zernio-webhooks.md).

## Follow-ups
- A lawyer's word on when a review request counts as marketing (D1494).
- The follow-up skill does not know the quiet chat follow-up yet.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801420251&installation_model_id=444514&pr_number=984&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F984&variant=prove_it_works&signature=ea1e64a5e7a4aaf0009b7c3d82380df14a7a3bd28f988b0e1d0c160a085a0277"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/984?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
