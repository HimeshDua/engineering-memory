<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-359",
  "title": "Make the failed post email say where the post did go out",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-359-failed-post-email",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/great-bose-2a4643",
  "claimId": "86616e41-e670-4538-b737-6fb2788303b3",
  "startedAt": "2026-12-29T18:43:14.7791069+05:00",
  "updatedAt": "2026-12-29T14:55:40Z",
  "completedAt": "2026-12-29T14:55:40Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Checked the diffs of open PRs 870, 883, 884, 909, 911 and of the 60 newest unmerged branches: none that is live edits the failed post alert or its email.",
  "changeRequest": {
    "provider": "github",
    "id": "913",
    "url": "https://github.com/marzigo/marzigo/pull/913",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-359-failed-post-email",
    "title": "THECMO-359: The failed post email says where the post did go out",
    "updatedAt": "2026-12-29T14:55:42Z",
    "mergedAt": "2026-12-29T14:55:40Z",
    "closedAt": "2026-12-29T14:55:40Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-359: Make the failed post email say where the post did go out

## Summary
<!-- engineering-memory:summary:start -->
The failed post email now says where the post did go out, so an owner does not post it again and get it twice. Reported by: Sami.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The failed post email always said that nothing else was posted for the post. That is false when the post worked on another network.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The webhook handler passed on only the failed networks, so the email could not know about the others, and its sentence was fixed text.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1443: the queue message carries the networks that worked and the ones not known yet; a message without them gets careful wording.,One email per failed post stays: Himesh said yes to the plan with one email. When the first event comes while others still send, no later email follows.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The email names where the post went out, what is not known yet, and says nothing else was posted only when every network failed. The prompt retries only where it failed.,A network that is still sending with a temporary error is no longer counted as failed, and a failed network with no error details is named.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/zernio/alerts.ts, packages/core/src/alerts/mail.ts, deliver.ts and types.ts, the help article on failed posts, and the tests in apps/app and apps/jobs.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI on the tests alone (old code): typecheck, lint and build passed; two queue-to-email tests failed, one on the false sentence. The run stopped before the apps/app tests reported.,One independent Opus review, read-only: a long line, a self-contradicting email for a post live everywhere, and a lost network name. All three fixed.
- CI run 52538331995 on 97126ee67 completed with success on the ready pull request 913.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T18:43:14.7791069+05:00 — Task claimed.
- 2026-12-29T18:43:16.5173006+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T18:43:44.8392208+05:00 — Task rebound: The desktop session may edit only its own worktree.
- 2026-12-29T18:46:33.0757143+05:00 — Tests committed first, then the fix, on the local branch. Nothing pushed. Tests, typecheck and lint have not run: they run in GitHub CI on the draft pull request.
- 2026-12-29T19:18:11.9514138+05:00 — Pull request 913 is ready for review. Not merged: a merge needs a yes from Himesh. The after screenshot of the email is still owed for the weekly demo.
- 2026-12-29T19:56:03.4183820+05:00 — Himesh approved the merge. Pull request 913 merged into main as b58fc1d64 with a merge commit. Not released to production.
- 2026-12-29T14:55:40Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-359, point 2 of Sami's product fixes from 28 December 2026.

## What changed

The failed post email now says where the post did go out, so nobody posts it again and gets it twice.

**Before:** every failed post email said "Nothing else was posted for it." That is false when the post worked on another network.

**Example:** Juniper Street Bakery posts to Facebook and Instagram. Facebook works and Instagram fails.

| What happened | What the email says now |
|---|---|
| It worked on Facebook | "It did go out on Facebook. Do not post it there again." |
| Every network failed | "Nothing else was posted for it." |
| Facebook is still sending | "It is not known yet if it went out on Facebook. Open that account and look for the post before you post it there again." |
| The message was queued before the release | "It may have gone out on other networks. Open your other accounts and look for the post before you post it again." |

- The sentence to paste into the AI app sends the post again only where it failed. If a result is missing, it checks the post first.
- Two accounts on one network are told apart: "another Facebook account".
- A network that is still sending with a temporary error no longer counts as failed.
- A failed network with no error details is now named.
- A late failure event for a post that is live everywhere sends no email.

**Why it happened:** the webhook passed on only the failed networks, and the sentence was fixed text.

Decision: D1443.

## How to test

- `apps/app/test/tools/schedule-alerts.test.ts`: from the webhook to the email, for one of two fails, all fail, one fails while another still sends, two accounts on one network, and a late event for a post that is live everywhere.
- `apps/jobs/test/schedule.test.ts`: from the queue to the email, for a new message and for an old one.

**Proof on the old code:** the tests were pushed alone first, and [that run](https://github.com/marzigo/marzigo/actions/runs/52534356322) failed only on the two queue tests. One of them caught "Nothing else was posted" in the email. The run stopped there, so it does not show the webhook tests failing.

## Before merging

- **CI is the only check.** No tests, typecheck or lint ran on the laptop.

## Screenshots

None. No screen changes, only the words in one email.

## Follow-ups

- **One email per failed post stays.** If one network fails while another is still sending, the email says "not known yet". No second email follows with the result.

<!-- engineering-memory:change-description:end -->
