<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FIRST-REPORT-CARD",
  "title": "Hide the first report card once the Library has moved on",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "home/first-report-card",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/first-report-card",
  "claimId": "6d66f988-c3b0-45b4-9cb6-b11a4ac5d95e",
  "startedAt": "2026-12-02T19:42:47.6305564+05:00",
  "updatedAt": "2026-12-02T14:58:18Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 535, 537, 555 are video skills, website edits and WordPress connect; none touch the first report",
  "changeRequest": {
    "provider": "github",
    "id": "556",
    "url": "https://github.com/marzigo/marzigo/pull/556",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "home/first-report-card",
    "title": "Home: hide the first report card once the Library has newer items",
    "updatedAt": "2026-12-02T14:58:18Z",
    "mergedAt": null,
    "closedAt": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Getting started showed "Your first report is ready" forever. Home now hides the card once the Library holds another live item made after the first report run started (a report, page, document or upload).
- A "did not finish" card hides the same way. A report that is still being made keeps its card.
- New `firstReportOnHome` in `packages/core/src/first-report/service.ts`; the Home checklist route uses it.
- The AI start brief still uses `firstReportState`, so the AI still knows where the first report is.
- Decision logged as D857.

## How to test
- `pnpm test --filter @cmo/core` covers the new cases in `test/first-report/first-report.test.ts`: an older item keeps the card, a newer item hides it, a deleted newer item does not count, a failed card hides, a running card stays.
- By hand: a business with a finished first report and a newer Library item shows no first report card on Getting started.

## Screenshots
Taken locally with a test business (Juniper Street Bakery): a finished first report plus a newer page and document in the Library.
- Before: the card shows above the steps.
- After: the card is gone and the steps start at the top.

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
