<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-366",
  "title": "Remove the automatic first report",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-366-first-report-off",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-366",
  "claimId": "c0ddf6e6-f8ce-4c9e-9dcd-876c42fea666",
  "startedAt": "2026-12-29T22:11:23.7569864+05:00",
  "updatedAt": "2026-12-29T22:29:55.9936860+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "The four old first report PRs (447, 448, 454, 556) are merged. Open PR 883 does not mention the first report. PR 918 only shares apps/app/wrangler.jsonc, a small merge.",
  "changeRequest": {
    "provider": "github",
    "id": "919",
    "url": "https://github.com/marzigo/marzigo/pull/919",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-366-first-report-off",
    "title": "THECMO-366: turn the automatic first report off",
    "updatedAt": "2026-12-29T17:24:00Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-366: Remove the automatic first report

## Summary
<!-- engineering-memory:summary:start -->
New businesses no longer get an automatic free report; a report is made only when someone asks in their AI app and it uses their credits.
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
- 2026-12-29T22:11:23.7569864+05:00 — Task claimed.
- 2026-12-29T22:11:25.2426190+05:00 — Serves goal G3: Improve the first business setup flow: a new owner's first chat finishes one real job
- 2026-12-29T22:21:04.5053783+05:00 — Part 1 committed locally as 914b9096e: switch off on staging and production, running reports still finish, free report promise removed from the med spa page and the first day help page.,Plan agreed with Himesh: two PRs. Part 2 removes the code after part 1 is live in production, no first_report row is running and the queue is empty.,No tests, typecheck or lint run locally; they run in GitHub CI.
- 2026-12-29T22:29:55.9936860+05:00 — Draft PR 919 opened. Independent Claude review: no blocking finding; the switch test now checks each Worker in its own suite (fcae72ffd).,Himesh approved the merge of PR 919 once every check is green on the head, Preview and e2e included. Merge PR 919 before PR 921 (THECMO-354) when both are green, since both edit med-spas.ts.,Handoff: part 2 removes the code under a new task record. It waits until part 1 is live in production, no first_report row is running and the first report queue is empty. The first_report table stays. A release, any production change and deleting the four Cloudflare queues each need a new yes from Himesh.,Owed: before and after screenshots of /help/first-day for the weekly demo.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

New businesses no longer get a report by themselves (THECMO-366, decided by Sami, D1448). A report is made only when someone asks in their AI app, and it uses their credits, which include the $5 they start with.

- `FIRST_REPORT_ENABLED` is "false" for staging and production, in cmo-app and cmo-jobs.
- The switch now stops new reports only. A report already running still finishes and is saved to the Library. One still open after 4 hours, with no run holding it, is closed as failed and its held money is released.
- `/for/med-spas` and `/help/first-day` no longer promise a free report.
- The runbook for moved businesses no longer says that taking off a mark starts a free report.

This is part 1 of 2. Part 2 removes the code.

## How to test

- CI: `apps/jobs/test/first-report.test.ts` and `apps/app/test/tools/first-report.test.ts` check that the switch is off everywhere, that no new business is queued, and that a running report still finishes with nothing held.
- On staging: make a new business and save its website. No report card shows on Getting started and no report lands in the Library.
- Then ask "Run my Marzigo marketing audit." in an AI app. The audit is saved in the Library and its searches are charged to the wallet.

## Checks

- Not run on the laptop: tests, typecheck and lint. They run in CI here.
- One independent read-only review: no blocking finding. One small test fix came from it.

## Screenshots

Text changes only. A before and after of `/help/first-day` is still to come.

## Follow-ups

- Part 2 merges only after this is live in production, no `first_report` row is `running` and the first report queue is empty. The table stays.
- A report message already in the queue at deploy time may still start one last report. It finishes normally.

## Merge note

PR 918 also changes `apps/app/wrangler.jsonc`, so one of the two may need a small merge.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801157040&installation_model_id=444514&pr_number=919&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F919&variant=show_it_working&signature=92ab44d2697acd4d0a4d0069e6a90731c3f22082825dc9626b2117a3e00b0067"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/919?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
