<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-207-SITE",
  "title": "Site edits: live address, preview before approval, live recheck",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "site/live-checks",
  "worktree": "/home/hems/projects/marzigo/.worktrees/site-live-checks",
  "claimId": "587d13ca-4f0e-4fe2-8975-2a53198f7ae5",
  "startedAt": "2026-12-08T22:58:17.0593113+05:00",
  "updatedAt": "2026-12-08T23:17:27.0479874+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical overlaps; SITE-TOOL-DESCRIPTIONS (PR 654) is merged and changed descriptions and write refusals, this fixes live address refresh, preview gating and live rechecks (flow test T2-5, T2-6, T4-6, T4-8)",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-207-SITE: Site edits: live address, preview before approval, live recheck

## Summary
<!-- engineering-memory:summary:start -->
Owners are never told a website change is live before Marzigo has checked it, never approve a change without a working preview, and Marzigo follows the site to its new address after a move.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
THECMO-207 flow tests found old-code gaps in the site edit flow: T2-5 and T4-6 (old live address kept after a move), T2-6 (approval with no preview, called live when not), T4-8 (a later status never rechecks the live site).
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
- 2026-12-08T22:58:17.0593113+05:00 — Task claimed.
- 2026-12-08T23:17:27.0479874+05:00 — First fix committed locally as b9073b467 (D998); Sol medium review found 3 high and 3 medium gaps (preview usability, strict address proof, live check against the returned address, fail closed on preview read, retry interval, late build failure); second round in progress. Not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
