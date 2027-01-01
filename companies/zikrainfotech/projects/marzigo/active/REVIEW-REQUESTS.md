<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "REVIEW-REQUESTS",
  "title": "Ask for a review the day after a visit",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/review-requests",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/review-requests",
  "claimId": "e0a7db4e-3857-4097-82bc-bf90df6367e8",
  "startedAt": "2027-01-01T15:53:32.8151960+05:00",
  "updatedAt": "2027-01-01T12:29:08Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "One part of the comments and messages plan; each part has its own files and branch",
  "changeRequest": {
    "provider": "github",
    "id": "967",
    "url": "https://github.com/marzigo/marzigo/pull/967",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/review-requests",
    "title": "Ask yesterday's customers for a Google review",
    "updatedAt": "2027-01-01T12:29:08Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# REVIEW-REQUESTS: Ask for a review the day after a visit

## Summary
<!-- engineering-memory:summary:start -->
Customers from today can get one honest request for a Google review the next morning. Off until a lawyer has answered six questions. Part of the comments and messages plan that Sami's request started; Himesh chose to build it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Happy customers forget to leave a review, and owners forget to ask.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo had no tool that asks for reviews by email with one yes.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1494: the same neutral words for everyone, one ask in 90 days, a recorded yes outside the United States, and no visit named for a clinic.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The tool, its preview and its one yes, with the switch reviews.auto_ask.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core reviews and contacts, packages/catalog, contacts migration 0011_review_requests.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, its findings fixed, then a recheck.
- The reviewers' and builders' own scripts ran the real modules. Formatter, generators and bundles are clean. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 967.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:53:32.8151960+05:00 — Task claimed.
- 2027-01-01T15:53:34.3093345+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:32:25.0052214+05:00 — Before it goes on: the lawyer's answers and one real run on our own business. The six questions are in the PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The owner tells their AI who came in today. The next morning at 10:00, those people get one short email that asks for an honest Google review. It sits on top of #964.

**It is off**, and must stay off until a lawyer has answered the questions below. Nobody sees the tool until a person turns on `reviews.auto_ask`.

## How it works (D1494)
1. The owner names the people.
2. Marzigo shows every name and address, who is left out and why, the exact email, and the price.
3. One yes sends it the next morning. Nobody can be added after the yes, and the owner can still take a person off.

## What keeps it honest
- The words are Marzigo's, the same for everyone. The owner cannot offer a reward or ask only happy customers.
- The email says any honest review is welcome, good or bad.
- Nobody is asked twice in 90 days, not even after they were deleted and added again with the same address.
- A person outside the United States needs a recorded yes to marketing email.
- A clinic's email names no visit and asks people to leave out health details.

## Questions for a lawyer
1. Is this a marketing email, or a message about a visit?
2. Inside the United States, may we ask people who never said yes to email?
3. We treat a person with no country on record as being where the business is. Is that fine?
4. Can an email from a clinic reveal that somebody is a patient?
5. Is "reply stop" plus the address from the Google listing enough?
6. May we keep a scrambled form of the address for 90 days after the person is deleted, so we do not ask again?

## How to test
Unit, race and route tests cover the yes, the morning, consent, the 90 days, two lists at once, undo, and the switches. One migration in the contacts database, 0011.

Shared code that other tools use was compared before and after: 1,140 permission answers and 3,420 on and off answers. Only this tool differs.

## Before it goes on
- The lawyer's answers.
- One real run on our own business.

## Follow-ups
- A business that hides its address on Google cannot use it yet.
- A person with two addresses can be asked twice, if they are deleted and then added again with the other one.
- The skill `marzigo-review-requests` should use this tool once it is on.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801398547&installation_model_id=444514&pr_number=967&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F967&variant=show_it_working&signature=ae373cfeb3de067645c17cef38d09520b9f892db9fae31a5ae57316947465388"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/967?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
