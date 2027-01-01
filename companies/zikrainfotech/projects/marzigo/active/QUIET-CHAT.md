<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "QUIET-CHAT",
  "title": "One follow-up in a quiet chat",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/quiet-chat-follow-up",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/quiet-chat",
  "claimId": "1b33a4e1-5446-432e-b559-d5e430afc4e8",
  "startedAt": "2027-01-01T15:53:04.8167134+05:00",
  "updatedAt": "2027-01-01T12:29:15Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "One part of the comments and messages plan; each part has its own files and branch",
  "changeRequest": {
    "provider": "github",
    "id": "968",
    "url": "https://github.com/marzigo/marzigo/pull/968",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/quiet-chat-follow-up",
    "title": "Follow up once when a private chat goes quiet",
    "updatedAt": "2027-01-01T12:29:15Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# QUIET-CHAT: One follow-up in a quiet chat

## Summary
<!-- engineering-memory:summary:start -->
When a person asks for something and goes quiet, Marzigo can send one friendly follow-up the same day. Off until it is turned on. Part of the comments and messages plan that Sami's request started; Himesh chose to build it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
People ask a question, get an answer and then stop writing, and nobody follows up.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo only answered new comments and first messages. Nothing looked at chats that went quiet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1493: it goes only when the person's last words ask something or say a wish. Looking for refusals still wrote to 68 of 163 people who wanted nothing; now it writes to none.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The tool social.follow_up, with its own share of the send limits.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/messages (quiet-chat, no-thanks, wishes), apps/app zernio-inbox tool, apps/web Automations.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, its findings fixed, then a recheck.
- The reviewers' and builders' own scripts ran the real modules. Formatter, generators and bundles are clean. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 968.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:53:04.8167134+05:00 — Task claimed.
- 2027-01-01T15:53:06.0873089+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:32:46.6735775+05:00 — Before it goes on: Sami's yes for one approval that covers later messages (D822), and one real chat on our own account.
- 2027-01-01T17:32:47.8365400+05:00 — Watch how often it stays silent for no wish. If often, let a short answer with a day, a time or a number count.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Somebody asks for something in a private chat, the business answers with a question, and then the person goes quiet. Marzigo can send one friendly follow-up the same day, in the exact words the owner approved. It sits on top of #964.

**It is off.** The tool `social.follow_up` stays hidden until a person turns it on for a business.

## When it writes
All of these must be true:
- The person's last message asked for something or said what they want ("How much is a facial?").
- The business answered through Marzigo, with a question ("Yes, we do! For which day?").
- Nobody wrote for 3 hours. The owner can pick 2 to 8.
- It is the same day, between 9:00 and 20:00 in the business's time zone.

Each chat gets one follow-up at most.

## When it stays silent (D1493)
- After a stop, a no, a booking or a complaint.
- When the person writes about a hospital, a death or an emergency, or says they are under 18.
- When someone answered outside Marzigo, or another automatic message is on its way.
- When the last message asks for nothing, such as "Saturday" or "sounds good".

The last rule is strict on purpose. The first version looked for refusals and still wrote to 68 of 163 test messages that wanted none. Now it writes to none of them. The cost is that some good leads get silence too: 19 of 23 in the same test.

## Limits
Follow-ups may use half of the welcome limits: 20 an hour for one account and 40 for one business. They never hold up an answer or a welcome.

## How to test
Unit, race, consent and route tests cover each rule above, and an e2e test covers the Automations page. It reads seven languages. In any other language only a question mark counts.

## Before it goes on
- Sami's yes. Here one approval covers messages that go later, and D822 took standing approvals out for other actions.
- One real chat on our own account, to check that our message comes back with its id and text.

## Follow-ups
- Count how often it stays silent for "no wish". If that is often, let a short answer with a day, a time or a number count.
- The skill `marzigo-follow-up` does not know this tool yet.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801398555&installation_model_id=444514&pr_number=968&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F968&variant=prove_it_works&signature=91cf215e9eb97f1479c51462ea3909c4258bbf62f14b90baf4d5df5cd3dbc44d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/968?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
