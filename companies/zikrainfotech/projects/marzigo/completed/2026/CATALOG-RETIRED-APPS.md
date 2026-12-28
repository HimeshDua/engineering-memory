<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CATALOG-RETIRED-APPS",
  "title": "Catalog cards of retired apps offer no dead Connect button",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/catalog-retired-apps",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/funny-northcutt-070173",
  "claimId": "1732afdf-d99f-47b2-a8f6-b2b7bd7dd370",
  "startedAt": "2026-12-28T18:58:40.6111849+05:00",
  "updatedAt": "2026-12-28T14:46:26Z",
  "completedAt": "2026-12-28T14:46:26Z",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-370 gives Tag Manager its own screen; this fixes Catalog cards of retired apps.",
  "changeRequest": {
    "provider": "github",
    "id": "888",
    "url": "https://github.com/marzigo/marzigo/pull/888",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/catalog-retired-apps",
    "title": "Catalog: stop offering apps that can't be connected",
    "updatedAt": "2026-12-28T14:46:29Z",
    "mergedAt": "2026-12-28T14:46:26Z",
    "closedAt": "2026-12-28T14:46:26Z"
  }
}
engineering-memory:metadata:end -->

# CATALOG-RETIRED-APPS: Catalog cards of retired apps offer no dead Connect button

## Summary
<!-- engineering-memory:summary:start -->
Catalog cards no longer offer a Connect button that ends at "can't be connected anymore": a retired app shows as the app that replaced it, or says it is not available right now.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Nine retired apps (Gmail, Outlook, Google Calendar, Drive, Docs, Sheets, Slides, and the older Google Analytics and Search Console sign-ins) still had a Catalog card with a Connect button. The button opened a page saying the app can't be connected anymore.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Catalog built its cards from the platform ids in tool-platforms.ts, which keeps retired ids because the tools still run on accounts that hold them. It never looked at tile.offered or REPLACED_TILES, so a retired app looked the same as an unconnected one.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1414: fold retired apps into their replacement's card in the web app; ids stay in tool-platforms.ts.
- D1414: a business that still holds an account on a retired app keeps that card and its Connected or Reconnect state; Google Analytics and Search Console stay one card each.
- Merge: the parent session merges PR 888 after its second review and a fully green run, on the owner's words in that chat.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Catalog cards: a retired app folds into its replacement's card; Google Docs, Sheets and Slides say "Not available right now" with no Connect.
2. A retired app's own page links to its replacement, in place of Reconnect when that sign-in has ended.
3. A retired app's card address waits for the accounts read, then redirects; a failed read shows Try again.
4. An app whose Marzigo setup is missing (Tag Manager without its Google key) says "Not available right now" on its card and in tool details; the Catalog and the app page share one rule, setupMissing in app-targets.ts.
5. An old card address redirects once, from an effect. The Navigate component went again on every render, so /app/catalog/gmail never settled (found by the first e2e run).
6. A tool on an ended Google Docs, Sheets or Slides account offers no Reconnect; the Google Analytics and Search Console cards name the older sign-in while it works, as the tools do.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Web app: Catalog list and card pages (catalog-view.ts, catalog.tsx), tool details (skills-view.ts, skills-tools.tsx), the retired app's own page (connections-app.tsx).
- Tests: catalog-view.test.ts, skills-view.test.tsx, tests/catalog/catalog.e2e.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for apps/web and tests; Biome passed on the 8 changed files; docs-entries check passed.
- One independent read-only review; four findings fixed. No tests and no browser check run locally: CI runs them.
- Second review round: five points fixed. Typecheck (apps/web, tests), Biome and docs-entries passed again. The redirect loop was reproduced and the fix confirmed in a small local probe page with the same router version.
- First e2e run failed on the redirect test (1 of 141); the fix and new e2e cases are in commit 744a7a837.
- CI on 744a7a837: check job, Preview, MCP Inspector and e2e all pass (224 passed, 9 skipped), the redirect, missing setup and failed accounts read tests included.
- Trace of the failed run 52312964106: the address stayed on /app/catalog/gmail for the full 15 seconds, on both attempts. It does not record what was on screen, so it does not settle the cause alone. The cause (a redirect on every render) comes from the local probe; the passing e2e test that reads the real accounts makes a held Gmail account very unlikely.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:58:40.6111849+05:00 — Task claimed.
- 2026-12-28T18:58:41.7072275+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T19:00:00.4934049+05:00 — Task rebound: The session worktree is the working copy; the planned path was never created.
- 2026-12-28T19:13:52.9592645+05:00 — PR 888 opened as a draft. Next: check job green, mark ready, every check green. Merge waits for Himesh. Before and after screenshots owed.
- 2026-12-28T19:32:21.4709729+05:00 — Pushed 744a7a837 with origin/main merged in. Next: every check green, then the parent session merges. Before and after screenshots owed.
- 2026-12-28T19:46:15.8538846+05:00 — Every check is green on 744a7a837. Next: the parent session reviews the new commits and merges. Before and after screenshots owed.
- 2026-12-28T19:50:03.4450646+05:00 — PR 888 merged to main as 49fc4e29a on 2026-12-28 14:46 UTC by the parent session, with every check green on 744a7a837. Not released. Before and after screenshots owed.
- 2026-12-28T14:46:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Decision: D1414. No Project OS ticket. Found while working on THECMO-370.

