<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CATALOG-RETIRED-APPS",
  "title": "Catalog cards of retired apps offer no dead Connect button",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/catalog-retired-apps",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/funny-northcutt-070173",
  "claimId": "1732afdf-d99f-47b2-a8f6-b2b7bd7dd370",
  "startedAt": "2026-12-28T18:58:40.6111849+05:00",
  "updatedAt": "2026-12-28T19:13:52.9592645+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-370 gives Tag Manager its own screen; this fixes Catalog cards of retired apps.",
  "changeRequest": {
    "provider": "github",
    "id": "888",
    "url": "https://github.com/marzigo/marzigo/pull/888",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/catalog-retired-apps",
    "title": "Catalog: stop offering apps that can't be connected",
    "updatedAt": "2026-12-28T14:13:08Z",
    "mergedAt": null,
    "closedAt": null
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
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Catalog cards: a retired app folds into its replacement's card; Google Docs, Sheets and Slides say "Not available right now" with no Connect.
2. A retired app's own page links to its replacement, in place of Reconnect when that sign-in has ended.
3. A retired app's card address waits for the accounts read, then redirects; a failed read shows Try again.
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:58:40.6111849+05:00 — Task claimed.
- 2026-12-28T18:58:41.7072275+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T19:00:00.4934049+05:00 — Task rebound: The session worktree is the working copy; the planned path was never created.
- 2026-12-28T19:13:52.9592645+05:00 — PR 888 opened as a draft. Next: check job green, mark ready, every check green. Merge waits for Himesh. Before and after screenshots owed.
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
- No id left `tool-platforms.ts`, and nothing changed on the server.

## How to test
- CI runs the unit tests (`catalog-view`, `skills-view`) and `tests/catalog`. They cover a replaced app, an app with no replacement, an ordinary app, and accounts still held.
- By hand: open `/app/catalog/gmail`. It opens the Google account card. Open `/app/catalog/google-docs`. It says "Not available right now" and has no Connect button.

One independent read-only review ran before the commit. Its four findings are fixed.

Checked locally: typecheck for the web app and the e2e tests, Biome on the changed files, and the docs check. No tests and no browser check were run locally.

Screenshots: owed.

Follow-ups:
- The Reddit card says "Coming soon", while Connections says it is not available right now.
- The Catalog still shows Connect for an app whose Marzigo setup is missing, such as Tag Manager without its key. PR 887 covers Tag Manager's own page.
- On the Connections home and an account's own page, an ended Gmail, Outlook, Google Calendar or Google Drive account still shows Reconnect, and the server refuses it.

Spec questions: none.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801059188&installation_model_id=444514&pr_number=888&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F888&variant=prove_it_works&signature=a1d3f73c5555dae8e7f1bdace3872618f53a6434626ef0e8d442bc8e8f4f283d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/888?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
