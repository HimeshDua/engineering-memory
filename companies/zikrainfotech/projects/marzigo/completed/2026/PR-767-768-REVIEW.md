<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR-767-768-REVIEW",
  "title": "Review Maryam's staff Feedback page PRs 767 and 768",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "review/pr-767-768",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/review-pr-767-768",
  "claimId": "d32a6b21-d00f-47a7-8527-835621d5afa7",
  "startedAt": "2026-12-16T17:22:31.9919025+05:00",
  "updatedAt": "2026-12-16T17:23:50.0033056+05:00",
  "completedAt": "2026-12-16T17:23:50.0033056+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Review-only record of Himesh's review of Maryam's PRs 767 and 768 (staff Feedback page). No code written here; the matches are older feedback-dialog and auto-report tasks and other open PRs.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PR-767-768-REVIEW: Review Maryam's staff Feedback page PRs 767 and 768

## Summary
<!-- engineering-memory:summary:start -->
Staff now have a Feedback page in the admin console that lists every problem and feedback report, with filters, the saved details, a screenshot link and the Plane link; Himesh reviewed both PRs (by Maryam) and confirmed every review point was fixed before merge.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Maryam's two stacked PRs (767 staff routes into main, 768 the Feedback page on top of 767) needed review, and Himesh asked to confirm that each of his review comments was fixed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1196 is the decision id for the Feedback page; D1192 was already taken by feat/zernio-v2.,A failed report must show how the team still got it (email or log only), so the API returns fallback and the page says it.,The list loads no screenshot images (25 originals can pass 100 MB); it shows a View screenshot link.,A filed report reads Sent, and the column reads Sent to Plane, because Filed reads as fixed.,Out of scope, kept as PR follow-ups: resend failed reports to Plane, show the Plane item's state, email the person when fixed, search and date filters, reports on the business and person pages.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. PR 767 (5fb6b5091): each report row returns fallback and details (steps, expected, tool call, browser, viewport); the full stored context stays on the server.,2. PR 768 (7e4211755): View screenshot link in place of an image.,3. PR 768: Plane status renamed Sent to Plane; Filed renamed Sent; date column renamed Date.,4. PR 768: a Details toggle per row with the saved details; rows with none show no toggle.,5. PR 768: any saved error shows, also on sent rows; a failed row says whether the team got an email.,6. Both PR bodies: D1192 corrected to D1196; the No release note line removed from 768.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/admin/routes.ts: GET /admin/api/feedback and /admin/api/feedback/:id/screenshot (staff only).,packages/core/src/support/report.ts and render.ts: listBugReports, reportDetails, one shared tool call line.,apps/web/src/pages/console/feedback.tsx and apps/web/src/lib/console.ts: the Feedback page at /admin/feedback.,tests/admin/feedback.e2e.ts and apps/app/test/admin/feedback.test.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read every review thread and both PR bodies, and the fix commits 5fb6b5091 and 7e4211755 against Himesh's comments: 9 of 9 points fixed.,Scanned every origin branch: only the two feedback branches use D1196.,Local e2e on 768 head 1422e0744: tests/admin/feedback.e2e.ts 3 of 3 passed (no access for a customer, list and filters with details and email line, 375 px and axe light and dark). Run with a temporary auth secret; the main checkout has no local secrets file.,CI green on both heads (check job, Preview, e2e, MCP Inspector); the earlier red jobs on 768 were cancelled duplicate runs.,Gap: the 768 body still has no screenshots.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T17:22:31.9919025+05:00 — Task claimed.
- 2026-12-16T17:22:33.0689136+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T17:23:01.5289191+05:00 — Review of Maryam's PRs 767 and 768 done: all 9 review points fixed, local feedback e2e 3 of 3 passed, CI green.,Himesh merged 768 into feat/admin-feedback-api, then 767 into main (aebab278c); both PRs' code is in main.
- 2026-12-16T17:23:50.0033056+05:00 — Task closed as completed: Review done; both PRs merged with every review point fixed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
