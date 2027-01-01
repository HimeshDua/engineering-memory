<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "FASTER-ANSWERS",
  "title": "Faster automatic answers: a line of their own and higher send limits",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/faster-answers",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/faster-answers",
  "claimId": "724fb97d-c65b-4103-9fc3-740a0281160d",
  "startedAt": "2027-01-01T15:10:44.7311071+05:00",
  "updatedAt": "2027-01-01T17:13:12.7825487+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "First part of MESSAGES-BASE, cut out so it can ship alone: only the send limits and the line. MESSAGES-BASE keeps the later parts.",
  "changeRequest": {
    "provider": "github",
    "id": "962",
    "url": "https://github.com/marzigo/marzigo/pull/962",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/faster-answers",
    "title": "Send automatic answers faster, and give every shop its turn",
    "updatedAt": "2027-01-01T12:10:38Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# FASTER-ANSWERS: Faster automatic answers: a line of their own and higher send limits

## Summary
<!-- engineering-memory:summary:start -->
Automatic answers to comments go out twice as fast (120 an hour for one account, was 60), and one busy post no longer holds up other businesses. Asked by Sami.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On a busy post people waited hours for an automatic answer, and one viral post stood in front of every other business.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Every waiting answer went round one shared queue and asked again each time. A post with 1,000 comments made about 11,000 useless tries an hour, and no rule had a turn of its own.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1511: waiting answers stay in the database and a job each minute hands them out rule by rule, the one that waited longest first.
- D1512: 120 private answers an hour for one account, 240 for one business, 1,000 for all; later steps are 300 and 600.
- Correction to the limits above: the 1,000 is a day for one rule, and all businesses together send at most 200 answers a minute.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Answers have a queue of their own with 10 workers.
2. A new comment waits behind older ones of its account.
3. A busy network pauses only its own account, and a comment it always refuses waits alone.
4. The comment's name comes with the event, so an answer needs one call and no read before it.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/social/rules.ts, rule-run.ts and inbox-events.ts; apps/jobs/src/zernio.ts; the queues in wrangler.jsonc of app and jobs; migration 0119_faster_answers.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub CI on PR 962 at c4a13dc08: typecheck, lint, unit tests, build, Preview, MCP Inspector and e2e all passed.
- Two independent Astra reviews; all findings fixed.
- Not tested with real comments: staging gets no comment events.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:10:44.7311071+05:00 — Task claimed.
- 2027-01-01T15:10:46.1842322+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T15:27:33.4979417+05:00 — Built: waiting answers stay in the table with an exact wake time, a minute job hands them out rule by rule, answers have their own queue, limits 120/240/1,000 (D1511, D1512).,Left out the planned counter table: one guarded database write already counts safely.,Independent Astra review started; no test, typecheck or lint run locally (CI runs them).
- 2027-01-01T16:14:13.1037142+05:00 — Second independent review (Astra xhigh) found no P1, six P2 and two P3. All are fixed but one part: old waits keep the looseness the old version had, 10 minutes at most.,The send rules were proven on an in-memory SQLite with every migration (34 checks, 80,000 old rows). Vitest, typecheck and lint run in GitHub CI on PR 962 (draft).
- 2027-01-01T17:12:25.5345476+05:00 — PR 962 is green and ready. Before the merge a person creates the staging queues (bash scripts/infra/cloudflare-ops.sh --apply queues); before the release the production ones exist too (the same command makes all four).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Sami asked for comment automation that is fast and that we can trust. On a busy post, people waited hours for an automatic answer, and one viral post could hold up every other shop. This fixes both.

## What changed for people
| Before | Now |
|---|---|
| 60 private answers an hour for one account | 120 an hour. Later steps go to 300 and 600 (D1512) |
| One busy post stood in front of every other business | Each rule gets its turn. The one that waited longest goes first (D1511) |
| A new comment could get its answer before an older one | New comments join the line |
| A busy network made every waiting answer ask it again | Only that account pauses. A comment the network always refuses waits alone |
| Marzigo asked Zernio for the comment's name before each answer | The name comes with the event, so the answer needs one call. It is used only when it names the same account, post and comment |

## How it works
- Answers have a queue of their own with 10 workers.
- An answer that must wait waits in the database. A job each minute hands out only what has room.
- Before this, a post with 1,000 comments made about 11,000 useless tries an hour.
- All businesses together send at most 200 answers a minute, so Marzigo's other calls to Zernio keep their room.

## Before this merges (a person)
The staging deploy is refused until its two new queues exist. This command, run from this branch, creates the staging and the production ones (`marzigo-answers-*` and `marzigo-answers-dlq-*`):

```bash
bash scripts/infra/cloudflare-ops.sh --apply queues
```

## How to test
Unit, race and route tests cover each row, against fake suppliers. The queries were also run on a local database with 80,000 old answers: one hand-out takes 14 ms. Staging gets no comment events, so there is no live test there.

No screenshots: no screen changed. One migration, 0119: new columns and indexes only.

## Good to know
- Answers that already wait during the deploy keep their wait. After a rollback, the old version sends them.
- Welcomes keep their limits (40 an hour for an account). Public replies stay at 60 an hour.

## Follow-ups
- A public reply and a private message from the same comment (being built).
- Before the limit goes to 600 an hour: a team note at 20,000 messages a month, and a staff view of waiting messages.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+busy+post+doesn%27t+hold+up+other+shops&expires=1801394027&installation_model_id=444514&pr_number=962&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F962&variant=claim&signature=7c701fb736a8a9ca0655d8c08d72518e7a35dc621c7175d499834c1bbf1e893f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgYnVzeSBwb3N0IGRvZXNuJ3QgaG9sZCB1cCBvdGhlciBzaG9wcyIsbnVsbF0.ef378b8be16c74dd3cd0d0564cf3e5b4/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgYnVzeSBwb3N0IGRvZXNuJ3QgaG9sZCB1cCBvdGhlciBzaG9wcyIsbnVsbF0.ef378b8be16c74dd3cd0d0564cf3e5b4/light.svg"><img alt="Prove that a busy post doesn't hold up other shops" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgYnVzeSBwb3N0IGRvZXNuJ3QgaG9sZCB1cCBvdGhlciBzaG9wcyIsbnVsbF0.ef378b8be16c74dd3cd0d0564cf3e5b4/dark.svg" width="360" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/962?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
