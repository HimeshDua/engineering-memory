<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CARD-76-ADS-SCHEDULE",
  "title": "Card 76: ad hours and busy periods (ads.schedule)",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "card-76/ads-schedule",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/card-76-ads-schedule",
  "claimId": "372388e9-75fd-4007-8cb8-64ed298f951b",
  "startedAt": "2026-12-04T14:58:50.6085943+05:00",
  "updatedAt": "2026-12-04T15:39:15.5628583+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 614 closes conversion-goal writes in zernio.run policy (D939); this task builds ads.schedule and only moves the D923 schedule refusal, a different rule",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# CARD-76-ADS-SCHEDULE: Card 76: ad hours and busy periods (ads.schedule)

## Summary
<!-- engineering-memory:summary:start -->
The AI can now set the hours a Google Ads campaign runs and plan a one-time Meta budget increase for a busy period, with the owner seeing old and new hours and tapping the confirm link for any raise.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T14:58:50.6085943+05:00 — Task claimed.
- 2026-12-04T15:38:54.6433618+05:00 — Owner chose: ads.schedule only from card 76; hours-only change needs chat yes with before and after hours (2026-12-04).,D940 (D939 taken by PR 614). Tests commit 4b538fb8, build commit 9c70e355.,Hidden risk found: Zernio replace drops bid adjustments, which can raise bids, so that case needs the confirm tap.,Checks: core approvals and policy 411 pass; app ads schedule 11 pass; zernio-run app 118 pass; catalog 1877 pass (validator timeout once under load, passes alone); contracts no drift; tsc clean in app, core, catalog, adapters, testing; Biome clean.,Worktree note: branch moved from card-76-ads-schedule to awesome-darwin-d6d124 because session tools may write only in their own worktree; old worktree is clean and detached, removal needs owner OK.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
