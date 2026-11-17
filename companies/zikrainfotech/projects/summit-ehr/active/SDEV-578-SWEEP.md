<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-578-SWEEP",
  "title": "x",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-578-sweep",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-578-sweep",
  "claimId": "e30b8087-989e-459e-9271-3895cf961467",
  "startedAt": "2026-11-17T17:33:54.7068865+05:00",
  "updatedAt": "2026-11-17T17:41:35.9476611+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "y",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-578-SWEEP: x

## Summary
<!-- engineering-memory:summary:start -->
Show visit times in the clinic's zone on patient links and staff screens: patient pages from email and SMS links show clinic time, and clinic phones read formatted.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Patient pages from email and SMS links showed visit times in the device's zone; a held follow-up showed in the reader's zone; two clinic phones showed raw.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The link APIs sent no zone, so pages fell back to the device; the sign list used toLocaleString with no zone.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Visit zone is the one stamped on the appointment at booking, else the clinic's, matching the portal.
- Chart-wide VisitTime (labs, notes, visits) left in the reader's zone; changing only the visit panel would show two times for one visit.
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
- 2026-11-17T17:33:54.7068865+05:00 — Task claimed.
- 2026-11-17T17:41:35.9476611+05:00 — Record title reads x after a debug claim; real title is in the summary.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
