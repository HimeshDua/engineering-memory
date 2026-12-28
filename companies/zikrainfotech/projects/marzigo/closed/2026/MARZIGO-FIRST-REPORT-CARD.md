<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FIRST-REPORT-CARD",
  "title": "Hide the first report card once the Library has moved on",
  "status": "superseded",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "home/first-report-card",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/first-report-card",
  "claimId": "6d66f988-c3b0-45b4-9cb6-b11a4ac5d95e",
  "startedAt": "2026-12-02T19:42:47.6305564+05:00",
  "updatedAt": "2026-12-28T23:19:52.5242967+05:00",
  "completedAt": "2026-12-02T20:25:56.0856954+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 535, 537, 555 are video skills, website edits and WordPress connect; none touch the first report",
  "changeRequest": {
    "provider": "github",
    "id": "556",
    "url": "https://github.com/marzigo/marzigo/pull/556",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "home/first-report-card",
    "title": "Home: hide the first report card once the Library has newer items",
    "updatedAt": "2026-12-03T11:57:01Z",
    "mergedAt": "2026-12-03T11:41:33Z",
    "closedAt": "2026-12-03T11:41:34Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-FIRST-REPORT-CARD: Hide the first report card once the Library has moved on

## Summary
<!-- engineering-memory:summary:start -->
Getting started stops showing the first report card once the Library holds newer items.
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
- 2026-12-02T19:42:47.6305564+05:00 — Task claimed.
- 2026-12-02T19:46:32.5736532+05:00 — Root cause: firstReportState returned ready for as long as the report item lived, so the Home card never went away.,Fix: firstReportOnHome hides ready and failed cards once another live Library item exists made after the run started; start brief unchanged (D857).,Checks: core first-report and review tests (76 pass), app first-report route tests (17 pass), core and app typecheck, Biome on changed files.,Committed 75887bb6 on home/first-report-card; not pushed, no PR.,Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\MARZIGO-FIRST-REPORT-CARD-before.png
- 2026-12-02T19:58:22.1633461+05:00 — Reviewer agent found no correctness gaps.,Before and after shots taken locally with seeded test data on Juniper Street Bakery; seeds removed, main checkout restored.,After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\MARZIGO-FIRST-REPORT-CARD-after.png,Draft PR 556 opened.
- 2026-12-02T20:17:34.6826393+05:00 — Codex gpt-6.2-astra xhigh review pass 1 found 3 real P3 issues (stale run hiding its own card, two-read race, weak e2e step); fixed with one SQL statement for done or failed rows and an API check in e2e.,Codex gpt-6.2-astra xhigh review pass 2 found 1 real P2 (unlinked item of a run the sweep closed as failed); fixed by counting only items made after finished_at, mutation-checked.,Checks: core first-report tests 76 pass, app route tests 17 pass, core and app typecheck, Biome, local e2e tests/home/first-report.e2e.ts 3 pass.,Screenshots added to the PR body from branch pr-assets/556; PR 556 pushed at 334dccd3 and ready for review.
- 2026-12-02T20:25:56.0856954+05:00 — Task closed as superseded: Renamed to THECMO-188 (the real ticket)
- 2026-12-28T23:19:52.5242967+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Getting started showed "Your first report is ready" forever. Home now hides the card once the Library holds another live item made after the first report run ended (a report, page, document or upload).
- A "did not finish" card hides the same way. A report that is still being made keeps its card, and an item the run saved itself never counts, linked or not.
- The report's state and the newer items are read in one SQL statement, so a delete between two reads cannot show a dead card.
- New `firstReportOnHome` in `packages/core/src/first-report/service.ts`; the Home checklist route uses it.
- The AI start brief still uses `firstReportState`, so the AI still knows where the first report is.
- Decision logged as D857.

## How to test
- `pnpm test --filter @cmo/core` covers the new cases in `test/first-report/first-report.test.ts`: an older item keeps the card, a newer item hides it, a deleted newer item does not count, an item made during the run does not count, a failed card hides, a running card stays, and a run closed as failed with an unlinked item keeps its card.
- `pnpm exec e2e run tests/home/first-report.e2e.ts` (local run): the ready-card test now ends by adding a newer Library page and checks the card is gone.
- By hand: a business with a finished first report and a newer Library item shows no first report card on Getting started.

## Review
- Two read-only reviews by Codex `gpt-6.2-astra` at xhigh. Pass 1 found 3 small issues (a slow run could hide its own card, a race between two reads, an e2e step that could pass on a failed load). Pass 2 found 1 more (an unlinked item from a failed run). All 4 are fixed, each with a test.

## Screenshots
Taken locally with a test business (Juniper Street Bakery): a finished first report plus a newer page and document in the Library.

| Before: the card shows above the steps | After: the card is gone and the steps start at the top |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/pr-assets/556/first-report-card-before.png?raw=true" width="420" alt="Getting started with the first report card"> | <img src="https://github.com/marzigo/marzigo/blob/pr-assets/556/first-report-card-after.png?raw=true" width="420" alt="Getting started without the first report card"> |

## Follow-ups
- The start brief still tells the AI to "offer to go deeper" on the first report weeks later. It could use the same rule.

## Spec questions
- Should any newer Library item hide the card (as built), or only a newer report?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798815498&installation_model_id=444514&pr_number=556&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F556&variant=prove_it_works&signature=731794a9f3d6e1dc2f31f637b78d5702ae080c45514e0ebf14ef25102ef32902"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/556?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
