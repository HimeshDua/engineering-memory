<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-364-PART-2",
  "title": "Last used date for AI apps and emails about unused ones",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-364-last-used",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-364-part-2",
  "claimId": "dfad44dd-5b11-4319-af7a-aff14bfc9866",
  "startedAt": "2026-12-29T23:14:42.0909822+05:00",
  "updatedAt": "2026-12-30T11:28:04Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Part 2 of THECMO-364 after PR 922 merged. PR 870 is the failed calls summary and THECMO-383 is a separate ticket; neither records last use of an AI app connection or emails about it.",
  "changeRequest": {
    "provider": "github",
    "id": "924",
    "url": "https://github.com/marzigo/marzigo/pull/924",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-364-last-used",
    "title": "THECMO-364: show when each AI app was last used, and email about unused ones",
    "updatedAt": "2026-12-30T11:28:04Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-364-PART-2: Last used date for AI apps and emails about unused ones

## Summary
<!-- engineering-memory:summary:start -->
People see when each AI app last used Marzigo, and get one email when an app was not used for 60 days and one 14 days before an unused connection ends.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Connections now live a year (part 1), so a person could not see which AI app they still use, and unused ones stayed without a word.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo kept no last used date per connection: the usage log names the app but not the connection.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1453: the usage consumer writes the last tool call per connection and business at most once a UTC day; a daily job emails the person who connected the app after 60 days without use and 14 days before the end.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Last used date on both lists of connected AIs.
2. Daily job in cmo-app, asked for by cmo-jobs at 14:11 UTC; one email for all of a person's unused apps.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/auth/ai-app-use.ts, packages/core/src/notify, packages/core/src/usage/message.ts, migration 0112
- apps/app/src/connector/unused.ts, apps/jobs/src/unused-ai-apps.ts, apps/jobs/src/usage.ts
- apps/web connect-ai and getting-started pages
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent security review (Opus, high) in two passes: one low finding fixed (an idle connection next to a used one was marked as told with no email); final verdict: nothing blocks the merge.
- No tests, typecheck or lint ran locally; they run in GitHub CI on PR 924.
- CI on 2319dcbee, tested with main at c7fee49be: typecheck, lint, tests and build, Preview, MCP Inspector and e2e (286 passed, 29 skipped) all green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T23:14:42.0909822+05:00 — Task claimed.
- 2026-12-29T23:14:43.4534301+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T16:30:13.0786977+05:00 — Part 2 done in PR 924, merge follows; not released. Real emails start with the release, which needs a yes from Himesh. Owed: a before and an after screenshot of Connect your AI, and one check on staging that a real call shows Last used.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

People can now see when each AI app last used Marzigo, and they hear about one they stopped using. This is part 2 of THECMO-364. Part 1 (#922) made connections last a year.

- **Last used date (D1453):** "Your connected AIs" shows "Last used Oct 3, 2026" in place of the connected date. It counts tool calls, never a renewal of the sign-in. With no known use, the row still says "Connected".
- **Cheap to keep:** the usage consumer writes the date, at most once a day per connection and business. A tool call never waits for it.
- **Email after 60 days without use:** "Claude has not used Marzigo since October 3, 2026. If you still want it, you do not need to do anything. If not, you can disconnect it."
- **Last email 14 days before an unused connection ends:** it names the day and says how to keep the app.
- **Who gets it:** only the person who connected the app. All their unused apps go in one email, once. Using the app starts the count again. The same app connected twice sends nothing while either one is in use.
- An app connected before this release counts from the first daily run, so nobody is told too early.

The two lengths are `AI_APP_UNUSED_DAYS` and `AI_APP_ENDING_DAYS` in `packages/core/src/auth/ai-app-use.ts`.

**Migration:** `0112_ai_app_use.sql` adds two tables. Nothing existing changes.

## Before the release

Real emails start with the release. The first 60 day email can go out 60 days after it.

## How to test

1. On staging, run any tool from Claude, then open Connect your AI. The row says "Last used" with today's date.
2. The 60 days, the new count after a use, and the last email run in `apps/app/test/connector/unused.test.ts`. The run gets its date from the test.

Previews have no usage consumer, so the e2e test sets the dates itself. It saves the screenshot `connected-ais-last-used`.

An independent security review ran on this change and its fixes. Tests, types and lint ran in CI only.

## Follow-ups

- `plan/architecture/auth.md` still says 30 days. The plan is not edited during a card.
- THECMO-369 can read the last use per business from `ai_app_use`.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801160787&installation_model_id=444514&pr_number=924&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F924&variant=prove_it_works&signature=2a28348540b393fb14e282f9603e8d95b97c7dac9ef9a2afe984c7867989715c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/924?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
