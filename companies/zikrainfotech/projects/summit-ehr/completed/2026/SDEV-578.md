<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-578",
  "title": "Use the clinic's time zone on the booking page",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-578-clinic-timezone",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-578",
  "claimId": "72d6fbdd-1bd5-4fde-9ce6-56ed1c899be6",
  "startedAt": "2026-11-17T17:15:10.9586909+05:00",
  "updatedAt": "2026-11-17T14:10:53Z",
  "completedAt": "2026-11-17T14:10:53Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR changes the public booking page's time zone, hours or phone; 730 is the merged-by-splits booking umbrella and SDEV-571 is template copying.",
  "changeRequest": {
    "provider": "github",
    "id": "870",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/870",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-578-clinic-timezone",
    "title": "SDEV-578: Show the clinic's time zone, hours and phone on the booking page",
    "updatedAt": "2026-11-17T14:10:57Z",
    "mergedAt": "2026-11-17T14:10:53Z",
    "closedAt": "2026-11-17T14:10:53Z"
  }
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
- 2026-11-17T14:10:53Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The public booking page now shows times in the clinic's time zone and names that zone. Its clinic card also shows the clinic's hours and a formatted phone number. Visitors can still switch to their own zone. Part of SDEV-578.

## Screenshots

The visitor is in Chicago; the clinic is in Pakistan time.

Before: times in the visitor's zone, a raw phone number, no hours.

<img width="900" alt="Booking page before: Central Time, +15646656456, no hours" src="https://github.com/user-attachments/assets/ea32c01f-5631-43c1-a789-5e31cf7e9760" />

After: the clinic's zone marked "Clinic time", today's and the week's hours, a formatted phone.

<img width="900" alt="Booking page after: Pakistan Standard Time, Clinic time, Open today 9 AM to 5 PM, (564) 665-6456" src="https://github.com/user-attachments/assets/42c3af0b-f4aa-4f23-8308-de876270fd40" />

## What changed

- The public catalog's `organization` gains `hours` (the weekly hours) and `hoursExceptions` (dated changes from the clinic's today onward). Both come from the clinic's existing business-hours settings.
- The booking page opens in the clinic's zone. When the clinic's stored zone is missing or not a real one, it falls back to the visitor's zone, as before.
- The time zone row reads "Clinic time" when the page shows the clinic's zone.
- The clinic card has an hours row: "Open today 9 AM – 5 PM" or "Closed today", with the week below it. When the page shows another zone, the week line names the clinic's zone.
- The phone reads as (512) 555-0123 and dials the full +1 number.
- On small screens, where the card sits lower, a short line says which zone the times are in.

## Review notes

- "Today" means the clinic's today, not the visitor's. A visitor whose date has already rolled over still sees the clinic's day. Tests pin this with a fake clock on both sides of midnight.
- Only opening hours are added to the public catalog: what a clinic would post on its door. Past date changes are left out.
- A bad stored zone can no longer break the catalog. The API checks it before using it.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797516279&installation_model_id=432349&pr_number=870&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F870&signature=b4cf6e56e27db557f4829e6e67ac94ad4e3077d043eaa8d55e766d6b31ca6c1f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/870?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
