<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-578",
  "title": "Use the clinic's time zone on the booking page",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-578-clinic-timezone",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-578",
  "claimId": "72d6fbdd-1bd5-4fde-9ce6-56ed1c899be6",
  "startedAt": "2026-11-17T17:15:10.9586909+05:00",
  "updatedAt": "2026-11-17T19:02:45.4800144+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR changes the public booking page's time zone, hours or phone; 730 is the merged-by-splits booking umbrella and SDEV-571 is template copying.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-578: Use the clinic's time zone on the booking page

## Summary
<!-- engineering-memory:summary:start -->
The public booking page now shows times in the clinic's time zone by default, with the clinic's hours and a formatted phone number.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The booking page started in the visitor's browser zone, had no clinic hours, and showed the phone unformatted.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
OrgBooking seeded its zone from browserTimezone() although the catalog already carried the clinic's zone; the catalog sent no hours.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Default to the clinic zone, then the browser zone; the patient can still change it.
- Public catalog adds weekly hours and coming dated hours so today's line respects days off.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Booking page opens in the clinic zone and names it; catalog sends hours and dated hours; phone formatted with E.164 links.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex review (Sol/medium) found two real issues: an invalid stored zone failed the catalog, and tests missed a cross-zone today; both fixed with tests.
- Targeted bun tests (booking fixture 42, public catalog 37, portal and kiosk), biome on edited files, tsc --build: all pass.
- Deep Codex review (Astra/high) found a closed day lost the zone label; fixed in d7785d589 with a test.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T17:15:10.9586909+05:00 — Task claimed.
- 2026-11-17T17:26:40.5376599+05:00 — Sweep for similar issues app-wide: notification pages show device time, two staff visit times lack a zone, staff booking form phone unformatted.
- 2026-11-17T17:55:16.8050267+05:00 — Booking-page zone test no longer assumes the device runs in UTC (care.test sets TZ).
- 2026-11-17T18:47:50.4766463+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-before.png
- 2026-11-17T18:47:54.1144045+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-after.png
- 2026-11-17T19:02:45.4800144+05:00 — Pushed fix/sdev-578-clinic-timezone at d7785d589; no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
