<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-572",
  "title": "Show a provider's schedule as saved",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-572-catalog-after-save",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-572-catalog-after-save",
  "claimId": "2fb19e87-48c8-4565-9e88-3fda4e6acfac",
  "startedAt": "2026-11-17T20:26:30.4011048+05:00",
  "updatedAt": "2026-11-17T17:03:44Z",
  "completedAt": "2026-11-17T17:03:44Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Checked open PRs 877, 868, 730, 574, 441 at their heads: none clears the 60s public booking catalog cache on a settings save. The rest are keyword matches (deps, video, undo, emails).",
  "changeRequest": {
    "provider": "github",
    "id": "885",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/885",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-572-catalog-after-save",
    "title": "Get started no longer says nobody can be booked right after a provider is linked",
    "updatedAt": "2026-11-17T17:03:47Z",
    "mergedAt": "2026-11-17T17:03:44Z",
    "closedAt": "2026-11-17T17:03:44Z"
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
- Superseded the ?settings=<version> design: staff pages now send ?fresh=1 and the API compares the stored clinic version with the cached build, because a page that read before another tab saved sent an old version that matched the cache (Kiosk focus re-ask).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Kiosk settings read the clinic's scheduling version and send it with their catalog read.
2. Dedupe: catalogForPatients strips photos and version for both catalog routes; schedulingIdSchema replaces a new id regex; catalogPath builds the staff catalog request; CatalogReader unexported.
3. Replaced version plumbing with a fresh flag: removed schedulingVersion from the Kiosk settings response and the version params from the web hooks; FRESH_CATALOG_PATH in transport.ts; cache takes a stored-version reader.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/api/src/scheduling/calendar.ts, public-org-routes.ts, portal/scheduling.ts; apps/web use-booking-catalog.ts, use-setup-data.ts, public-links-page.tsx, scheduling/transport.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Live repro on local stack (dev code): catalog showed 0 clinicians for 60 s after linking. Open PRs 877, 868, 730, 574, 441 checked: none fix it.
- API: public-org-booking, catalog, calendar tests pass (56). Web: setup-landing, public-booking-transport, public-links-page tests pass. tsc --build clean. biome lint clean.
- Four Codex Astra xhigh reviews (cache, security, web, premise): cache and security approved; web found Kiosk settings still unversioned (real, fixed); premise found no test that a save advances the version (real, added).
- Live proof on local Medplum with branch code: after a provider save, a staff read with the new version returned 1 clinician at once; patient reads kept the cached 0 until then; a made-up version forced no build.
- Fresh-flag redesign: failing route test committed first (73344ba38), then the fix (1720c8756); API scheduling and kiosk tests, three web tests run singly, biome lint, tsc for core, api and web; live run on local Medplum showed the other-tab re-ask stale (0) before and 1 clinician with ?fresh=1 after, one clinic read when unchanged, none for patients; mutation check confirmed the shared-rebuild guard is pinned.
- Codex Sol/medium review of the fresh-flag commits: no runtime defects; one real test gap (Public links page mock answered only /catalog, so the booking row silently errored); fixed in b4c3d274b with a Send-enabled assertion that fails on the old mock.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T20:26:30.4011048+05:00 — Task claimed.
- 2026-11-17T20:50:22.2121172+05:00 — PR 885 pushed at 824e72846 with five commits; description updated.
- 2026-11-17T21:10:39.7539035+05:00 — Fresh-flag redesign pushed to PR 885 at b4c3d274b; PR description updated; merges cleanly with latest dev and PR 868.
- 2026-11-17T17:03:44Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-572 (A-4). Right after an admin linked a provider to an online visit type, Get started and Patient pages said "No clinician can be booked online yet", and Kiosk settings said no clinician is bookable online, although the booking page already offered that provider. These staff pages now ask for a fresh catalog, so the message clears as soon as the save does, from any tab.

## Why it happened

Both pages count bookable clinicians from the public booking catalog. Each API task caches that catalog for 60 seconds, so for up to a minute after a save they read the copy built before it. Staging runs several API tasks behind a load balancer, so clearing the cache on save would only fix the task that took the save.

## What changed

- Every scheduling settings save already advances the clinic's Organization version (the write-version tag in `commitSettings`). The catalog now remembers the version it was built from.
- Get started, Patient pages and Kiosk settings ask for the catalog with `?fresh=1`. The API then reads the clinic's stored version once, and builds the catalog again only if that version differs from the cached build. If the read fails, the cached catalog is served as before.
- Patients send no flag. They keep the cached catalog, with no extra read. `catalogForPatients` decides, for the public page and the portal alike, what patients see: no photo bytes and no version.
- On the web, `FRESH_CATALOG_PATH` sits beside the transport rule that admits only this one query on `/catalog`.

## Review notes

- An earlier version of this PR sent the settings version each page had read. Kiosk settings re-ask when the tab regains focus, so after a save in another tab they sent an old version that matched the cache, and still showed the old catalog. A plain flag has no such gap. It also removes the version from the Kiosk settings response and from the web hooks.
- The commits show the failing test for that case before the fix.
- Anyone can send `?fresh=1`. It costs at most one Organization read per request, and the check runs after the rate limit in `admit()`. The version parameter cost the same for a made-up value, so the exposure is unchanged.
- Bookings that advance the Organization version also make the next fresh read rebuild. That costs one build and is never wrong.
- Out of scope: "Visit types: None" from the same report could not be reproduced. The likely cause is a provider invited before any visit type existed, and it is left for a separate decision. A Team change that makes a provider unbookable does not go through a settings save, so the catalog can still list them for up to a minute, as today.
- A test pins that every settings commit writes the clinic with a new stamp. Medplum keeps no new version for an identical write, so without it the check would never see a save.
- Merges cleanly with the latest `dev` and beside #868, which edits the same Get started test file.

<!-- engineering-memory:change-description:end -->
