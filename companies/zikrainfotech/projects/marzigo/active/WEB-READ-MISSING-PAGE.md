<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WEB-READ-MISSING-PAGE",
  "title": "Tell the AI plainly when a page does not exist",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/web-read-missing-page",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/web-read-missing-page",
  "claimId": "258bcf3a-7a9a-4484-bed9-f30fde6dbe77",
  "startedAt": "2026-12-29T22:25:39.6139345+05:00",
  "updatedAt": "2026-12-29T22:30:13.5248698+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Only PR 918 shares a file (browser.ts, private previews); this changes the missing-page error in checkPage. PR 870 is the daily summary and is not edited.",
  "changeRequest": {
    "provider": "github",
    "id": "920",
    "url": "https://github.com/marzigo/marzigo/pull/920",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/web-read-missing-page",
    "title": "web.read says when a page does not exist, so the AI stops guessing addresses",
    "updatedAt": "2026-12-29T17:28:50Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# WEB-READ-MISSING-PAGE: Tell the AI plainly when a page does not exist

## Summary
<!-- engineering-memory:summary:start -->
When a web page does not exist, Marzigo now says so and sends the AI to the home page or web search, so it stops trying one wrong address after another.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
From 15 to 29 December 2026, 536 of 1,975 web.read calls failed in production; 417 were HTTP 404, in bursts of up to 28 in a row.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
A 404 answered invalid_input with "Check the link and try again". The AI likely guessed the next address each time; the addresses are not saved, so this is not proven.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1450: 404 and 410 answer the existing code not_found with their own hint; other page statuses are unchanged; no new error code.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. checkPage in packages/adapters/cloudflare/browser.ts splits 404 and 410 from other page errors.
2. 2. The web.read catalog row lists not_found.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- web.read on MCP and /v1 (a missing page is now HTTP 404, was 422), Activity text, daily failure summary wording. Page watches behave as before.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent Claude review by reading: no code defects, one wrong status number in the decision note, fixed.
- No local tests, typecheck or lint; CI on the draft is the first run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:25:39.6139345+05:00 — Task claimed.
- 2026-12-29T22:25:40.5780966+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T22:30:13.5248698+05:00 — Draft PR 920 opened; waiting for CI. Merge needs a yes from the owner.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When a website says a page does not exist (HTTP 404 or 410), `web.read` now says exactly that and tells the AI what to do next.

| | Before | Now |
|---|---|---|
| Message | "The page answered HTTP 404. Check the link and try again." | "The site says this page does not exist." |
| Next step for the AI | "Check the link, or try another page." | "Do not guess another address. Read the site's home page and follow a link from it, or find the page with web_search." |
| Label | `invalid_input` | `not_found`, with `reason: page_not_found` |

**Why:** from 15 to 29 December, 536 of 1,975 `web.read` calls failed in production, and 417 of those were 404s. They came in bursts, up to 28 in a row. The old text said "try again", which fits an AI that guesses one address after another. The addresses are not saved, so the guessing is the likely cause and is not proven.

Unchanged: other page statuses (401, 403, 429, 500 and up) keep today's error. A page watch still stops on 404 and 410, and still tries again on a busy page (D815).

On `/v1`, a missing page now answers HTTP 404 in place of 422.

## How to test

1. On the Preview, ask your AI to read a page that does not exist on a real site.
2. The reply says the page does not exist and points to the home page or web_search.
3. In Activity, the step reads "The site says this page does not exist."

Tests: `packages/adapters/test/cloudflare.test.ts` (404, 410 and 403) and `apps/app/test/tools/web-media.test.ts` (the whole call, with the usage row).

No local tests, typecheck or lint were run. CI on this draft is the first run.

## Notes

- Decision: D1450. Release note: `changes/fix-web-read-missing-page.md`.
- PR 870 (daily summary of failed calls) needs no change: it already has words for `not_found`.

## Follow-ups

- Save the site's name on a failed read, so the team can see which site it was.
- Give "Network error when attempting to load page" its own words (44 failures in the same two weeks).
- After release, compare the share of failed `web.read` calls with the two weeks above.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801157329&installation_model_id=444514&pr_number=920&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F920&variant=prove_it_works&signature=0224e47915aad7e2ff7cc1f90b90d5a13b986633240f45b0c37a72bc573337ad"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/920?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