## Problem
Nine retired apps still had a Catalog card with a Connect button. The button opened a page that said "Gmail can't be connected anymore."

The Catalog built its cards from the app ids in `tool-platforms.ts`. That file keeps retired ids, because the tools still run on accounts that hold them. The Catalog never checked whether an app is still offered.

## What changed
- **Replaced apps show as the app that replaced them.** Gmail, Google Calendar and Google Drive are on the Google account card. Outlook is on the Microsoft account card. The older sign-ins of Google Analytics and Search Console are on those products' own cards. Old card addresses redirect, and a search for "Gmail" still finds the card and its tools.
- **Google Docs, Sheets and Slides have no replacement.** Their cards and tool details say "Not available right now" and offer no Connect.
- **A retired app's own page** links to its replacement ("Go to Google account"). When the sign-in there has ended, that link takes the place of Reconnect, because the server refuses to connect a retired app again (D847).
- **Accounts still held keep working.** A business with Gmail connected keeps the Gmail card and its Connected or Reconnect state. Google Analytics and Search Console have two sign-ins and one card each; it shows the account the tools use.
- **An app whose Marzigo setup is missing** also says "Not available right now", on its card and in its tools' details. The Catalog and the app's Connections page now ask the same rule (`setupMissing`). This covers Tag Manager while its Google key is missing (#887).
- No id left `tool-platforms.ts`, and nothing changed on the server.

## How to test
- CI runs the unit tests (`catalog-view`, `skills-view`) and `tests/catalog`. They cover a replaced app, an app with no replacement, an ordinary app, accounts still held, an app whose setup is missing, and an accounts read that fails.
- By hand: open `/app/catalog/gmail`. It opens the Google account card. Open `/app/catalog/google-docs`. It says "Not available right now" and has no Connect button.

Two independent reviews ran. Their findings are fixed. The first e2e run also found a real bug: an old card address such as `/app/catalog/gmail` redirected again on every render, so the page never settled. It now redirects once.

Checked locally: typecheck for the web app and the e2e tests, Biome on the changed files, and the docs check. No tests and no browser check were run locally.

Screenshots: owed.

Follow-ups:
- The Reddit card says "Coming soon", while Connections says it is not available right now.
- Where Slack's own key is missing, Slack's Connections page still offers Connect, so its Catalog card does too.
- On the Connections home and an account's own page, an ended Gmail, Outlook, Google Calendar or Google Drive account still shows Reconnect, and the server refuses it.

Spec questions: none.

<!-- engineering-memory:change-description:end -->
