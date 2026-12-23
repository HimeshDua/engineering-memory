<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-336-CATALOG",
  "title": "Fix the wrong Google card and the bare audit card on the Catalog",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-336-catalog-logos",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-336",
  "claimId": "e67cd3a6-084f-4665-8482-551a0f6ffa90",
  "startedAt": "2026-12-23T21:01:03.1243695+05:00",
  "updatedAt": "2026-12-23T21:52:21.2133521+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 851. It changes only how the Catalog page groups, names and draws two cards. No open PR touches catalog-view.ts or catalog.tsx; PR 850 and THECMO-299 change ads and blog tools.",
  "changeRequest": {
    "provider": "github",
    "id": "858",
    "url": "https://github.com/marzigo/marzigo/pull/858",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-336-catalog-logos",
    "title": "THECMO-336: Show the right logo and name on the Catalog's Google and audit cards",
    "updatedAt": "2026-12-23T16:24:23Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-336-CATALOG: Fix the wrong Google card and the bare audit card on the Catalog

## Summary
<!-- engineering-memory:summary:start -->
On the Catalog, Google Merchant Center and Tag Manager tools sit on their own cards with their own logos, the marketing audit card has a real name and icon, and cards with nothing released say Coming soon.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Himesh found on staging that the Catalog card Google Analytics and Search Console has no logo. The same section showed a card named audit.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Two unreleased Google tools have no platform, so they fell into a family card named Google Analytics and Search Console with a plain icon. PR 851 audited the Connections directory and missed the family cards. The audit family had no name and no icon.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1389 moves a tool that nothing connects yet to the card of its own product. A card with no released tool says Coming soon.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. The two unreleased Google tools moved to the Google Merchant Center and Tag Manager cards. 2. The audit and brand families have plain names. 3. Cards and card pages with no released tool say Coming soon. 4. New tests fail for a family with no name or no icon.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Catalog page and card pages in apps/web, family names in the apps/app catalog route, and the Catalog e2e test. No price, rate card or wallet total changes.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of apps/web and tests, Biome and docs check pass. One independent review found four points and all are fixed. No unit or e2e test was run locally.
- PR 858 at 7df24dbf6: main check, Preview, MCP Inspector and e2e all pass. Three Connections tests timed out on the first try and passed on the retry; the cause is not known, and this PR adds only one tint entry to that page. Nobody has looked at the pages in a browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T21:01:03.1243695+05:00 — Task claimed.
- 2026-12-23T21:01:04.6945791+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T21:05:55.5840006+05:00 — Task rebound: The work runs in the existing thecmo-336 session worktree
- 2026-12-23T21:06:51.1162310+05:00 — Committed 59d644f41 locally. Waiting for the independent review, then for Himesh's yes to push and open a draft PR.
- 2026-12-23T21:25:02.2091629+05:00 — PR 858 is open and Himesh asked for a merge once all checks are green. After it: check the Catalog and Connections on staging and take the after screenshot. Outbrain needs a logo file. Google Analytics shows as two cards with one name.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

On the Catalog, under "Reports and analytics":

- The card "Google Analytics and Search Console" with a plain chart icon is gone. It held neither product. Its two tools now sit on the Google Merchant Center and Tag Manager cards, each with its own logo.
- The card "audit" is now "Marketing audit", with its own icon.
- A card with no released tool says "Coming soon". It said "Paid per use". This also changes Lead search, Computer on demand and Website, where every tool on the card is unreleased. The card's own page says the same.

## Why it happened

- Two unreleased Google tools have no platform set, so they fell into a leftover card with the wrong name.
- marzigo/marzigo#851 checked the brands on Connections. It did not check the Catalog's own cards, so it missed this one.

## How to test

1. Open `/app/catalog?area=reports-and-analytics`. Google Merchant Center and Tag Manager show their logos.
2. Open the Google Merchant Center card. It says "Coming soon" and has no Connect button.
3. Check that "Marketing audit" has a name and an icon.

## Checks

- No price, rate card or wallet total changes. Only the label on cards with no released tool changes.
- No card shows "Coming soon" beside a Connect button.
- Typecheck passed for `apps/web` and `tests`. Biome reports no errors on the changed files.
- `apps/app` was not typechecked locally: this worktree has no generated Worker types. CI covers it.
- One independent review: four findings, all fixed.
- Unit and e2e tests run in CI. They were not run locally.

## Screenshots

None yet. Nobody has looked at these pages in a browser.

## Follow-ups

- "Google Analytics" shows as two cards with one name, one for each way to connect it.
- Outbrain still waits for its logo file.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800635063&installation_model_id=444514&pr_number=858&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F858&variant=prove_it_works&signature=0b1f37ed78d3bce0802c0e82d5761d925419eb17e99c6f17f44bf9f019410a51"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/858?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
