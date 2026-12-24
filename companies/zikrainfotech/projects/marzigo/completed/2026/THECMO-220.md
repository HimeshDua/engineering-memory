<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-220",
  "title": "Send one welcome reply when someone messages a business for the first time",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-220-first-message-welcome",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-220",
  "claimId": "940b7761-9e34-4fa8-b9ef-8472db46c63c",
  "startedAt": "2026-12-24T14:59:19.7436853+05:00",
  "updatedAt": "2026-12-24T11:35:00Z",
  "completedAt": "2026-12-24T11:35:00Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Only common words match. PR 845 (merged) welcomes people who comment; this welcomes people who send a direct message. PR 537 is website edits and THECMO-314 is a landing page agent.",
  "changeRequest": {
    "provider": "github",
    "id": "863",
    "url": "https://github.com/marzigo/marzigo/pull/863",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-220-first-message-welcome",
    "title": "THECMO-220: Welcome a person's first private message once",
    "updatedAt": "2026-12-24T11:35:02Z",
    "mergedAt": "2026-12-24T11:35:00Z",
    "closedAt": "2026-12-24T11:35:00Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-220: Send one welcome reply when someone messages a business for the first time

## Summary
<!-- engineering-memory:summary:start -->
A business can turn on one approved welcome message that a person gets the first time they send a private message to its Instagram or Facebook account; people who wrote before, or who opted out, get nothing.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo could welcome people who comment, but had no way to answer a person's first private message, and a webhook event does not say if a message is the first one.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1391: first_message is a third trigger on social.automation, with the same approval, binding and send queue.,D1392: the chat is read before each send, and a doubt means no welcome.,D1393: one welcome per person per account, held under both the network id and the handle.,D1394: a story tag is not a first message; the AI drafts the words This is an automatic reply.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review 1: a busy reply no longer frees the place of a person whose keyword DM is on its way, and the chat then skips.,Review 2: a chat owned by another app is read from the refused send (not_thread_owner), since v2 does not show the owner on one conversation.,Review 3: the chat check waits 30 seconds, so an instant reply from another app is seen first.,Review 4: the approval preview says a person from an old chat can look new.,Review 5: the automatic-reply note reads words with accents.
2. Second review P1: nobody who first writes within 24 hours of the account being connected is welcomed, since older chats are still being copied (CHAT_IMPORT_MS).,Second review P3: a fault in our own database before the send puts the message back; the chat read gives up after 10 seconds; the preview and skill name the Facebook limit.,Second review P3 left as is: the check for another message reads all of an account sends (0.25 s at 100,000 rows).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of all edited packages and their tests, Biome, contract drift check and skills check are clean.,Offline skill eval: 1144 of 1144 cases, routing 506 of 506.,Rule code run in a throwaway in-memory database script: place taken, released, taken over, too late.,No Vitest or e2e run locally; CI runs them.
- Independent review (Claude Opus, read only): no P1, four P2 and one P3, all fixed; the keyword sequence replayed in a throwaway in-memory database. The fixes themselves had no second review.
- CI on 225dc20ac: check job (types, lint, all unit tests, build), Preview, MCP Inspector and e2e ended green on 2026-12-24.,Second independent review (Claude Opus, read only): one P1 and four P3; the P1 and three P3 fixed, the scan cost left as is.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T14:59:19.7436853+05:00 — Task claimed.
- 2026-12-24T14:59:20.5213823+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T15:18:44.1375104+05:00 — Code, tests and docs written on feat/thecmo-220-first-message-welcome; independent review running, nothing committed or pushed.
- 2026-12-24T15:26:07.8974589+05:00 — Three commits on feat/thecmo-220-first-message-welcome (964e74ddf, abdbabf18, 8bbcbbae3). Not pushed; waiting for Himesh's yes to push and open a draft PR.
- 2026-12-24T16:01:07.4521814+05:00 — Draft PR 863 opened 2026-12-24 after Himesh's yes. He asked for a second independent review and a merge once every check is green.
- 2026-12-24T16:34:35.1429170+05:00 — Himesh approved the merge of PR 863 once every check is green. Not released. Next: a live test after a release on our own Instagram and Facebook accounts, connected for more than 24 hours; draft PR 843 must renumber its migration 0106.
- 2026-12-24T11:35:00Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A business can now set one fixed private message that a person gets the first time they write to its Instagram or Facebook account. The person always writes first. Each person gets it once, after the owner's yes to the exact text.

## What changed

- `social.automation` has a third trigger, `first_message`, beside `keyword` and `welcome`. One rule per account, with no post and no keywords.
- A message event queues one check per chat. After 30 seconds, `cmo-jobs` reads the chat, checks the approval and the opt-out list again, and only then answers.
- Nobody who first writes in the first 24 hours after the account was connected gets it. The network's older chats are copied after the connect, so an old customer could look new until then.
- Nothing goes out to people who wrote before the rule was on, people who opted out, chats that somebody already answered, or chats another app owns. If the chat cannot be read, the check waits, and it stops 24 hours after the person wrote.
- A person gets one welcome per account, whether they comment or write first. `comment_welcome` now holds a person under both their network id and their handle.
- Both welcomes share the hourly limits. A skipped chat uses none of them.
- The approval preview names who is skipped, the limits, and the known gaps below. The comment automation skill and the Automations page title cover the new rule.
- Existing keyword and welcome rules and their approvals keep working.

## Migration

`0106_first_message_rule.sql` adds two nullable columns (`comment_rule.turned_on_at`, `comment_rule_send.first_message_at`) and gives each held welcome place its second key. Draft https://github.com/marzigo/marzigo/pull/843 also uses 0106: whichever merges second renumbers.

## How to test

- The unit and route tests cover each rule above, including two quick messages, a comment and a message at the same moment, a lost answer and a busy vendor.
- On the Preview, create a `first_message` rule through `social_automation` and read its approval preview. Real messages cannot be tested there: only production receives Zernio's events.

## Known limits

- A person from an old Instagram chat that was not copied when the account was connected can look new. The preview says so.
- On Facebook, a person welcomed in a message can get the comment welcome later, when the two carry different ids and no handle. The preview says so.

## Follow-ups

- After a release, a live test on one of our own Instagram and Facebook accounts, connected for more than 24 hours. It also checks that the chat stays unread for the owner.

Tests were not run locally; CI runs them. No price change and no new screen.

## Decisions

- **D1391:** The welcome is a third trigger on `social.automation`, with the same approval and send queue.
- **D1392:** The chat is read before each send, and a doubt means no welcome.
- **D1393:** One welcome per person per account, held under both keys.
- **D1394:** A story that tags the business is not a first message. The draft says "This is an automatic reply", and the owner may take it out.

<!-- engineering-memory:change-description:end -->
