<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-188",
  "title": "Report filtering",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "home/first-report-card",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/first-report-card",
  "claimId": "d2492c84-5f16-4d84-b572-86cb7d2ffd62",
  "startedAt": "2026-12-02T20:26:19.5913913+05:00",
  "updatedAt": "2026-12-02T23:06:34.7394986+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "MARZIGO-FIRST-REPORT-CARD is this same work under a placeholder id, superseded by THECMO-188; PR 555 is the WordPress connect fix",
  "changeRequest": {
    "provider": "github",
    "id": "556",
    "url": "https://github.com/marzigo/marzigo/pull/556",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "home/first-report-card",
    "title": "Home: hide the first report card once the Library has newer items",
    "updatedAt": "2026-12-02T16:01:47Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-188: Report filtering

## Summary
<!-- engineering-memory:summary:start -->
Getting started stops showing "Your first report is ready" once the Library holds newer items, so owners no longer see a stale card.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Getting started card "Your first report is ready" stayed forever, even after the business had more items in its Library.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
firstReportState returned ready for as long as the report item lived, and the Home checklist route showed it with no other condition.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D857: hide ready and failed cards once the Library holds another live item of any kind made after the run ended; a running report keeps its card.
- Only Home changes (firstReportOnHome); the AI start brief keeps firstReportState so the AI still finds the report.
- State and newer items are read in one SQL statement, checked only for stored done or failed rows.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. firstReportOnHome in packages/core/src/first-report/service.ts, used by GET /api/home/checklist.
2. 2. Review fix: one statement, done or failed rows only, so a slow run never hides its own card and deletes cannot show a dead card.
3. 3. Review fix: count only items made after finished_at, so a failed run unlinked item never hides the card.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Getting started first report card (apps/web reads /api/home/checklist firstReport).
- packages/core/src/first-report/service.ts, index.ts; apps/app/src/home/routes.ts; docs/decisions.md D857.
- Tests: packages/core/test/first-report/first-report.test.ts, tests/home/first-report.e2e.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Core first-report and review Vitest: 76 pass; app first-report route tests: 17 pass.
- Core and app typecheck, Biome on changed files: pass.
- Local e2e tests/home/first-report.e2e.ts: 3 pass (fix applied to dev stack for the run, then reverted).
- Mutation check: old rule makes the new unit test fail.
- Sonnet reviewer: no gaps. Codex gpt-6.2-astra xhigh pass 1: 3 real P3 fixed. Pass 2: 1 real P2 fixed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-02T20:26:19.5913913+05:00 — Task claimed.
- 2026-12-02T20:27:18.9144858+05:00 — Renamed from placeholder MARZIGO-FIRST-REPORT-CARD (closed as superseded).
- 2026-12-02T20:27:21.4222881+05:00 — Before screenshot (deployed, real data): C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\THECMO-188-before.png
- 2026-12-02T20:27:23.6825753+05:00 — Before screenshot (local test business): C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\THECMO-188-before-2.png
- 2026-12-02T20:27:26.2601973+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\THECMO-188-after.png
- 2026-12-02T20:27:28.8370157+05:00 — PR 556 ready for review at 334dccd3 with screenshots in the body (branch pr-assets/556); CI watcher running.
- 2026-12-02T21:07:24.8349225+05:00 — Merged origin/main (decisions.md D856 and D857 conflict kept both); CI green on 5f399d67 (check, Preview, MCP Inspector, e2e); PR mergeable and clean, not merged.
- 2026-12-02T23:06:34.7394986+05:00 — Live status 2026-12-02: PR 556 open, checks green, waiting for review.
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
