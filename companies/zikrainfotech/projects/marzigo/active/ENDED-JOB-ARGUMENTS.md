<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ENDED-JOB-ARGUMENTS",
  "title": "Ended timed jobs and single sends lose the person's details after 30 days",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/ended-job-arguments",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/priceless-lalande-90d67a",
  "claimId": "8d5c1cea-9a60-4878-86db-a9b84de0464a",
  "startedAt": "2026-12-29T14:40:44.0183446+05:00",
  "updatedAt": "2026-12-29T15:07:58.0718141+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of PR 897 (D1422), merged. Open PRs 883, 870, 537, 599 and 884 were checked by file with gh and none touch core schedule, approvals, email or tools/contacts.ts. THECMO-363 adds a warning in approvals/gate.ts and zernio-inbox.ts, files this task does not edit.",
  "changeRequest": {
    "provider": "github",
    "id": "898",
    "url": "https://github.com/marzigo/marzigo/pull/898",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/ended-job-arguments",
    "title": "Finished timed sends and single replies no longer keep people's details",
    "updatedAt": "2026-12-29T09:50:54Z",
    "mergedAt": null,
    "closedAt": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:40:44.0183446+05:00 — Task claimed.
- 2026-12-29T14:40:45.3782978+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T14:42:23.1706715+05:00 — Task rebound: Work happens in the session's own worktree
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

THECMO-363 (not merged) plans to keep the exact words of a clinic's privacy warning on the approval for good. On a social reply this change removes them after 30 days with the rest of the text. Is that right?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801129853&installation_model_id=444514&pr_number=898&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F898&variant=prove_it_works&signature=ac1ba36ebc6af9ffb56012ae75c627add143ee91cc596f151fcac407f2277d13"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/898?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
