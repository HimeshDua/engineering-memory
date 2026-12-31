<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ANSWER-BUGS",
  "title": "Fix six mistakes in automatic comment answers and DMs",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/answer-bugs",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/answer-bugs",
  "claimId": "2242e0d9-9c05-472c-9b53-34ffa9822444",
  "startedAt": "2026-12-31T20:51:17.0283950+05:00",
  "updatedAt": "2026-12-31T18:04:58Z",
  "completedAt": "2026-12-31T18:04:58Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 941 opens ad accounts; its only shared file is apps/app/src/zernio/deps.ts, which this task does not change. Historical records are finished work.",
  "changeRequest": {
    "provider": "github",
    "id": "948",
    "url": "https://github.com/marzigo/marzigo/pull/948",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/answer-bugs",
    "title": "Fix lost, doubled and unwanted automatic answers to comments and messages",
    "updatedAt": "2026-12-31T18:05:00Z",
    "mergedAt": "2026-12-31T18:04:58Z",
    "closedAt": "2026-12-31T18:04:58Z"
  }
}
engineering-memory:metadata:end -->

# ANSWER-BUGS: Fix six mistakes in automatic comment answers and DMs

## Summary
<!-- engineering-memory:summary:start -->
Automatic answers to comments and messages are never lost to a busy network, never sent twice, and never sent to a person who asked to stop. Sami asked for it.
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
1. 1. Keyword plus please stop is read as a stop; a possible stop starts no automatic message (D1503).,2. An answer counts as sent only with a message id (D1505).,3. A busy network or a parked account puts the answer back for up to 6 days (D1505).,4. cmo-jobs sends no rule message while the contacts database is missing (D1505).,5. A late event of a moved account does nothing for the new business (D1504).,6. A customer comment equal to the DM text is answered.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Seven Astra xhigh reviews, the last one Ready. CI job Typecheck, lint, test and build passed on bcbd3caec and 906773c55. No live test: staging gets no comment events.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T20:51:17.0283950+05:00 — Task claimed.
- 2026-12-31T20:51:18.4178305+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T21:04:15.3182168+05:00 — Six fixes and their tests committed as 492426791 on fix/answer-bugs. Asked by Khaja Samiuddin (Sami). No local tests; CI runs them. Astra xhigh review started.
- 2026-12-31T21:35:49.3457377+05:00 — Two Astra xhigh reviews found real issues: 10 in round one (a public reply could go out twice, a DM after an opt-out) and 15 in round two; all fixed but one half-right point about HTTP 501.,Second and third commits: no send that may have gone is repeated, opt-outs are read again after every wait, waits are kept and end after 6 days.
- 2026-12-31T21:49:46.5806603+05:00 — Third Astra xhigh review found real issues: 8 narrow points, 7 fixed as asked and one with a smaller rule than asked. First CI run of PR 948: 2 test failures, both in the test setup. Fourth, narrow review and CI run started.
- 2026-12-31T21:55:10.2187189+05:00 — Fourth Astra xhigh review found real issues: 8 narrow points, two of them caused by the third round; all fixed. Second CI run stopped on one type error in a test, fixed too. Fifth check and CI run started.
- 2026-12-31T22:12:26.1728347+05:00 — Fifth Astra xhigh check found real issues: 5 tiny points, all fixed. CI passed in full on bcbd3caec. The 5 fixes are pushed as 906773c55; its CI run and a closing check are running.
- 2026-12-31T22:26:43.3822232+05:00 — Sixth Astra xhigh check: no P1, 2 small stop word points and 2 rare cases, all fixed. Seventh check of the last commit 1ae54cd20: Ready. CI passed on 906773c55; the run for 1ae54cd20 is going.
- 2026-12-31T22:41:42.0903013+05:00 — CI passed on the final commit 1ae54cd20. PR 948 is a green draft; it waits for Himesh to say ready and merge.
- 2026-12-31T23:04:52.1931388+05:00 — Himesh said merge when green. Main tests, Preview, MCP Inspector and e2e all passed on 1ae54cd20. Merging PR 948 with a merge commit; not released yet.
- 2026-12-31T18:04:58Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Sami asked for comment automation we can trust. Before the bigger build, this fixes mistakes that are live today in automatic answers to comments and direct messages.

## What changed for people
| Before | Now |
|---|---|
| "GLOW please stop" was not read as a stop, so the person could get a welcome message | It is a stop. A message that only may be one ("GLOW stop it") starts no automatic message (D1503) |
| "Cancel my booking" and "Para llevar" were filed as opt-outs, in texts and email replies too | They are not (D1503) |
| An answer with no message id was counted as sent | It counts as sent only with proof (D1505) |
| When Instagram or Facebook was busy, the answer was lost | Marzigo waits as long as it is asked to, and tries again for up to 6 days (D1505) |
| A public reply could go out twice after a server error | It is never sent again when it may have gone. It is marked unknown (D1505) |
| Answers went out while the contacts database was missing, so an opt-out could be missed | Nothing goes out until opt-outs can be checked (D1505) |
| A late event of an account that moved ran the new business's rules | It does nothing (D1504) |
| A customer who wrote the same words as our DM got no answer | They get one |

Also: an account that is paused at the supplier but paid for is woken, and every check runs again before the answer goes.

## How to test
Unit and route tests cover each row, against fake suppliers. Staging gets no comment or message events, so there is no live test there.

No screenshots: no screen changed. No migration.

## Good to know
- Stop words are shared with text messages and email replies, so the new reading applies there too.
- An event with a missing or unknown profile is still matched by its account alone (D1504).

## Follow-ups
- A public reply that ends as unknown is not looked up on the post. The owner checks it.
- "Cancel my membership and stop the payments" is still read as an opt-out, as it is on main today.
- The contacts check reads 8 names for one person, and a waiting message can hold 10. It matters only when one comment comes in several times with different author details.
- The rest of the comment rules plan is not started.

<!-- engineering-memory:change-description:end -->
