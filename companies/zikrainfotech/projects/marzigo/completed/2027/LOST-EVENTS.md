<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LOST-EVENTS",
  "title": "Show answers that failed and ask Zernio for lost events",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/lost-events",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/lost-events",
  "claimId": "4af0d17f-94c4-4a39-b00b-bf3f806268b1",
  "startedAt": "2027-01-01T15:52:40.8531335+05:00",
  "updatedAt": "2027-01-01T15:01:54Z",
  "completedAt": "2027-01-01T15:01:54Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "One part of the comments and messages plan; each part has its own files and branch",
  "changeRequest": {
    "provider": "github",
    "id": "975",
    "url": "https://github.com/marzigo/marzigo/pull/975",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/lost-events",
    "title": "Bring back lost comments and show answers that did not go out",
    "updatedAt": "2027-01-01T15:01:56Z",
    "mergedAt": "2027-01-01T15:01:54Z",
    "closedAt": "2027-01-01T15:01:54Z"
  }
}
engineering-memory:metadata:end -->

# LOST-EVENTS: Show answers that failed and ask Zernio for lost events

## Summary
<!-- engineering-memory:summary:start -->
The Automations page shows how many people got no automatic answer, and why. Comments and messages that never reached Marzigo can be asked for again once a person turns that on. Part of the comments and messages plan that Sami's request started; Himesh chose to build it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A comment or message could get lost on the way, or an automatic answer could fail, and nobody found out.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Zernio retries an event for about 2 days and then drops it, and Marzigo never read that list. Failed answers were stored and no screen showed them.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1515: with the switch inbox.lost_events on, Marzigo asks Zernio again for lost events, messages before comments, because a message can be a stop. Production only, and never for anything from before it was turned on.,D1516: no automatic answer for a comment older than 24 hours, from before its rule was on, or deleted, hidden or reworded since. This also stops the public reply after a DM.,D1484: the Automations page counts people without an answer per app and problem, with no names and no words.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The list of failed answers on the Automations page.,The check for old, deleted, hidden and reworded comments before every answer.,Asking for lost events again, with the switch inbox.lost_events, and a team email when something stays lost.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/webhooks/lost-events.ts, packages/core/src/social (comment-state, comment-changes, late-comment, answer-failures, rules), apps/jobs, the Automations page, new tables lost_event and comment_state in migration 0124.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, six findings fixed, then a recheck that found one more gap, also fixed.,The builder replayed 25 core and 31 jobs tests on a local SQLite stand-in. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 975.
- A last Opus 5.6 recheck of the slow repair fix and of the meeting points with the public reply: ready, no findings, its four questions replayed on a local SQLite stand-in.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:52:40.8531335+05:00 — Task claimed.
- 2027-01-01T15:52:41.8623255+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T18:55:13.2322965+05:00 — Before it goes on: check the production webhook and that the Zernio key belongs to an owner or admin of the Zernio team, then add comment.updated and comment.deleted to the webhook.,Known limit: in 9 of 120 simulated shaky outages a lost comment still came before the same person's lost stop (115 before the fix). Decide on it before the switch goes on.
- 2027-01-01T20:01:48.0409063+05:00 — 2027-01-01: every check of PR 975 is green on 1e63f7451 (check, Preview, MCP Inspector, e2e). Merged into main, not released. Asking for lost events again is switched off; the list of failed answers and the checks before an answer go live with the release.
- 2027-01-01T15:01:54Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Sometimes a comment or a message never reaches Marzigo, or an automatic answer does not go out, and nobody finds out. This part brings lost events back, shows the owner what failed, and keeps late events from surprising anyone.

## Live with the release
**1. The Automations page shows answers that did not go out (D1484).** One row per app and problem for the last 7 days: how many people got no answer, why, and the one thing that fixes it. No names and no words.

**2. No automatic answer out of the blue (D1516).** A comment gets none when:
- it was written more than 24 hours before it reached Marzigo
- it was written before its rule was turned on, with some slack for networks that Zernio reads only now and then
- it was deleted, hidden, or edited so the keyword is gone. This also stops the public reply that follows a DM

**3. Late events do less (D1515).** A late account event changes only an account that nothing changed since, and never brings back one the owner removed. A failed post, an ad problem or a balance event over a day old is stored and emails nobody. An ad lead over a day old still reaches the owner, but the person gets no thank you.

## Off until a person turns it on
**4. Marzigo asks Zernio again for events that did not arrive.** The switch is `inbox.lost_events`, one for all businesses, in production only.
- It never looks back before the moment it is turned on.
- Messages come first, because one can be a "stop". Deleted and edited comments come next, then the other comments.
- While other events keep coming in, it asks for one event at most 6 times. In an outage it keeps asking until the event is 7 days old. It uses at most 60 of the 600 calls a minute that Zernio allows us.
- The team gets an email when an event stays lost, or when the webhook is missing, off or failing.

## How to test
Unit, race and route tests cover each rule above, and an e2e test covers the new list on the Automations page. One migration, 0124: two new tables with ids and times only, and one index on `comment_rule_send`.

## What a person does
1. Before turning it on: check that the production webhook works, and that our Zernio key belongs to an owner or admin of the Zernio team.
2. Add `comment.updated` and `comment.deleted` to the webhook. Until then, Marzigo does not hear of edits and deletions.
3. Decide on the rare gap below.
4. Turn it on with the command in `docs/runbooks/zernio-webhooks.md`.

## Known limits
- In a shaky outage a lost comment can still come before the same person's lost "stop". In 120 simulated outages this happened 9 times, down from 115. Holding every lost comment until the message arrives would close it, but then one bad message could cost other comments their answers.
- An account removal that arrives more than 10 minutes late can be missed until that business connects an account again.

## Follow-ups
- An answer that waits for a send limit can still go days later, as today. Decide if 24 hours should hold there too.
- No screen can turn an account back on for the AI, so that row sends people to support.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/975?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
