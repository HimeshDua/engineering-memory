<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-389-WAIT",
  "title": "Midjourney jobs wait longer for slow pictures",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-389-midjourney-wait",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-389-midjourney-v9",
  "claimId": "0c71af21-eaa2-4ec8-aac0-d5706ce3d2bd",
  "startedAt": "2027-01-01T19:57:08.2738392+05:00",
  "updatedAt": "2027-01-01T20:21:35.1057227+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part 1 (THECMO-389) is merged; THECMO-389-CHANGE builds new actions. This task only changes how long a Midjourney job waits, and that session was asked to leave the wait code alone.",
  "changeRequest": {
    "provider": "github",
    "id": "977",
    "url": "https://github.com/marzigo/marzigo/pull/977",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-389-midjourney-wait",
    "title": "Wait longer for slow Midjourney pictures (THECMO-389)",
    "updatedAt": "2027-01-01T15:06:24Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-389-WAIT: Midjourney jobs wait longer for slow pictures

## Summary
<!-- engineering-memory:summary:start -->
A slow Midjourney picture now arrives: Marzigo waits up to 15 minutes, where it gave up after 170 seconds, and never buys the same set twice.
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T19:57:08.2738392+05:00 — Task claimed.
- 2027-01-01T19:57:09.5378270+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T19:57:27.0210562+05:00 — Task rebound: This session works in its own existing worktree.
- 2027-01-01T20:02:46.1594918+05:00 — Root cause: one job step sent the Midjourney request and waited 170 s, and the task id was saved only after the pictures arrived.,Built (D1530): a send step keeps the task id, then wait steps read it in rounds for up to 15 minutes. Other picture models are unchanged, except that an identical call answers same_run for 40 minutes.
- 2027-01-01T20:06:37.4513514+05:00 — Independent review (Opus high, read-only; Codex had no quota) found one type error and two small gaps: the same_run window was too short for a job that starts late, and a task sent while its job ended was not logged. All fixed before the push. No path charges an owner twice.,Draft PR 977 opened; its checks run on GitHub.
- 2027-01-01T20:21:35.1057227+05:00 — Draft PR 977: the GitHub check job (typecheck, lint, tests, build) passed on ab42a520d. Preview and e2e not run yet. Waiting for Himesh to approve ready and merge.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

Midjourney pictures that take long now arrive. Before, Marzigo gave up after 170 seconds and the owner got nothing. Now it waits up to 15 minutes.

- Fast sets arrive just as fast, at the same price.
- If Midjourney is truly stuck, the owner hears it after about 15 minutes, and pays nothing.
- Asking again with the same words while a job runs never buys the pictures twice, for 70 minutes (was 10). This part covers every picture model.
- Midjourney is on in staging and off in production, so no customer sees this yet.

## Why

First real run on staging, 1 January 2027, 4 pictures each:

| Model | Time | Result |
|---|---|---|
| Midjourney 9 | 53 s | 4 pictures |
| Midjourney 9, HD | 74 s | 4 pictures |
| Midjourney 9, HD with thinking | 85 s | 4 pictures |
| Midjourney 8.2, HD | over 170 s | none, nothing charged |

## How it works

1. One job step sends the request and saves Midjourney's task number at once.
2. The next steps only read that task, in rounds, until the pictures are ready or 15 minutes have passed.
3. A round that breaks halfway runs again at no cost. Before, a step that ran twice could buy a second set.

Other picture models keep their own step and their 170 seconds. The decision is D1530.

## How to test

- Automated tests cover a set that takes 4 minutes, a stuck one, a restart, two runs at once, and a record that cannot be written.
- After the merge, on staging: ask for 4 pictures with Midjourney 8.2 in HD. They should land in the Library. Note the time and the charge.

## Screenshots

None: no screen changed.

## Follow-ups

- One paid staging run of Midjourney 8.2 in HD, to learn its real time and bill (about $0.064).
- Changing a Midjourney picture (part 2 of THECMO-389) is in its own branch.

## Open questions

- None for this change. Production stays off until the owner says yes.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801407984&installation_model_id=444514&pr_number=977&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F977&variant=show_it_working&signature=41fb5a7697b12d96ed31df0ea08e6520cdb512657f61a75bc936d1f6f298f1ec"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/977?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
