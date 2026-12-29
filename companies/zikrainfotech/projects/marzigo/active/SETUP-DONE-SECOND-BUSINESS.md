<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SETUP-DONE-SECOND-BUSINESS",
  "title": "Getting started stays at 1/2 for a business added after the AI was connected",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/setup-done-second-business",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/setup-done-second-business",
  "claimId": "32050cd9-f8c5-455b-8c54-0740046d7568",
  "startedAt": "2026-12-29T16:09:41.8159420+05:00",
  "updatedAt": "2026-12-29T16:20:23Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only changes how the setup checklist decides that a person's AI is connected (apps/app/src/home/routes.ts). Earlier tasks built the page and are merged; the open PRs are about ads, timed jobs and failure summaries.",
  "changeRequest": {
    "provider": "github",
    "id": "911",
    "url": "https://github.com/marzigo/marzigo/pull/911",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/setup-done-second-business",
    "title": "Getting started leaves the sidebar in a business added after the AI was connected",
    "updatedAt": "2026-12-29T16:20:23Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SETUP-DONE-SECOND-BUSINESS: Getting started stays at 1/2 for a business added after the AI was connected

## Summary
<!-- engineering-memory:summary:start -->
Getting started now leaves the sidebar once both steps are done, also in a business added or joined after the person connected their AI.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
In a business added after the person connected Claude, both setup steps show a green tick, but the sidebar stays at Getting started 1/2 and the page never goes away. Reported by Himesh from production v0.2.108.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The tick counts any AI app the person connected (/api/ai-apps). The sidebar count used aiConnected from /api/home/checklist, which needed the business id inside the connection's saved list. That list is fixed at consent, so a business added later is never in it, although D800 lets the connection work there.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1434: any AI app connection of the person counts as connected; none counts in a staff view.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/home/routes.ts (GET /api/home/checklist), with tests in checklist.test.ts and view-as.test.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 911 draft check job passed on 370762272 (typecheck, lint, tests, build): the app package ran 240 test files with 5516 passed and 22 skipped, both new D1434 tests included. Preview, MCP Inspector and e2e have not run: they start when the PR is marked ready.
- PR 911 full run passed on 370762272: check job, Preview and MCP Inspector green, e2e 6 passed and 4 skipped. The 4 skipped home tests write to a local database, so they never run on a Preview. No browser test covers the second-business case; the unit test does.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T16:09:41.8159420+05:00 — Task claimed.
- 2026-12-29T16:09:42.7357209+05:00 — Serves goal G3: Improve the first business setup flow: a new owner's first chat finishes one real job
- 2026-12-29T16:11:49.9851764+05:00 — Before screenshot: /home/hems/Pictures/demo-shots/week-of-2026-12-28/SETUP-DONE-SECOND-BUSINESS-before.png,Fix and two tests written, uncommitted; an independent read-only review is running. No local tests by owner rule; CI runs them after the push.
- 2026-12-29T16:13:44.2886820+05:00 — Independent read-only review found nothing to fix. Committed locally; tests not run yet. Next: push a draft PR on Himesh's yes, read CI, then ask for the after screenshot once released.
- 2026-12-29T18:32:39.6025222+05:00 — Rebased on main with no conflicts (new commit 370762272) and opened as draft PR 911. The independent review found nothing to fix.,The two new tests had not run anywhere before the push; the draft check job is their first run.
- 2026-12-29T21:17:21.2063329+05:00 — PR 911 marked ready for review on the owner request. The full run with Preview, MCP Inspector and e2e started; no result yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Getting started now leaves the sidebar once both steps are done, also in a business you added after you connected your AI.

- **Before:** both steps showed a tick on the page, but the sidebar stayed at "Getting started 1/2" for good.
- **Now:** Getting started goes away, "Connect your AI" takes its place, and the home page opens Activity.

**Why it happened:** the page and the sidebar read the same fact from two places. The page counted any AI app the person connected. The sidebar counted it only when the connection's saved list named this business. That list is written once, when the person connects, so a business added later was never in it.

**The fix:** `GET /api/home/checklist` now counts any AI app connection of the signed-in person. This matches D800: a connected AI works in every business the person belongs to.

**Staff view:** when a Marzigo team member views a customer's business, their own AI app does not count for that customer.

Decision: D1434.

## How to test

1. Sign in, connect an AI app, then add a second business.
2. Run and save the marketing audit in the second business.
3. Open the app in that business. Getting started is gone from the sidebar, and the home page opens Activity.
4. Automated: `apps/app/test/admin/checklist.test.ts` and `apps/app/test/admin/view-as.test.ts`, one new test in each.

The sidebar can take up to about 30 seconds to update right after someone connects an AI. It did that before this change too.

**Not run yet:** no test, typecheck or lint ran on a laptop. This pull request's check job is the first run.

## Screenshots

No screen layout changed. The only visible change is that the "Getting started 1/2" row goes away.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801143130&installation_model_id=444514&pr_number=911&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F911&variant=show_it_working&signature=09f7eca35182780d568a05ef84e1241ad221d700c48998b16f518fd1a43e5278"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/911?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
