<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ENDED-JOB-ARGUMENTS",
  "title": "Ended timed jobs and single sends lose the person's details after 30 days",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ended-job-arguments",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/priceless-lalande-90d67a",
  "claimId": "8d5c1cea-9a60-4878-86db-a9b84de0464a",
  "startedAt": "2026-12-29T14:40:44.0183446+05:00",
  "updatedAt": "2026-12-29T12:29:58Z",
  "completedAt": "2026-12-29T12:29:58Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of PR 897 (D1422), merged. Open PRs 883, 870, 537, 599 and 884 were checked by file with gh and none touch core schedule, approvals, email or tools/contacts.ts. THECMO-363 adds a warning in approvals/gate.ts and zernio-inbox.ts, files this task does not edit.",
  "changeRequest": {
    "provider": "github",
    "id": "898",
    "url": "https://github.com/marzigo/marzigo/pull/898",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/ended-job-arguments",
    "title": "Finished timed sends and single replies no longer keep people's details",
    "updatedAt": "2026-12-29T12:30:01Z",
    "mergedAt": "2026-12-29T12:29:58Z",
    "closedAt": "2026-12-29T12:29:58Z"
  }
}
engineering-memory:metadata:end -->

# ENDED-JOB-ARGUMENTS: Ended timed jobs and single sends lose the person's details after 30 days

## Summary
<!-- engineering-memory:summary:start -->
A finished timed send no longer keeps the person's address or message for good: both go 30 days after it ends, and so do those of an approved single email or social reply.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A person whose contact was deleted stayed readable in the stored arguments of ended timed jobs and in the previews of approved single emails and social replies, because nothing emptied them.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
scheduled_job.args_json had no cleanup after a job ended, and the D1422 rule covered only outreach and contacts tools.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1424: 30 days (the owner's choice), counted from the end of the job; arguments and signature go in one write; one tool list shared with approvals.
- Himesh, 2026-12-29: the words quoted by the THECMO-363 privacy warning leave a social reply's approval after 30 days with the rest of the text; PR 898 may be marked ready, not merged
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
- Independent Opus review: no defect in the cleanup; four text and size findings fixed,Both cleanup SQL statements run on throwaway SQLite data: exactly the expected rows,No local tests, typecheck or lint, by rule; CI runs them on PR 898
- CI job 'Typecheck, lint, test and build' passed on PR 898 at 236bb3ae1; Preview and e2e did not run because it is a draft
- PR 898 at 236bb3ae1: check, Preview, MCP Inspector and e2e (117 passed, 10 local-only skipped) all green, tested against main a3f18aa48; five PRs merged to main after that
- PR 898 at 892c85b70, with main up to PR 904 merged in: check, Preview and e2e green,MCP Inspector failed twice on single calls in attempt 1 and passed in attempt 2; likely an older weakness in the API key lookup, not proven, proposed as its own task
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:40:44.0183446+05:00 — Task claimed.
- 2026-12-29T14:40:45.3782978+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T14:42:23.1706715+05:00 — Task rebound: Work happens in the session's own worktree
- 2026-12-29T17:30:24.8579653+05:00 — PR 898 merged to main as ad23f4616; not released; the first production runs after the release cannot be undone and need the owner's own yes
- 2026-12-29T12:29:58Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Two copies of a person's details stayed in Marzigo for good, even after the contact was deleted. The daily cleanup now empties both after 30 days (D1424).

- **Finished timed jobs:** the stored arguments (message, addresses, contact ids) go 30 days after the job was done, failed or cancelled. The job stays with its tool, times, price and result.
- **Approved single emails and social replies:** the address, subject and text leave the stored preview 30 days after the ask, by the same rule as D1422 (PR 897).
- **Covered tools:** `outreach.*`, `contacts.*`, `email.send` and `social.reply`, from one list.
- **Not touched:** jobs that can still run, jobs whose outcome is unknown, posts, watches, and every other job and approval.
- **Key change:** the job's signature goes in the same write, so moving to a new signing key skips a cleaned job.
- **Contact delete:** the list shown before the yes now says how long a timed send keeps these details.

No migration: the existing `(status, updated_at)` index fits.

## Before the release

The first daily runs in production empty every older ended job and approval of these tools, up to 10,000 of each a day. It cannot be undone.

## How to test

CI runs the new tests:

- `packages/core/test/schedule.test.ts`: a done, a failed and a cancelled job are emptied; waiting, queued, running, unknown and paused jobs, a newer job, a post, a watch and other tools are unchanged; more rows than one round holds; the daily housekeeping calls it.
- `packages/core/test/rekey.test.ts`: a key change skips a cleaned job, and the key report no longer names its old key.
- `packages/core/test/approvals/people.test.ts`: what goes and stays for a single email and a social reply, also inside a timed job.
- The email, social inbox and contacts tests in `apps/app/test/`: the previews the tools really build hold nobody after 30 days, and the delete list says so.

## Screenshots

None: no screen changed.

## Follow-ups

- Comment moderation, review replies, calendar, Slack and Drive sharing and the direct vendor calls can still name a person for good, in their previews and timed jobs.
- A cancelled watch on contacts keeps its arguments and last summary.
- The privacy text (PR 883) can now name one limit: 30 days.

## Spec questions

None open. Decided on 2026-12-29: THECMO-363 (not merged) shows a clinic a privacy warning that quotes words of the reply. On a social reply those words leave the approval after 30 days with the rest of the text, as this change already does. The usage log still shows that the warning was accepted. THECMO-363 needs to say this in its decision file, and take a new decision number, because `main` already has D1421.

<!-- engineering-memory:change-description:end -->
