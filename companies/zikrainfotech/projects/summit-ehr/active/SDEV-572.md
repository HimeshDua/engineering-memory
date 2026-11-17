<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-572",
  "title": "Show a provider's schedule as saved",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-572-catalog-after-save",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-572-catalog-after-save",
  "claimId": "2fb19e87-48c8-4565-9e88-3fda4e6acfac",
  "startedAt": "2026-11-17T20:26:30.4011048+05:00",
  "updatedAt": "2026-11-17T15:38:33Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Checked open PRs 877, 868, 730, 574, 441 at their heads: none clears the 60s public booking catalog cache on a settings save. The rest are keyword matches (deps, video, undo, emails).",
  "changeRequest": {
    "provider": "github",
    "id": "885",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/885",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-572-catalog-after-save",
    "title": "Get started no longer says nobody can be booked right after a provider is linked",
    "updatedAt": "2026-11-17T15:38:33Z",
    "mergedAt": null,
    "closedAt": null
  }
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
SDEV-572 (A-4). Right after an admin linked a provider to an online visit type, Get started and Patient pages said "No clinician can be booked online yet", although the booking page already offered that provider. They now count clinicians from a catalog no older than the settings they just read, so the message clears as soon as the save does.

## Why it happened

Both pages count bookable clinicians from the public booking catalog. Each API task caches that catalog for 60 seconds, so for up to a minute after a save they read the copy built before it. Staging runs several API tasks behind a load balancer, so clearing the cache on save would only fix the task that took the save.

## What changed

- Every scheduling settings save already advances the clinic's Organization version (the write-version tag in `commitSettings`). The catalog now remembers the version it was built from.
- Get started and Patient pages send the version they read with the catalog request, as `?settings=<version>`.
- A task whose cached catalog has a different version reads the clinic once. It builds the catalog again only if the stored version has moved on, so a made-up value costs one read and never forces a build. If that read fails, the cached catalog is served as before.
- Patients send no version and keep the cached catalog. The version stays out of the public and portal catalog responses.
- The web booking transport allows only this one query on `/catalog`.

## Review notes

- The check runs after the rate limit in `admit()`, so the new parameter adds at most one Organization read per allowed request.
- Bookings that advance the Organization version also make the next staff read rebuild. That costs one build and is never wrong.
- Out of scope: "Visit types: None" from the same report could not be reproduced. The likely cause is a provider invited before any visit type existed, and it is left for a separate decision. A Team change that makes a provider unbookable does not go through a settings save, so the catalog can still list them for up to a minute, as today.
- Merges cleanly beside #868, which edits the same Get started test file.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797521913&installation_model_id=432349&pr_number=885&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F885&signature=efee916153e3d8554d8f5f937969bd63f20fdc6ceb83e0c2123c0436d91964bd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/885?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
