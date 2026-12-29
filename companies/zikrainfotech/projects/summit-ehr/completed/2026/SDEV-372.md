<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-372",
  "title": "Clinic Permission issue",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-372-clinic-permission",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-372-clinic-permission",
  "claimId": "28fb200e-6a00-4eb4-9361-496b9bcbe0f2",
  "startedAt": "2026-10-07T22:42:54.5418784+05:00",
  "updatedAt": "2026-12-29T22:26:43.1279714+05:00",
  "completedAt": "2026-10-07T22:49:54.4592541+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PRs #250/#252 are SDEV-357 AI-chat fixes and do not touch apps/api app.ts, auth middleware or organization routes",
  "changeRequest": {
    "provider": "github",
    "id": "253",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/253",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-372-clinic-permission",
    "title": "fix(api): platform admins can open an unassigned clinic's organization routes (SDEV-372)",
    "updatedAt": "2026-10-07T17:50:03Z",
    "mergedAt": "2026-10-07T17:50:00Z",
    "closedAt": "2026-10-07T17:50:00Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-372: Clinic Permission issue

## Summary
<!-- engineering-memory:summary:start -->
Platform admins got 403 on /v1/organizations/* in unassigned clinics; registered validateManagementClinic for those routes. PR #253 against dev.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Platform admin acting in an unassigned clinic got 403 from /v1/organizations/* (Clinic settings page failed to load).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
/v1/organizations/* was not registered with validateManagementClinic, so the generic validateActingClinic refused any clinic outside allowedClinics.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. app.use("/v1/organizations/*", validateManagementClinic) plus an app.test assertion (failed 403 before, 200 after).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- api app/management tests 50 pass; typecheck pass; biome clean; one subagent security review: safe (pattern also matches bare list/create, harmless).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-07T22:42:54.5418784+05:00 — Task claimed.
- 2026-10-07T22:49:50.1300295+05:00 — Marked completed by the user with PR #253 open against dev (not yet merged).
- 2026-10-07T22:49:54.4592541+05:00 — Task closed as completed: Fix delivered in PR #253; user marked the task complete.
- 2026-12-29T22:26:43.1279714+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-372: a platform administrator acting in a clinic they are not assigned to got 403 from `/v1/organizations/*`, so the clinic's organization pages failed to load ("Clinic settings didn't load").

- `/v1/organizations/*` now runs `validateManagementClinic`, like `/v1/memberships`, `/v1/kiosk` and the form routes already do.

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (not run locally; CI runs the full suite)
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes (no doc change needed)
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [ ] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (no lifted code)

- New assertion in `apps/api/tests/app.test.ts`: an unassigned platform admin's `GET /v1/organizations/managed` with `X-Summit-Clinic` returns 200. It failed with 403 before the fix.
- `bun test tests/app.test.ts tests/management` in `apps/api`: 50 pass, 0 fail
- `bun run typecheck`: pass; Biome on the two edited files: clean

## Architecture and security impact

- Only a user who is both platform admin and project admin can select an unassigned clinic, and only one in the same project with a `urn:summit:clinic` identifier (`verifyPlatformAdminClinic`).
- Assigned clinics and requests without the header behave as before.
- Every organization handler still checks scope on the `:id` itself (`requireScope`, or `requirePlatformAdmin` for create, default templates and archive/restore).
- The pattern also matches the bare `/v1/organizations` list and create routes; neither reads the acting clinic, so the header has no effect there.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/253?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793987129&installation_model_id=432349&pr_number=253&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F253&signature=37b14ca72f28a78c5875efa60058e99e3234b18708de00503ff9b90123abe572"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
