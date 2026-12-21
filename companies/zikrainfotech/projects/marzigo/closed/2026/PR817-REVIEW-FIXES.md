<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR817-REVIEW-FIXES",
  "title": "Fix PR 817 review findings (Meta pixel and CAPI)",
  "status": "superseded",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/pr-817-review",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/pr817-fixes",
  "claimId": "f1132c16-6470-4b91-9265-213e6ccb5318",
  "startedAt": "2026-12-21T19:26:50.4215274+05:00",
  "updatedAt": "2026-12-21T22:41:49.2379184+05:00",
  "completedAt": "2026-12-21T22:41:49.2379184+05:00",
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
Review of Sami's PR 817 (Meta pixel and CAPI) found P1/P2 gaps: Meta could fire at release before checks, staff top-ups could reach Meta, secret links could be sent to Meta.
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
- 2026-12-21T19:50:14.7070497+05:00 — Superseded: Sami pushed 4 fix commits (3c57fa0) covering findings 2,3,4 (web checkout and sign-up),6,7,8,10; local c8c2ef7 not pushed. Open on PR 817: pixel id still set for release, auto top-up Meta events from Europe, admin reprocess, PR body agent line
- 2026-12-21T22:41:44.6449439+05:00 — PR 826 merged into PR 817 and PR 817 merged into main on 2026-12-21 (16:13 UTC); this task's local fixes are no longer needed.
- 2026-12-21T22:41:49.2379184+05:00 — Task closed as superseded: PR 817 merged with Sami's own fixes and PR 826 (PR817-LONG-TERM); local commit c8c2ef7 never pushed
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
