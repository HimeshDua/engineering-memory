<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-577",
  "title": "Show friendly time zones and 12-hour times on Settings Hours",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-577-hours-row",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-577-hours-row",
  "claimId": "65478fe4-df37-4525-a2a2-3e50793e689e",
  "startedAt": "2026-11-17T20:56:49.1426337+05:00",
  "updatedAt": "2026-11-17T17:14:25Z",
  "completedAt": "2026-11-17T17:14:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only the Settings Hours summary row; open PRs 730/828/875 and merged SDEV-578 do not change it",
  "changeRequest": {
    "provider": "github",
    "id": "889",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/889",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-577-hours-row",
    "title": "SDEV-577: Settings hours read 9 AM–5 PM and Central Time",
    "updatedAt": "2026-11-17T17:14:27Z",
    "mergedAt": "2026-11-17T17:14:25Z",
    "closedAt": "2026-11-17T17:14:25Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-577: Show friendly time zones and 12-hour times on Settings Hours

## Summary
<!-- engineering-memory:summary:start -->
Settings > Hours shows clinic hours as 9 AM–5 PM and the time zone as Central Time, not 17:00 and America/Chicago.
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
- 2026-11-17T20:56:49.1426337+05:00 — Task claimed.
- 2026-11-17T20:58:36.1127489+05:00 — Verified SDEV-578 PRs 870/871 fixed booking and Clinic info; only the Settings > Hours summary row still used 24-hour times and the raw zone id.
- 2026-11-17T20:58:39.3674481+05:00 — Fix 1: settings-workspace.tsx Hours row uses clockTime and zoneName; fixture test asserts 9 AM–5 PM · Eastern Time. Checks: fixture test 18 pass, biome check, tsc apps/web clean.
- 2026-11-17T20:58:43.5908060+05:00 — Deferred: time zone picker options still list IANA ids; shared with patient booking, needs its own design call.
- 2026-11-17T21:06:07.2057530+05:00 — Review: 4 Astra xhigh reviews (correctness, completeness, tests, copy). Fix 2: shared hours formatter defaults to clockTime, so provider Own hours and Date exceptions read 12-hour with dates in words; tests added for these and the unconfigured row. Checks: 5 targeted test files pass, biome check, tsc apps/web clean.
- 2026-11-17T21:06:11.4354928+05:00 — Follow-ups: time zone picker and its validation copy still show IANA ids; range dash spacing and Timezone vs Time zone wording are inconsistent app-wide.
- 2026-11-17T21:09:08.4172614+05:00 — Dedupe: removed the hours formatter's unused time option and redundant clockTime args in clinic-info and booker-clinic; shared test helpers. Checks: 5 targeted test files pass, biome, tsc clean. Committed locally, not pushed.
- 2026-11-17T21:14:44.0081218+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-577-before.png
- 2026-11-17T21:14:48.7365655+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-577-after.png
- 2026-11-17T21:14:52.8944288+05:00 — PR 889 body has before/after shots of Settings > Hours, taken on a side web on :3000 (dev merge base vs branch), container stopped after.
- 2026-11-17T17:14:25Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-577 (A-5). Settings → Hours read "Mon – Fri 09:00–17:00 · America/Chicago". The Clinic hours row now reads "Mon – Fri 9 AM–5 PM · Central Time". Provider schedules on Settings now read the same way.

## Screenshots

Settings → Hours, for a clinic in Asia/Karachi.

| Before | After |
|---|---|
| <img alt="Before: Mon – Sun 09:00–17:00 · Asia/Karachi" src="https://github.com/user-attachments/assets/3e804643-e37e-4c0d-a2f9-5fc5e95e6063" /> | <img alt="After: Mon – Sun 9 AM–5 PM · Pakistan Standard Time" src="https://github.com/user-attachments/assets/1dc3122d-0897-4e4c-bc4e-0a312adf8144" /> |

## What changed

- The Clinic hours row names the zone with `zoneName`, the helper the booking page already uses (#870, #871). A clinic with no time zone still reads "Timezone not set".
- The shared hours formatter in `settings-summary.tsx` now uses `clockTime` by default, not the stored "HH:MM". This also fixes a provider's Own hours and Date exceptions, which still read "09:00–17:00". Exception dates now read "Jan 7, 2030", not "2030-01-07".

## Review notes

- Clinic info's Today card, the booking page and the hours editor's time wheel were already on a 12-hour clock.
- Still showing raw zone IDs, left for a follow-up: the time zone picker in the hours editor, and its "such as America/New_York" error. Patient booking uses the same picker. Several zones share one spoken name, so the picker needs its own design call. The error should change with the picker, so the two match.
- Also left as they were: day lines read "9 AM – 5 PM" but week lines read "9 AM–5 PM", and the app spells both "Timezone" and "Time zone".
- New tests: provider hours and exceptions, the Clinic hours row before hours are set (with and without a zone), and the updated formatter cases.


<!-- engineering-memory:change-description:end -->
