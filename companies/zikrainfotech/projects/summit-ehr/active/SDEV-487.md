<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-487",
  "title": "Build a calm Home page for each role from the approved prototype, and land everyone there",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-487-home",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-487-home",
  "claimId": "f6071bfd-7425-4f7a-ae7b-c56560d3efe0",
  "startedAt": "2026-11-02T18:11:06.7233766+05:00",
  "updatedAt": "2026-11-02T22:59:57.2373114+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: SDEV-447 is the patient portal home and SDEV-413/489 is the Schedule page; SDEV-487 adds a new staff /home route and sign-in landing",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-487: Build a calm Home page for each role from the approved prototype, and land everyone there

## Summary
<!-- engineering-memory:summary:start -->
Staff now land on a Home page for their role that shows what needs them today, with every count opening the exact Schedule list it counted.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Everyone landed on /schedule; nothing said what needs you now, and /admin/dashboard is empty.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Approved prototype artifact 404s for this account; user said design from the spec and the front desk mock.
- Schedule remembers a range (month on dev), so Home links add ?dates=today|last-7-days, shown without changing the remembered span (user approved this today-workspace edit).
- Summit admins only land on /admin/dashboard; no console Home (user builds the console separately).
- No Check in button: Schedule has no separate check-in (Begin visit checks in), so Home rows open the visit or chart and actions stay on Schedule.
- No-shows and 7-day/online-booking counts left out: no list filter opens exactly them without new Schedule filters.
- Direction changed 2026-11-02: no separate Home page; sign-in lands on the Schedule opened on To do, with a new side panel (Needs you counts + Tomorrow prep with Verify all / Resend all). Prototype A artifact approved by the user.
- No counts strip above the Schedule: its tabs already count Coming, Waiting and Done; Late and Missing are covered by Do now and the Missing chips (user agreed).
- Schedule rows show a 16px ProviderAvatar (photo, or initials when none) before the provider name in the detail line; no patient photos (Summit stores none, privacy at the desk). User approved 2026-11-02.
- Why no Home page: shown to Ansar, discussed keep vs drop; research of 12 clinic products found the same job fits the existing Schedule with quick-action buttons, so a second page doing what Schedule does is not needed.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. New /home route with role cards (clinic admin, provider, front desk) built from the Schedule's own visit, gap and review logic
2. Schedule ?dates=today|last-7-days shows a link's dates and every provider without changing remembered range or provider filter
3. Sign-in lands on /home (platform admins /admin/dashboard); middleware and sidebar logo go to /home; Home in the menu for canSchedule or canSeeInbox
4. useInboxCount split from useInboxAlerts so Home shares the sidebar count without a second toast
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(staff)/home/**, schedule today-workspace.tsx + use-today-data.ts + _lib/linked-dates.ts, use-inbox-alerts.ts, nav.ts, app-sidebar.tsx, middleware.ts, use-sign-in.ts, design.md, 4 stack tests
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc --build clean; biome lint clean; lint:css clean; 36 affected test files 274 pass 0 fail; no browser check (stack not run on this branch)
- Codex Sol review found 4 real bugs (provider filter mismatch, platform admin at /, dates param resync, empty-day calendar switch); Opus UI review found phone-width row squeeze and 9 smaller UI issues; all fixed except card renames; Codex re-review: no issues
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-02T18:11:06.7233766+05:00 — Task claimed.
- 2026-11-02T18:58:59.9811313+05:00 — Committed 0bef1eb81 on feat/sdev-487-home (not pushed, no PR); awaiting browser check and screenshots
- 2026-11-02T19:04:01.8474987+05:00 — Branch web running on :3002 (.tmp/home-web, project summit-sdev487, proxy 4311/8104) beside the :3000 stack from the SDEV-482 worktree; real login + session verified for receptionist, provider, clinic admin; user reviewing
- 2026-11-02T22:40:55.4537151+05:00 — Research artifact (12 clinic products, main pages) and Prototype A artifact published; commit 0bef1eb81 (separate /home) no longer matches the design and needs rework before any PR.
- 2026-11-02T22:59:57.2373114+05:00 — Prototype A 'Schedule Landing' (Schedule opened on To do plus side panel): https://claude.ai/artifact/K5bdLaMAoCi8z2CigNkkFH ; next is building it on Schedule and reworking away commit 0bef1eb81
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
