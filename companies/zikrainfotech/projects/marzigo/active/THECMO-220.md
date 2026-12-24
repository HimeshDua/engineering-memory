<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-220",
  "title": "Send one welcome reply when someone messages a business for the first time",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-220-first-message-welcome",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-220",
  "claimId": "940b7761-9e34-4fa8-b9ef-8472db46c63c",
  "startedAt": "2026-12-24T14:59:19.7436853+05:00",
  "updatedAt": "2026-12-24T15:26:07.8974589+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Only common words match. PR 845 (merged) welcomes people who comment; this welcomes people who send a direct message. PR 537 is website edits and THECMO-314 is a landing page agent.",
  "changeRequest": null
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
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of all edited packages and their tests, Biome, contract drift check and skills check are clean.,Offline skill eval: 1144 of 1144 cases, routing 506 of 506.,Rule code run in a throwaway in-memory database script: place taken, released, taken over, too late.,No Vitest or e2e run locally; CI runs them.
- Independent review (Claude Opus, read only): no P1, four P2 and one P3, all fixed; the keyword sequence replayed in a throwaway in-memory database. The fixes themselves had no second review.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T14:59:19.7436853+05:00 — Task claimed.
- 2026-12-24T14:59:20.5213823+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T15:18:44.1375104+05:00 — Code, tests and docs written on feat/thecmo-220-first-message-welcome; independent review running, nothing committed or pushed.
- 2026-12-24T15:26:07.8974589+05:00 — Three commits on feat/thecmo-220-first-message-welcome (964e74ddf, abdbabf18, 8bbcbbae3). Not pushed; waiting for Himesh's yes to push and open a draft PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned PR (draft, not opened): THECMO-220: Welcome a person's first private message once. Adds a first_message trigger to social.automation for Instagram and Facebook, one approved text, one welcome per person per account, chat read before each send, 24-hour limit, shared hourly caps, migration 0106 (clashes with draft PR 843: second to merge renumbers).
<!-- engineering-memory:change-description:end -->
