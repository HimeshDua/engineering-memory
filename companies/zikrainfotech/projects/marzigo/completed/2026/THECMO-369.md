<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-369",
  "title": "Show every place Marzigo is connected",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-369-where-you-use-marzigo",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-369",
  "claimId": "cb519120-cbdb-4ce1-a7cc-3e68f85f7d8b",
  "startedAt": "2026-12-30T19:58:32.4859300+05:00",
  "updatedAt": "2026-12-30T17:16:58Z",
  "completedAt": "2026-12-30T17:16:58Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only. THECMO-364 stored the last used date and this reuses it; PR 927 (THECMO-361) changes connection billing and account pages, whose files this task avoids. No other task builds the AI app list on the Connections page.",
  "changeRequest": {
    "provider": "github",
    "id": "930",
    "url": "https://github.com/marzigo/marzigo/pull/930",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-369-where-you-use-marzigo",
    "title": "THECMO-369: Show every place Marzigo is used on the AI apps page",
    "updatedAt": "2026-12-30T17:17:01Z",
    "mergedAt": "2026-12-30T17:16:58Z",
    "closedAt": "2026-12-30T17:16:58Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-369: Show every place Marzigo is connected

## Summary
<!-- engineering-memory:summary:start -->
The AI apps page (before: Connect your AI) shows which AI apps and API keys use Marzigo, and tells owners and admins who on the team uses them and when each was last used in this business.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Connections page did not say which AI apps use Marzigo, so an owner could not see who on the team uses it or when. Asked by Sami, point 12 of the product fixes, 28 December 2026.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not a bug. The list of AI apps lived only on Connect your AI and showed one person their own; nothing read the last use dates by business.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1458: owners and admins see person, app and last use in this business only, with no Disconnect; an app never used here is not listed, because a connection works in every business of its person.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Connections shows Where you use Marzigo: own AI apps, the team list for owners and admins, API keys in use, and a button to add an AI app.
2. GET /api/ai-apps/team reads one business, checks the role, and drops people who left and connections that ended.
3. A refused team read replaces saved rows, so a former admin does not keep them; removing a person refreshes the team list and the keys.
4. The card is on the AI apps page (/connect), in place of its list of connected AIs, and Connections is unchanged. The page was renamed from Connect your AI; the setup step keeps that name.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/auth/ai-app-use.ts, apps/app/src/account/routes.ts, apps/app/src/connector/grants.ts, apps/app/src/auth/view-policy.ts
- apps/web/src/pages/where-you-use.tsx, ai-app-list.tsx (shared with Connect your AI), connections.tsx, connections-home.tsx, lib/queries/reads.ts, settings/remove-person.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Two independent Codex reads (deep, read-only): five findings, then one gap in a fix; all fixed. The last fix and the phone spacing were not read again.
- GitHub check job (typecheck, lint, tests, build) green on 9c4ed17f0. Card looked at on the Preview build with made-up data, 375 px and computer, light and dark.
- GitHub check job, Preview, MCP Inspector and e2e all green on ba5f8ba2d. No tests were run on the laptop. A third Codex read (focused) covered the move to AI apps.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T19:58:32.4859300+05:00 — Task claimed.
- 2026-12-30T19:58:35.0996497+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T19:59:19.9073005+05:00 — Planning, no code yet. Asked by Sami (point 12 of the product fixes, 28 December 2026). The plan is with Himesh for a yes.
- 2026-12-30T20:12:08.7639476+05:00 — Built locally: Where you use Marzigo card, team list route limited to one business, shared AI app list, tests and notes (D1458). Not pushed.,Independent Codex review (deep, read-only) found five real issues: a type error, cached team rows after a role change, a row limit before the live check, stale reads after removing a person, release note wording. All fixed.,No tests, typecheck or lint have run; they run in GitHub CI after the push.
- 2026-12-30T20:45:50.4528532+05:00 — Himesh asked for the merge once every check is green. Owed: before and after pictures of Connections. Not released.
- 2026-12-30T21:18:22.3095961+05:00 — The first full browser run failed on the new member test only (281 passed). The stand-in AI app list of the owner test also answered the member, because the test tool re-applies it after clearState. The app was right: the list is kept in memory per person and the server refused the member the team list with 403. The test now removes its stand-ins.
- 2026-12-30T21:43:53.9806692+05:00 — The owner reviewed the design: the card moved from Connections to the Connect your AI page, which is now called AI apps. A third independent review of the move found one formatting problem, fixed.
- 2026-12-30T17:16:58Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The page "Connect your AI" is now called **AI apps** (same address, `/app/connect`). Its list of connected AIs is replaced by a card, "Where you use Marzigo" (point 12 of Sami's product fixes, D1458):

- **Your AI apps:** each app, last used, and Disconnect.
- **Your team's AI apps**, for owners and admins: person, app and last used in this business. No Disconnect, because a connection works in every business its person belongs to. A line links to Team, where a person can be removed.
- **API keys:** how many are in use and the latest use, with a link to their page.
- **Add an AI app** goes to the setup card on the same page.

Connections is as it was. "Connect your AI" stays the name of the setup step and of its buttons. The help articles use the new page name.

New route: `GET /api/ai-apps/team`.

- It checks the session's own membership and role: members get 403, people outside the business get 404.
- It reads uses in this business only, so an app never used here is not listed.
- It drops people who left and connections that ended.
- Staff who view a business cannot read it.

It uses the last used dates from THECMO-364. No migration.

## How to test

1. As an owner with a teammate who used Marzigo from an AI app in this business, open AI apps. The teammate, app and date show under "Your team's AI apps".
2. As a member, open AI apps. Only your own apps show.
3. Remove the teammate in Team. Their row goes.

Tests: `apps/app/test/auth/ai-app-grants.test.ts`, `apps/web/src/pages/where-you-use.test.tsx`, `apps/web/src/pages/connect-ai.test.tsx`, `tests/connector/where-you-use.e2e.ts` (375 and 1440 px, light and dark, keyboard, axe), `tests/home/home.e2e.ts`.

## Checks so far

Three independent read-only reviews: two of the card and its route, one of the move to this page. What they found is fixed, except one label the last one preferred the old way.

## Screenshots

Owed: one before and one after picture of the AI apps page.

## Follow-ups

Part 2 of THECMO-369: the new list design, with the device and place an app was connected from.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
