<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR817-REVIEW-FIXES",
  "title": "Fix PR 817 review findings (Meta pixel and CAPI)",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/pr-817-review",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/pr817-fixes",
  "claimId": "f1132c16-6470-4b91-9265-213e6ccb5318",
  "startedAt": "2026-12-21T19:26:50.4215274+05:00",
  "updatedAt": "2026-12-21T19:44:17.5073756+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Review fixes on top of Sami's PR 817 while he is offline; Himesh asked; builds on that branch, does not replace it",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PR817-REVIEW-FIXES: Fix PR 817 review findings (Meta pixel and CAPI)

## Summary
<!-- engineering-memory:summary:start -->
Meta tracking from PR 817 stays off at release until its checks are done, staff top-ups never reach Meta, and secret links never go to Meta.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest: app meta-conversions, ga4, stripe, ads-pixel, headers, openai pass; web ads-pixel, signup-source, billing, sign-in pass; public root, share pass; core webhook pass,tsc app src+test, public, web, core pass; biome on changed files pass; docs check pass,independent Opus high review: no P1 or P2; 3 P3 accepted
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T19:26:50.4215274+05:00 — Task claimed.
- 2026-12-21T19:26:55.1535600+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T19:43:59.1830731+05:00 — Committed c8c2ef7 on fix/pr-817-review (base PR 817 head c4acbac); not pushed; waiting for Himesh on stacked PR vs push to Sami branch
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
