<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-619",
  "title": "Settings pages without a menu entry get no access guard",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-619-settings-guard",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-619",
  "claimId": "811677bb-160f-4ed5-b54a-004246e2b319",
  "startedAt": "2026-11-26T14:56:09.8272145+05:00",
  "updatedAt": "2026-11-26T15:03:51.5684930+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "GitHub issue 721; no open PR touches the settings shell guard",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-619: Settings pages without a menu entry get no access guard

## Summary
<!-- engineering-memory:summary:start -->
Settings pages that are not on the Settings menu now stay closed, and only Summit platform admins open the default note template and form editors.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue 721: SettingsShell matched unlisted settings paths to bare /settings, which has no permission, so they opened for every role; default template editors inherited the clinic manage permission.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The guard reused findNavigationItem, whose /settings entry is a permissionless fallback, so a missing rule meant open.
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
- Repro on dev: unlisted path and default note editor open for clinic admin; after fix both restricted.
- settings-nav and settings-shell tests pass; walk test fails on a dummy unlisted page; web tsc and biome on edited files pass.
- Codex Astra/high review: one real finding (scheduling exception matched descendants), fixed with exact match plus test.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-26T14:56:09.8272145+05:00 — Task claimed.
- 2026-11-26T15:00:53.2915897+05:00 — Fix: nav.ts settingsPageRule + canOpenSettingsPage with an off-menu table (scheduling redirect open, both defaults platform); shell uses it; walk test fails on any settings page.tsx without a rule.
- 2026-11-26T15:03:51.5684930+05:00 — Committed 1683269bf on fix/sdev-619-settings-guard; not pushed, no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
