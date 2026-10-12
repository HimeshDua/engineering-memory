<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-387",
  "title": "Date picker UI",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-387-date-picker",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-387-date-picker",
  "claimId": "e858a009-ecdc-492b-a13e-7909d2351724",
  "startedAt": "2026-10-12T20:06:29.1745034+05:00",
  "updatedAt": "2026-10-12T22:05:22.2093203+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or record builds a date/time picker; only #274/#281/#292 touch DOB/template-preview files, handled at rebase",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-387: Date picker UI

## Summary
<!-- engineering-memory:summary:start -->
Dates and times are picked with one shared, animated picker family (date, range, month, time wheel) across scheduling, patient and chart forms.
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
- One family on shared parts (calendar, month/year grid, time wheel) instead of one mode-switched component; user agreed.
- Birth-date fields stay typeable (native date input) with our calendar on a button; calendar title drills to months and years.
- Motion gated twice: useReducedMotion turns off the calendar slide, and keyframes sit under prefers-reduced-motion no-preference.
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
- tsc web, biome lint repo, stylelint, ui-policy, 359 targeted tests across patient-chart, intake, scheduling, universal, video-visit, patients: all pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-12T20:06:29.1745034+05:00 — Task claimed.
- 2026-10-12T20:19:03.8637896+05:00 — Commit 1: picker family in components/universal/date-time, base calendar parts hoisted; 20 unit and DOM tests pass.
- 2026-10-12T20:33:36.4008508+05:00 — Commit 2: scheduling date/hours, birth dates (6 sites), intake date questions, vitals and labs times moved onto the family.
- 2026-10-12T20:33:39.9510322+05:00 — Two Opus reviews: fixed drill-down month under limits, typed range ends, preset clamping, wheel Save race, key direction, focus, slide direction, live reduced-motion, aria-required on buttons.
- 2026-10-12T20:33:44.3988471+05:00 — Open: no browser or visual check run yet; button-variant required with name is not natively enforced; future time today is caught by the form schema, not the wheel; Firefox shows its own date icon too.
- 2026-10-12T22:05:18.8834533+05:00 — Commit 4: PartialDatePicker on 11 chart history fields, intake dateTime/time questions, schedule title jumps to a date (clinic zone); 951 targeted tests pass.
- 2026-10-12T22:05:22.2093203+05:00 — Temporary /date-time-demo page committed separately; must be deleted before merge. Local stack now runs from this worktree.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
