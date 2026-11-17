<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-572",
  "title": "Show a provider's schedule as saved",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-572-catalog-after-save",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-572-catalog-after-save",
  "claimId": "2fb19e87-48c8-4565-9e88-3fda4e6acfac",
  "startedAt": "2026-11-17T20:26:30.4011048+05:00",
  "updatedAt": "2026-11-17T20:35:56.2143481+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Checked open PRs 877, 868, 730, 574, 441 at their heads: none clears the 60s public booking catalog cache on a settings save. The rest are keyword matches (deps, video, undo, emails).",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-572: Show a provider's schedule as saved

## Summary
<!-- engineering-memory:summary:start -->
Get started and Patient pages no longer say no clinician can be booked right after an admin links a provider to an online visit type.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After a provider's schedule is saved, the Get started checklist and Patient pages say 'No clinician can be booked online yet' for up to 60 s, although booking works (A-4).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The checklist counts clinicians from the public booking catalog, which the API caches 60 s per process; staging runs several API tasks, so the cached copy from before the save is served.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Staff pages send the settings (Organization) version with the catalog request; the cache rebuilds only when a fresh Organization read confirms it moved on. Clear-on-save was rejected: it cannot reach other API tasks.
- The 'Visit types: None' half was not reproducible; likely a provider invited before any visit type existed. Deferred by the user.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/api/src/scheduling/calendar.ts, public-org-routes.ts, portal/scheduling.ts; apps/web use-booking-catalog.ts, use-setup-data.ts, public-links-page.tsx, scheduling/transport.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Live repro on local stack (dev code): catalog showed 0 clinicians for 60 s after linking. Open PRs 877, 868, 730, 574, 441 checked: none fix it.
- API: public-org-booking, catalog, calendar tests pass (56). Web: setup-landing, public-booking-transport, public-links-page tests pass. tsc --build clean. biome lint clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T20:26:30.4011048+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
