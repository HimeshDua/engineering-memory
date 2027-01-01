<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WEEKLY-REPORT",
  "title": "The weekly report sends itself",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/weekly-report",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/weekly-report",
  "claimId": "6b3d7c39-c169-47a0-8ef3-523bce34f67e",
  "startedAt": "2027-01-01T15:52:16.7388620+05:00",
  "updatedAt": "2027-01-01T13:59:50Z",
  "completedAt": "2027-01-01T13:59:50Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "One part of the comments and messages plan; each part has its own files and branch",
  "changeRequest": {
    "provider": "github",
    "id": "965",
    "url": "https://github.com/marzigo/marzigo/pull/965",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/weekly-report",
    "title": "Send owners a short report every Monday",
    "updatedAt": "2027-01-01T13:59:52Z",
    "mergedAt": "2027-01-01T13:59:50Z",
    "closedAt": "2027-01-01T13:59:50Z"
  }
}
engineering-memory:metadata:end -->

# WEEKLY-REPORT: The weekly report sends itself

## Summary
<!-- engineering-memory:summary:start -->
Every Monday owners get one short email with what Marzigo did for them and what needs them now. Off until it is turned on. Part of the comments and messages plan that Sami's request started; Himesh chose to build it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Owners do not open Marzigo each week, so they do not see what it did or what waits for them.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
A weekly report existed only when the owner asked their AI for it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1486: free, no outside calls, 8:00 on Monday in the business's own time zone, and a quiet week is told once.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The weekly email, with the switch owner.weekly_report.
2. Live with the release: a retried post that went out now counts as posted.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core reporting and alerts, apps/jobs, migration 0120 (one index).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, its findings fixed, then a recheck.
- The reviewers' and builders' own scripts ran the real modules. Formatter, generators and bundles are clean. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 965.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:52:16.7388620+05:00 — Task claimed.
- 2027-01-01T15:52:18.2123996+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:31:37.7751305+05:00 — Before it goes on: our own business first, two Mondays read by a person.
- 2027-01-01T18:59:44.1292630+05:00 — 2027-01-01: every check of PR 965 is green on b6af53ea8 (check, Preview, MCP Inspector, e2e). Merged into main, switched off, not released.
- 2027-01-01T13:59:50Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Every Monday at 8:00, owners and admins get one short email: what Marzigo did for them last week, and what needs them now. It sits on top of #964.

**It is off.** Nobody gets it and no page shows it until a person turns on `owner.weekly_report`, for one business or for everyone.

## What the email says
> **5 new leads last week for Larkspur Wellness Clinic**
>
> That is 2 more than the week before.
> 4 posts went out, 1 fewer than the week before.
> 12 automatic answers went out, 3 more than the week before.
> You spent $6.40 in credits. You have $18.20 left.
>
> **Do this next**
> Make sure the 3 leads still marked new got an answer. The newest is Ana Ruiz.
> Sign in to Instagram again. Marzigo cannot use it until you do.

## What changed for people now
One fix is live with the release: a post that failed and then went out everywhere on a retry now counts as posted. Before, it stayed in the list of failed posts.

## How it works (D1486)
- It is free and calls no outside service. It counts only what Marzigo's own database holds.
- 8:00 is in the business's own time zone. A business that saved none gets New York time.
- Nobody gets it twice. It is tried again only when the mail service said it was too busy.
- A quiet week is told once. After that there is no email until something happens.
- The newest lead is named only when the business allows lead details in emails. A name that holds a web address is left out.
- Each person can stop their own copy in Your profile. An owner or admin can turn it off for everyone through their AI.

## How to test
Unit tests cover the words, the time zones, two runs at the same time, mail errors and people who lost their role. No screenshots: no screen shows it while it is off. One migration, 0120: a small index.

## Before it goes on
Turn it on for our own business first, and read two Mondays.

## Follow-ups
- One email for a person who has several businesses. Today they would get one for each.
- The number of people who wait for an answer. It joins when that part merges.
- A post that failed everywhere and then went out on only some networks still says failed.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/965?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
