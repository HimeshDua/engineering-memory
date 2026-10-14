<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-387",
  "title": "Date picker UI",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-387-date-picker",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-387-date-picker",
  "claimId": "e858a009-ecdc-492b-a13e-7909d2351724",
  "startedAt": "2026-10-12T20:06:29.1745034+05:00",
  "updatedAt": "2026-10-14T11:05:26Z",
  "completedAt": "2026-10-14T11:05:26Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or record builds a date/time picker; only #274/#281/#292 touch DOB/template-preview files, handled at rebase",
  "changeRequest": {
    "provider": "github",
    "id": "309",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/309",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-387-3-chart-schedule-pickers",
    "title": "Date and time pickers, part 3: chart history dates and schedule go-to-date (SDEV-387)",
    "updatedAt": "2026-10-14T11:05:29Z",
    "mergedAt": "2026-10-14T11:05:26Z",
    "closedAt": "2026-10-14T11:05:26Z"
  }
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
- Each split branch verified on its own: tsc --build 0 errors, biome lint clean, stylelint clean, 1,021 tests pass (ui-policy, universal, scheduling, patient-intake, patient-chart, video-visit, lib, patients); CI check and validate green on #307, #308, #309.
- Dedupe pass: tsc --noEmit, repo biome lint on changed files, stylelint globals.css, 102 targeted tests pass on each of the 3 rebuilt branches.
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
- 2026-10-12T22:57:21.8928024+05:00 — Change-request branch mismatch accepted: Split PR of umbrella feat/sdev-387-date-picker (kept local, no umbrella PR)
- 2026-10-12T22:59:04.4807052+05:00 — Handed off for lead review: stacked PRs #307 (picker family, on dev, head 1a871d41c) -> #308 (scheduling, birth dates, intake, vitals, head a39e0ad9a) -> #309 (chart history dates, schedule go-to-date, head 2a8dc3d2a); CI green (check, validate) on all three, all mergeable. Merge in order, no squash until #309. No umbrella PR (user asked); umbrella branch kept local. Status stays change_open until the PRs merge.
- 2026-10-12T22:59:07.6615341+05:00 — Demo page /date-time-demo kept local only: untracked and listed in git info/exclude; backup branch backup/sdev-387-with-demo holds the commits that had it.
- 2026-10-13T14:52:14.9917854+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-387-after.png
- 2026-10-13T15:07:07.9023199+05:00 — Task resumed.
- 2026-10-13T15:23:54.3091936+05:00 — Dedupe pass on all 3 PRs: shared PickerTrigger/PickerInputGroup/PickerFooter, reuse shortDate/mediumDate/slotTime and date-fns presets, civil-date trimmed, month-grid civilDate duplicate removed, PartialDateField wrapper for 8 chart dialogs, comments and tests trimmed (14 to 5 DOM tests). Rebuilt branches locally; force-push pending approval.
- 2026-10-13T15:28:50.8270970+05:00 — Dedupe pass force-pushed with lease to #307/#308/#309 (841b08eed, 5859664cc, e4f33b95b); old heads kept as backup/sdev-387-*-before-dedupe; Claude wording updated.
- 2026-10-13T15:30:15.0197023+05:00 — Change-request branch mismatch accepted: Stacked split PR from the local umbrella branch feat/sdev-387-date-picker
- 2026-10-13T15:41:07.2994328+05:00 — Handed off for lead review after the dedupe pass: #307, #308, #309 open, CI green, mergeable; merge in order with merge commit or rebase until the last.
- 2026-10-13T16:11:03.3098104+05:00 — Added to #309: summit-ui skill line naming the pickers, and a UI policy rule rejecting native date/time inputs outside universal/date-time.
- 2026-10-13T16:14:54.9669516+05:00 — Handed off for lead review with the picker guard on #309 (9bd338f9a): #307, #308, #309 ready to review in order.
- 2026-10-13T20:44:24.5931656+05:00 — Review round 1 (abdullahz360): 12 comments addressed in e73d0edc8 (#307), 27f8a88ba (#308), 43a359da8 (#309), merged down the stack, no force-push; DateRangePicker and MonthPicker kept with EHR use cases in replies.
- 2026-10-13T20:56:01.6870456+05:00 — Merged dev into #307 (conflict in available-date-picker imports resolved) and down the stack; moved the new kiosk check-in birth date onto DatePicker (#309, caught by the new policy rule). All three CI green and mergeable.
- 2026-10-13T20:57:54.0221776+05:00 — Handed off for lead review after review round 1: #307 (7580db6a6), #308 (52d6d2277), #309 (48783b850) CI green and mergeable; all 12 comments replied.
- 2026-10-14T15:13:23.7988968+05:00 — Merged latest dev (59 commits) into the stack: one PROVENANCE row conflict resolved by keeping both edits; #307 c82a96a47, #308 aa51c0404, #309 6333820ed pushed, CI green and mergeable.
- 2026-10-14T15:40:34.4098307+05:00 — Review round 2 (10 comments) fixed in #307 ae5af35f7, merged to #308 85e04bb63 and #309 c1e2ead37; all replied; back on lead review
- 2026-10-14T15:42:50.6578978+05:00 — Handed to lead review: #307, #308, #309 CI green after review round 2
- 2026-10-14T11:05:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording:

<!-- Add your summary and Loom link here. -->

Claude's Wording:

## Blueprint milestone

SDEV-387, part 3 of 3: chart history dates and the schedule.

- **Chart history dates** in problems (onset, resolved), allergies (onset, last reaction), medications (start, end), immunizations, procedures, screenings and care plans use one `PartialDateField` (`PatientField` + `PartialDatePicker`). People still type `2019`, `2019-03` or `2019-03-15`; the calendar picks at the chosen precision.
- **Schedule:** the week title opens a calendar to jump to any day. The pick lands on the clinic's day whatever zone the browser is in. `event-calendar-nav` now exports its parts so scheduling composes its own nav; header updated.
- **Kiosk check-in** (new on `dev`): its birth date uses `DatePicker typeable` too.
- **Guard:** the `summit-ui` skill names the pickers, and the UI policy fails on native date or time inputs outside `universal/date-time`.

**Stack:** #307 → #308 → **#309**. This is the last; it may be squashed.

**Checks run on this branch:** `tsc --noEmit` (0 errors), repo `biome lint` on the changed files (no errors or warnings), stylelint on `globals.css`, and 102 tests across `components/{universal/date-time,scheduling,patient-intake,video-visit}`, `lib/civil-date` and `app/(staff)/patients/[patientId]`: all pass. Not run: browser or end-to-end checks.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/309?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794419805&installation_model_id=432349&pr_number=309&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F309&signature=ec1dd21e4e54722bd1f1a3fb7b5831a758e2233fc354c105c91b06bc0913f2c9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->




<!-- engineering-memory:change-description:end -->
