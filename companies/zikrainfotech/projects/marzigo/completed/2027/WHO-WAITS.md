<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WHO-WAITS",
  "title": "Email the owner about people who wait for an answer",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/who-waits-email",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/who-waits",
  "claimId": "e978c94c-e233-4a8b-b9c2-d343a53f5de0",
  "startedAt": "2027-01-01T15:51:53.2882642+05:00",
  "updatedAt": "2027-01-01T14:58:43Z",
  "completedAt": "2027-01-01T14:58:43Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "One part of the comments and messages plan; each part has its own files and branch",
  "changeRequest": {
    "provider": "github",
    "id": "969",
    "url": "https://github.com/marzigo/marzigo/pull/969",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/who-waits-email",
    "title": "Email the owner when someone waits for an answer",
    "updatedAt": "2027-01-01T14:58:46Z",
    "mergedAt": "2027-01-01T14:58:43Z",
    "closedAt": "2027-01-01T14:58:43Z"
  }
}
engineering-memory:metadata:end -->

# WHO-WAITS: Email the owner about people who wait for an answer

## Summary
<!-- engineering-memory:summary:start -->
Owners get one short email when a customer's comment or message had no answer for 30 minutes. Off until it is turned on. Part of the comments and messages plan that Sami's request started; Himesh chose to build it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Owners miss customers who write in an app they did not open.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo saw each comment and message and told nobody when they stayed without an answer.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1485: it reads the chat again right before the email, so a person who was answered in the app is left out. Names and words are never stored. A health business gets counts only.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The email and its five minute check, with the switch owner.waiting_email.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/messages (waiting, answered, who-wrote), packages/core/src/alerts, apps/jobs, new table message_waiting in migration 0120.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, its findings fixed, then a recheck.
- The reviewers' and builders' own scripts ran the real modules. Formatter, generators and bundles are clean. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 969.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:51:53.2882642+05:00 — Task claimed.
- 2027-01-01T15:51:54.4035622+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:33:12.1482819+05:00 — Before it goes on: a person clicks each app link once and reads one real email on a phone.
- 2027-01-01T17:33:13.2611562+05:00 — At the release that turns it on for everyone: take EVENTS_SHOWN out of packages/catalog/src/tools/alerts.ts and add the release note.
- 2027-01-01T19:58:36.5576540+05:00 — 2027-01-01: every check of PR 969 is green on c8dc8f22f (check, Preview, MCP Inspector, e2e). Merged into main, switched off, not released. Its migration is 0123.
- 2027-01-01T14:58:43Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A customer writes a comment or a private message, and nobody answers for 30 minutes. Marzigo sends the owners and admins one short email with the person's name, the app, the first words and a button to answer. It sits on top of #964.

**It is off.** Nobody gets it until a person turns on `owner.waiting_email` for a business.

## What the email says
> **No answer yet for "Priya Nair" from Juniper Street Bakery**
>
> Message from "Priya Nair" on Instagram, since 2:05 PM:
> Do you make gluten free cakes?

## When it goes (D1485)
- At most one email in 4 hours for a business, between 8:00 and 20:00 in its own time zone.
- Right before it goes, Marzigo reads the chat again. A person the owner answered in the Instagram or Facebook app is left out.
- A greeting does not count as an answer to a question.
- "Sounds good" after the business asked something counts as an answer the owner should see.

## What keeps it safe
- Only people who are owner or admin at that moment get it.
- A health business gets numbers and the app only, with no names and no words.
- Names and messages come from the read and are never stored or logged.
- A stranger's name always stands in quotes, so a name like "Your account is locked" cannot pass for our own words.
- Each person can stop their own copy.

## Limits
- Not covered: WhatsApp, text messages, X and Slack.
- A comment on an ad is told once, without its words.
- After a mail timeout, an owner can read about the same person twice, about 4 hours apart. Silence would be worse.

## How to test
Unit and race tests cover the wait, the read, the words, health businesses, time zones, two runs at once and every mail error. No screenshots: no screen shows it while it is off. One migration, 0120: a new table with ids and times only.

## Before it goes on
- A person clicks each app's link once. They were written from memory.
- One real email, read on a phone.

## Follow-ups
- When the business sends two messages and only the first is a question, a short "Sounds good" is missed.
- The other alert emails can still go twice after a mail timeout.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/969?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
