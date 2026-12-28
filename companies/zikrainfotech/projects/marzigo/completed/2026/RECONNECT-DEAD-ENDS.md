<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RECONNECT-DEAD-ENDS",
  "title": "Every reconnect link reaches the account that needs it",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/reconnect-dead-ends",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/reconnect-dead-ends",
  "claimId": "bceb72d8-f237-406e-94b3-178f378eb352",
  "startedAt": "2026-12-28T20:45:22.2791440+05:00",
  "updatedAt": "2026-12-28T17:09:06Z",
  "completedAt": "2026-12-28T17:09:06Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 599, 870 and 883 share no file with this work: live evidence read and file lists compared by hand on 2026-12-28, before GitHub timed out on the claim itself. The matching branches are the merged work of PRs 887 to 889 that this follows up.",
  "changeRequest": {
    "provider": "github",
    "id": "890",
    "url": "https://github.com/marzigo/marzigo/pull/890",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/reconnect-dead-ends",
    "title": "Fix the dead ends when an account needs a new sign-in",
    "updatedAt": "2026-12-28T17:09:09Z",
    "mergedAt": "2026-12-28T17:09:06Z",
    "closedAt": "2026-12-28T17:09:06Z"
  }
}
engineering-memory:metadata:end -->

# RECONNECT-DEAD-ENDS: Every reconnect link reaches the account that needs it

## Summary
<!-- engineering-memory:summary:start -->
Every request to sign in again now opens the right account in the right business, so owners no longer land on a screen that refuses them, a reply with no link, or another business.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Four dead ends around connecting an account again: Reconnect on old Gmail, Google Calendar, Google Drive and Outlook accounts opened a screen that refuses every sign-in; a refused post gave no link; a sign-in rejected in the middle of a call opened the page of every network; links from timed jobs and the API did not name the business.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Each place wrote its own connect link. Retired sign-ins were known to the catalog but not to the account pages, the supplier client had no way to turn its account id into a link, and callTool named the business only for the browser step.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1416: callTool names the business in every web app link of a refusal, in one place, for every surface; links to other sites stay as they came.
- D1416: the supplier client asks the app for an account's link (connectPathFor), so the adapter stays free of the database; it keeps the general link when a request acts on no account or several.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. An account whose own sign-in is retired offers Go to Google account or Go to Microsoft account in place of Reconnect.
2. 2. A post, bulk post, edit, takedown or retry on an account that needs a new sign-in carries connect_url for that account.
3. 3. A saved sign-in rejected in the middle of a call opens that account's own sign-in, chat and comment replies included.
4. 4. Every link of a refusal names the business, on MCP, the API and timed jobs.
5. Second review: a call on two accounts keeps the general link, ads changes link to their own ad account (zernioFor takes the account), and retiredNote gives owners, members and ended Google Docs, Sheets or Slides accounts the right words.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Connections pages of the web app; social tools; every refusal with a link (connect, pick, settings, top-up); failure emails of timed jobs.
- packages/core/src/tools/call.ts and browser-connect.ts, packages/adapters/zernio/client.ts and inbox.ts, packages/core/src/social/store.ts, apps/app/src/tools/social.ts, apps/web/src/lib/connections-view.ts
- Ads launch, pause, budget, edit, ad hours and audience uploads (apps/app/src/tools/ads.ts, apps/app/src/ads), the Zernio client (packages/adapters/zernio/client.ts) and the Connections pages (apps/web/src/pages).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome and typecheck of adapters, core, app, web, jobs and the e2e tests are clean at 9ee71a4fd; tests run in CI only.
- One independent review (Opus, high, read-only) found six gaps and no tenancy, secret or approval problem; all six are fixed: ads calls, review replies, post retries and blog calls name their account, approval and location links name the business, and a member who cannot connect reads which app took the place of an old sign-in.
- A second review by a sub-agent (Opus, high, read-only) of the whole PR found no tenancy, secret or approval problem and four gaps, all fixed in efbcafb61 with tests: two-account calls (product sync, pixel install) could name the wrong account, changes to an existing ad or campaign got the general link, a member who cannot connect was told to sign in, and ended Google Docs, Sheets or Slides had a note with no way on.
- CI run 52340695340 on 025039aae is fully green: typecheck, lint, build and every test package, Preview, MCP Inspector, and e2e with 267 passed, the ended Gmail account test included. No tests ran on the laptop.
- The same sub-agent rechecked efbcafb61 and 025039aae: all four findings fixed, nothing new found.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T20:45:22.2791440+05:00 — Task claimed.
- 2026-12-28T20:45:23.6306304+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T21:18:49.9962679+05:00 — The first check run on PR 890 failed on one new test: its fake served two of the nine addresses the test calls. Fixed in a562d4db6, test only.
- 2026-12-28T21:34:52.7084880+05:00 — The second check run passed 19 of 20 test packages; two assertions in social.test.ts read the hint in the wrong place, fixed in 025039aae, test only.
- 2026-12-28T22:08:51.5551426+05:00 — Himesh approved the merge of PR 890 once all checks were green. Owed: one after screenshot of an ended Gmail account on the Connections page. Not released to production; follow-ups are Shopify permission links that do not name the store and a start summary that may list a disconnected account (not confirmed).
- 2026-12-28T17:09:06Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Four places asked an owner to sign in again and then led nowhere. Each one now opens the right account in the right business (D1416).

| Where | Before | Now |
|---|---|---|
| Reconnect on an old Gmail, Google Calendar, Google Drive or Outlook account | Opened a screen where every sign-in is refused | "Go to Google account" or "Go to Microsoft account", which replaced it. A member who cannot connect accounts reads to ask an owner or admin. Google Docs, Sheets and Slides have no replacement, so they say they can't sign in anymore |
| A post, bulk post, edit, takedown or retry on an account that needs a new sign-in | A refusal with no link | The refusal carries `connect_url` for that account |
| A network rejects a saved sign-in in the middle of a call | The link opened the page of every network | The link opens that account's own sign-in, for ads calls and for chat, comment, review and blog changes too. A call on two accounts, such as a product sync, keeps the general page |
| Links from `/v1`, timed jobs and tools outside the posting supplier | No business named, so a person with several could land in another one | Every web app link of a refusal names the business |

How: `callTool` adds the business in one place (`nameBusiness`). The posting supplier's client asks the app for an account's link (`connectPathFor`), so the adapter stays free of the database. Links to another site, such as Shopify's permission page, stay as they came.

No price, contract, migration or setting changes.

## How to test
1. Open Connections with an ended Gmail account: the note and the account's page offer "Go to Google account" and no Reconnect.
2. Ask the AI to post to an Instagram account that needs a new sign-in: the reply has a link that opens Instagram's sign-in for that account.
3. With two businesses, call a tool on `/v1` for the one that is not open in the browser, with nothing connected: `connect_url` switches the web app to that business.

New tests: `connections-view.test.ts`, `tests/connections/accounts.e2e.ts`, `social.test.ts`, `zernio-run.test.ts`, `zernio-parking.test.ts` (adapters and core), `browser-connect.test.ts`, `ads.test.ts`. Existing tests that check a refusal's link now expect the business in it.

## Screenshots
Owed: one after screenshot of an ended Gmail account on the Connections page.

## Follow-ups
- Shopify permission links do not name the store.
- The start summary may list a disconnected account (not confirmed).

## Spec questions
None.

<!-- engineering-memory:change-description:end -->
