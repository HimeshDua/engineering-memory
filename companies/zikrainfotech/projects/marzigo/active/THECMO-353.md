<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-353",
  "title": "Show which ad brought each new owner on the Team dashboard",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-353-ad-source",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/friendly-mestorf-8c4c8d",
  "claimId": "e83c5bb2-98f7-462a-9873-7c94d401e9b8",
  "startedAt": "2026-12-29T18:42:47.5673705+05:00",
  "updatedAt": "2026-12-29T14:12:03Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical records overlap. This task shows saved campaign and ad tags on the staff Team dashboard; no active task touches team.ts or team.tsx.",
  "changeRequest": {
    "provider": "github",
    "id": "914",
    "url": "https://github.com/marzigo/marzigo/pull/914",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-353-ad-source",
    "title": "THECMO-353: Show which ad brought each new owner on the Team dashboard",
    "updatedAt": "2026-12-29T14:12:03Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-353: Show which ad brought each new owner on the Team dashboard

## Summary
<!-- engineering-memory:summary:start -->
Staff can see on the Team dashboard which campaign and ad brought each new owner, and how many sign-ups and connected owners each ad brought. Reported by: Ansar (launch plan).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ads start by 8 January 2027, but the Team dashboard showed only the source (Meta ads, ChatGPT ads), so nobody could tell which ad works. The campaign and ad tags were already saved at sign-up and never shown.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Correction to the overlap note: start also listed active task THECMO-379 (Vercel and Netlify research, no code) and open PRs 599, 883 and 912. Checked on 2026-12-29: none shares a changed file with this branch.
- D1442: the ad is read from the saved link tags and never guessed; a campaign with no ad has its own No ad tag row; any tagged link counts; moved and test businesses stay out.
- Naming guide for Eman: private page https://claude.ai/artifact/VbmDraVzVWJmxKhjt8Tk3B. The names are a suggestion until Eman agrees.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/admin/team.ts: campaign and ad on each lead; ads counts by source, campaign and ad,apps/app/src/admin/routes.ts: dashboard cache key v6 to v7,apps/web/src/pages/console/team.tsx and apps/web/src/lib/console-team.ts: Sign-ups by ad panel, Campaign and ad column, side panel facts,No migration; nothing new is saved; the Meta click id is still never kept
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent Opus review of the diff: no product bug, two test findings. Fixed one (the lead panel test opened the first business with the name). The other: team-dashboard.e2e.ts skips on GitHub CI, so the page itself has not been seen in a browser yet.
- GitHub CI on the draft PR 914: typecheck, lint, all unit and route tests and the build passed (2026-12-29), including the three new per-ad count tests.
- PR 914 at 69ebfc691: every required check green on 2026-12-29 (check job, Preview, MCP Inspector, e2e 144 passed and 49 skipped). The Team dashboard browser tests are among the skipped ones: they need a local database.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T18:42:47.5673705+05:00 — Task claimed.
- 2026-12-29T18:42:48.5973332+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T18:43:18.8777852+05:00 — Task rebound: Desktop session works in its own worktree; the planned path was never created
- 2026-12-29T19:13:00.5664628+05:00 — Handoff: PR 914 is ready and green, not merged. Owed: a look at the new table in a browser, before and after screenshots, the names agreed with Eman, a release before the first ad (8 January 2027).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The staff Team dashboard now shows which ad brought each new owner. Reported by: Ansar (launch plan). Ticket: THECMO-353.

- **Sign-ups by ad:** one row for each ad, with its campaign, source, sign-ups, and how many of those businesses connected an account. It follows the page's period and source filters.
- **Leads for sales:** a "Campaign and ad" column, and both in the side panel.
- A link with a campaign and no ad shows as "No ad tag". A sign-up with no tag is in no row, and a line under the table counts them. The ad is never guessed.
- A note at the table says when a tag is lost: another device, or the sign-in email opened in another browser.

The tags were already saved at sign-up (D561, D1076), so there is no migration and nothing new is saved. Meta's click id is still never kept or shown. Moved and test businesses stay out of the counts. Decision: D1442.

## How to test

1. In a private window, open `/for/med-spas?utm_source=facebook&utm_medium=paid&utm_campaign=signup-jan&utm_content=stop-640-opening-a` and sign up.
2. As staff, open `/app/admin/team`. The ad has a row in "Sign-ups by ad", and the lead shows the campaign and the ad. The page keeps a reply for 5 minutes.
3. Sign up with no tag: the lead's cell stays empty.

CI runs the unit and route tests for the counts, the filters, the untagged link and the page's words: `packages/core/test/admin/team-ads.test.ts`, `apps/app/test/admin/team.test.ts`, `apps/web/src/lib/console-team.test.ts`, and the button test in `tests/landing/meta-ad-source.e2e.ts`.

**Not proven by CI:** `tests/admin/team-dashboard.e2e.ts` covers the new table, the side panel, 375 px, light and dark, and axe. It needs a local database, so it skips on the Preview, as it did before this change. The real sign-up test in `meta-ad-source.e2e.ts` skips there too. Neither has been run yet.

No release note: nothing visible changed for customers. Only staff see this page.

## Follow-ups

- Keep the tag when the sign-in email opens in another browser.
- The Privacy page names the ad and the ad group we keep. It should name the campaign too (PR 883 edits that paragraph).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801144204&installation_model_id=444514&pr_number=914&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F914&variant=prove_it_works&signature=90d962f2b617e9df77950eeccc5fb10c3c85fbfd4e5a6cc98c3b789057b02284"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/914?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
