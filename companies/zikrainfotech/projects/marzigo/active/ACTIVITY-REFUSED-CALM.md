<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ACTIVITY-REFUSED-CALM",
  "title": "Activity: show refused calls calmly and fix time column wrap",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/activity-refused-calm",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/activity-refused",
  "claimId": "5c3afa2d-6508-4bf8-9e6f-a2b6b659b0f0",
  "startedAt": "2026-12-14T16:37:47.9091419+05:00",
  "updatedAt": "2026-12-14T16:53:10.4427436+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 715 and 716 touch share, Google tokens, connect guides and legal pages; no Activity files",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
