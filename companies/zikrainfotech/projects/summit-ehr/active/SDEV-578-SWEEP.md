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
  "updatedAt": "2026-11-17T19:02:48.8351796+05:00",
  "completedAt": null,
  "fixCount": 2,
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
- Emails and SMS carry no visit time or phone by design (privacy); times live on the linked pages.
- Branch stacked on fix/sdev-578-clinic-timezone so booking-page phone links share telHref; merge SDEV-578 first.
- Row 2 closed: chart times stay in the reader own zone (Himesh, by design); no chart-wide clinic-zone change.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Link pages and sign list show visit times in the clinic's zone; API sends the visit zone (visitTimezone).
2. 2. telHref in web lib/phone: every tel: link dials E.164; booking form, fax retry and inbox phones formatted.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex review of zone commit approved; 314 web tests together, API scheduling and video tests, biome and tsc pass.
- Deep Codex review (Astra/high) found extensions joined to dialled numbers; telHref now keeps ;ext= apart (827b75d63).
- Sol/medium review of the telHref commit found no defects.
- Astra/high re-check of both fixes approved; no findings remain.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T17:33:54.7068865+05:00 — Task claimed.
- 2026-11-17T17:41:35.9476611+05:00 — Record title reads x after a debug claim; real title is in the summary.
- 2026-11-17T18:05:16.2423001+05:00 — Handoff: both branches local, awaiting Himesh's own review before any push or PR.
- 2026-11-17T18:18:14.2519170+05:00 — Dedupe pass 9d4a42e9a: core validTimezone + appointmentTimezone replace 9 hand-rolled zone checks; dead catch in share text removed; booking test setup shared. Checks: biome, tsc, core+API 140 pass 4 skip, web 14 pass.
- 2026-11-17T18:48:01.7104680+05:00 — Before screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-SWEEP-before.png and -before-2.png
- 2026-11-17T18:48:09.5566665+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-SWEEP-after.png and -after-2.png
- 2026-11-17T19:02:48.8351796+05:00 — Pushed fix/sdev-578-sweep at 9d4a42e9a (stacked on SDEV-578); no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
