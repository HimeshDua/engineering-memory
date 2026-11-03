<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-482",
  "title": "Create a clinic and its first admin in one step, then guide setup with a checklist and a cleaner Settings menu",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-482-clinic-setup",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-482",
  "claimId": "ba660c35-f54a-4302-8b07-872be60a00f1",
  "startedAt": "2026-11-02T17:20:16.0392688+05:00",
  "updatedAt": "2026-11-03T19:23:31.3731260+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs match only on broad words (settings, clinic); none touch the admin console, createClinic or the settings nav grouping",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-482: Create a clinic and its first admin in one step, then guide setup with a checklist and a cleaner Settings menu

## Summary
<!-- engineering-memory:summary:start -->
Summit admins create a clinic with its address, timezone, first location and first admin invite in one step with a Retry for any failed step; new clinic admins land on a self-ticking Get started checklist, and Settings reads in setup order.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Create clinic asks for a name only, with no location, timezone or admin. A template failure leaves a half made clinic and a 502. Organizations sits in the clinic menu, and the Settings order does not match setup.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Create runs as a server-side ordered step list (clinic, location, templates, invite); every step after clinic is idempotent; POST /v1/organizations/:id/setup reruns it for Retry.
- Platform admin console (menu, landing, clinic page, banner, delete) dropped from SDEV-482 at Himesh request; two PRs remain: create flow, then checklist plus settings nav.
- Himesh rejected hash-link menu items; every Settings item now opens its own page (/settings/hours, visit-types, provider-schedules, insurance) by showing chosen sections of the existing workspaces; /settings/scheduling redirects by hash.
- Admin booking chart shows Online, Booked by staff and Walk-in (tag staff bookings and walk-ins from now on); kiosk check-ins are a separate count, since the kiosk never books
- New patients per month come from a new patient+clinic first-check-in table written at check-in from now on (no backfill); built in the visit-stats PR
- Platform admin console and its backend API are back in SDEV-482 scope (supersedes the earlier drop); stays SDEV-482 until Himesh gives a new ticket ID
- Admin patient flow shows 2 stages (Waiting, With provider) plus total visit time; rooming and checkout need new staff actions, a later UI task
- No per-step setup dates; show last setup change from setup-related AuditEvents, which also drives the 7-day stalled rule
- Admin activity shows stored events plus live alerts only; no alert history job
- Clinic is live when all 6 setup steps are done; Live since = first finished visit
- Delete clinic only for incomplete clinics with no patients; archive covers the rest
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
- 2026-11-02T17:20:16.0392688+05:00 — Task claimed.
- 2026-11-02T17:21:35.3217914+05:00 — Plan written in .tmp/sdev-482/plan.md; proposed 3 split PRs (console, create API, checklist + settings nav); waiting for go and before screenshots.
- 2026-11-02T17:58:10.1199742+05:00 — Built on the umbrella branch feat/sdev-482-clinic-setup in two commits (create flow, then checklist plus settings nav), split branches feat/sdev-482-1-create and feat/sdev-482-2-checklist.
- 2026-11-02T17:58:12.6223346+05:00 — Codex deep review found 5 issues; fixed 4 (Location missing clinic compartment stamp, retry skipped a failed invite email, checklist used schedules not provider members, failed setup load read as complete); rejected concurrent-retry duplicate Location as low risk behind the dialog guard.
- 2026-11-02T17:58:15.1371858+05:00 — Checks run: API management tests 81 pass, checklist/nav/index/create dialog tests pass, tsc --build clean, biome lint errors-only clean on edited folders. Stack rebuild started on the umbrella worktree.
- 2026-11-02T18:01:10.4208596+05:00 — Stack rebuilt from .worktrees/sdev-482; all containers healthy; new API file and Get started route present in containers; browser flow not yet checked.
- 2026-11-02T18:11:47.1077207+05:00 — Umbrella branch feat/sdev-482-clinic-setup pushed to origin at 87c29dbb2; no PR yet; split branches local only.
- 2026-11-02T18:12:23.3965826+05:00 — Split branches pushed: feat/sdev-482-1-create at 3813ca30e and feat/sdev-482-2-checklist at 26b66cb79; no PRs yet.
- 2026-11-02T18:22:38.7661912+05:00 — Commit 0be83874b on umbrella (3de21a71a on split 2): own pages per menu item; typecheck clean, biome errors-only clean, affected tests pass, all five routes return 200 on the running stack; not pushed yet.
- 2026-11-02T18:33:44.0832656+05:00 — Get started redesigned (layout B): per-item icons tinted by status, open row says exactly what is missing with a named fix button, done rows show what was set; checked live as clinic-admin, sign-in lands on Get started.
- 2026-11-02T21:27:56.5898171+05:00 — Admin console committed on umbrella (9f1e73d9b): Clinics list with setup status, clinic page, in-clinic banner with Exit, platform admins land on Clinics; Codex review found 3 real issues, all fixed; not pushed
- 2026-11-02T22:00:38.4873230+05:00 — Sol 6.1 high agent + read-only reviews: 7 findings, 6 fixed, 1 kept by design (403d7f238); high: first-admin matched by editable profile email, now by account email; not pushed
- 2026-11-02T22:08:01.4754389+05:00 — Umbrella pushed at 403d7f238 (admin console + review fixes); no PR yet
- 2026-11-02T22:58:01.0617065+05:00 — Summit admin Overview at /admin: Live clinics, Setting up, Patients seen last 7 days vs week before, a 4-week patients-seen chart (EvilCharts area), Needs attention and Busiest lists; counts only from new platform-admin GET /v1/clinic-activity (no patient fields); sign-in lands on /admin
- 2026-11-02T23:24:05.0655829+05:00 — Overview committed cbad3b8da (not pushed). Codex Sol review found 3 real issues, all fixed: 1000-visit page cap, UTC vs clinic-local day window, unreadable setups shown as all live
- 2026-11-03T18:45:23.6594299+05:00 — Task resumed.
- 2026-11-03T18:48:34.8283913+05:00 — Planned the platform admin backend API (plan only, no code): /v1/admin read endpoints by page, one cached Encounter scan per clinic, no daily rollups at pilot scale; rooming/checkout needs new staff actions, asked Himesh
- 2026-11-03T19:13:52.6816629+05:00 — Re-verified the admin API plan against code: kiosk never books (check-in only), clinic created date already in the organization-create AuditEvent, new-patients-per-month has no source, intake sent time is Task.authoredOn, SMS settings already audited in notification_audit; rooming/checkout gap confirmed
- 2026-11-03T19:23:31.3731260+05:00 — Admin API plan settled; full plan in .tmp/sdev-482/admin-api-plan.md; next is PR 1 (server setup model + admin/clinics)
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
