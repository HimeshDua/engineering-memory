<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-369",
  "title": "Show every place Marzigo is connected",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-369-where-you-use-marzigo",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-369",
  "claimId": "cb519120-cbdb-4ce1-a7cc-3e68f85f7d8b",
  "startedAt": "2026-12-30T19:58:32.4859300+05:00",
  "updatedAt": "2026-12-30T15:15:22Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only. THECMO-364 stored the last used date and this reuses it; PR 927 (THECMO-361) changes connection billing and account pages, whose files this task avoids. No other task builds the AI app list on the Connections page.",
  "changeRequest": {
    "provider": "github",
    "id": "930",
    "url": "https://github.com/marzigo/marzigo/pull/930",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-369-where-you-use-marzigo",
    "title": "THECMO-369: Show every place Marzigo is used on Connections",
    "updatedAt": "2026-12-30T15:15:22Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-369: Show every place Marzigo is connected

## Summary
<!-- engineering-memory:summary:start -->
Owners see on Connections which AI apps and API keys use Marzigo, who on the team uses them and when each was last used in this business.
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
- 2026-12-30T19:58:32.4859300+05:00 — Task claimed.
- 2026-12-30T19:58:35.0996497+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T19:59:19.9073005+05:00 — Planning, no code yet. Asked by Sami (point 12 of the product fixes, 28 December 2026). The plan is with Himesh for a yes.
- 2026-12-30T20:12:08.7639476+05:00 — Built locally: Where you use Marzigo card, team list route limited to one business, shared AI app list, tests and notes (D1458). Not pushed.,Independent Codex review (deep, read-only) found five real issues: a type error, cached team rows after a role change, a row limit before the live check, stale reads after removing a person, release note wording. All fixed.,No tests, typecheck or lint have run; they run in GitHub CI after the push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Connections has a new card above the apps, "Where you use Marzigo" (point 12 of Sami's product fixes, D1458):

- **Your AI apps:** the same list as Connect your AI, with last used and Disconnect. Both pages now share one component.
- **Your team's AI apps**, for owners and admins: person, app and last used in this business. No Disconnect, because a connection works in every business its person belongs to. A line links to Team, where a person can be removed.
- **API keys:** how many are in use and the latest use, with a link to their page.
- **Add an AI app** opens Connect your AI.

New route: `GET /api/ai-apps/team`.

- It checks the session's own membership and role: members get 403, people outside the business get 404.
- It reads uses in this business only, so an app never used here is not listed.
- It drops people who left and connections that ended.
- Staff who view a business cannot read it.

It uses the last used dates from THECMO-364. No migration.

## How to test

1. As an owner with a teammate who used Marzigo from an AI app in this business, open Connections. The teammate, app and date show under "Your team's AI apps".
2. As a member, open Connections. Only your own apps show.
3. Remove the teammate in Team. Their row goes.

Tests: `apps/app/test/auth/ai-app-grants.test.ts`, `apps/web/src/pages/where-you-use.test.tsx`, `tests/connections/where-you-use.e2e.ts` (375 and 1440 px, light and dark, keyboard, axe).

## Checks so far

One independent read-only review found five issues, all fixed. No tests, typecheck or lint ran on the laptop; this pull request's checks are the first run.

## Screenshots

To follow from the Preview.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801235721&installation_model_id=444514&pr_number=930&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F930&variant=prove_it_works&signature=56a93922fa34c61721d5470b2674f647403cf69005eaedf9283c2addd1678a61"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/930?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
