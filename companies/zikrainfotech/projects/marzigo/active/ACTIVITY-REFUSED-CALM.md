<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ACTIVITY-REFUSED-CALM",
  "title": "Activity: show refused calls calmly and fix time column wrap",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/activity-refused-calm",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/activity-refused",
  "claimId": "5c3afa2d-6508-4bf8-9e6f-a2b6b659b0f0",
  "startedAt": "2026-12-14T16:37:47.9091419+05:00",
  "updatedAt": "2026-12-14T17:11:58.4926534+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 715 and 716 touch share, Google tokens, connect guides and legal pages; no Activity files",
  "changeRequest": {
    "provider": "github",
    "id": "720",
    "url": "https://github.com/marzigo/marzigo/pull/720",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/activity-refused-calm",
    "title": "Activity: count only real failures and show their reasons (D1098)",
    "updatedAt": "2026-12-14T12:11:37Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ACTIVITY-REFUSED-CALM: Activity: show refused calls calmly and fix time column wrap

## Summary
<!-- engineering-memory:summary:start -->
Activity no longer shows requests the AI fixed on its own as failures, and failure text shows the real reason in plain words.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Activity showed "9 steps did not work" on one ads audit; most were refusals Marzigo made before anything ran, and reasons showed raw names (query.platform, campaignId) or Status numbers.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
callStatusOf maps refused, error and cancelled to one error status, so Activity could not tell a stopped request from a real failure; the drawer list used usefulSummary, which keeps Status numbers.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1098: hide AI-input refusals on the server (AI_SLIP_SQL via hideAiSlips, Activity routes only) so count and list agree; usage_list, CSV and single step keep every row,Hide only whose_error customer refusals; null-safe COALESCE; owner codes (reconnect, add credits) stay
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Server rule AI_SLIP_SQL in filterSql; MONEY_CALLS gains error_code and whose_error,2. plainFields for failure reasons, standalone tokens only,3. Drawer Each one uses failureReason; time nowrap,4. Zernio 501 message and no-retry hint
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest web activity words, runs and page: 119 passed,vitest adapters zernio-errors-d921 30, app usage-rows 8, core usage 49, app activity-related routes 121: all passed,tsc web, core, adapters pass; app typecheck script passes; biome changed files 0 errors, same 43 warnings as main,Not run: e2e, dev server, browser check
- Review (Sonnet reviewer): 2 findings fixed (count vs list mismatch; plainFields mangling URLs and names),Final: core usage 52, app billing pages + usage rows + view-as 72, web activity 91 + runs, zernio d921 30 passed; tsc core, web, adapters, app typecheck pass; biome 0 errors
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:37:47.9091419+05:00 — Task claimed.
- 2026-12-14T16:37:48.6279879+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T16:53:10.4427436+05:00 — Committed 96931e188 on fix/activity-refused-calm; not pushed, waiting for the owner to approve push and draft PR
- 2026-12-14T17:11:58.4926534+05:00 — Merged origin/main (log conflicts only), targeted tests green, pushed, draft PR 720 opened; UX proposal artifact 82RhUwoNY3M6U93ryErTYP
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
On one ads audit, Activity showed "9 steps did not work". Most of those were requests the AI got wrong and Marzigo refused before anything ran. The AI fixed them itself, so they are not failures for the owner. Real failures showed raw field names in place of a reason.

- **Server rule (D1098):** `/api/activity` and `/api/activity/summary` leave out refused calls marked as the customer's mistake (`whose_error = 'customer'`). Refusals the owner must act on still show: reconnect (`authorization_required`, `unauthorized`), funds (`insufficient_funds`, `topup_required`) and caps (`cap_reached`). The rule is `AI_SLIP_SQL` in `filterSql`, so the list, the day chart, the counts and the Failed filter agree. The CSV export and the single-call view still show every row.
- **Real reasons:** the "Each one" list in the What happened sheet shows the failure reason. Field names like `campaignId` or `query.platform` read as plain words. Links, paths, hashtags and names stay unchanged.
- **Zernio 501:** says the service does not offer this for this network yet, that nothing ran, and not to retry.
- **Sheet:** the time in the "Each one" list stays on one line.

Row layout is unchanged. Badges show smaller numbers because only real failures count.

## How to test
- `packages/core`: `vitest run test/usage` (new `ai-slips.test.ts` covers hidden rows, counts, the Failed filter and NULL `whose_error`).
- `apps/web`: `vitest run src/lib/activity-words.test.ts src/pages/activity.test.tsx`.
- `packages/adapters`: `zernio-errors-d921.test.ts`.
- On the Preview: open Activity for an org with refused `invalid_input` calls. They no longer show or count, and a reconnect refusal still shows.

## Follow-ups
- UX proposal for clearer step names and a calmer sheet, for review only: https://claude.ai/artifact/82RhUwoNY3M6U93ryErTYP

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799842296&installation_model_id=444514&pr_number=720&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F720&variant=prove_it_works&signature=43ea3fe247f1e674eaa63080e6d22e0f3c00693fae0236afb81fc07a42de8e4a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/720?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
