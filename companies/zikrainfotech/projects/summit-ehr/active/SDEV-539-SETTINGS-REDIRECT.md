<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-SETTINGS-REDIRECT",
  "title": "Send staff from Settings pages they can't use to one they can",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-settings-redirect",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-settings",
  "claimId": "f30bd961-5a7e-409f-9974-88a66ec3f0ea",
  "startedAt": "2026-11-18T16:58:40.4868568+05:00",
  "updatedAt": "2026-11-18T17:10:30.3301960+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to SDEV-539-865 found by its role sweep; touches settings-shell and the navigation context only",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-539-SETTINGS-REDIRECT: Send staff from Settings pages they can't use to one they can

## Summary
<!-- engineering-memory:summary:start -->
Staff who open a Settings page their role cannot use now land on their own first Settings page instead of an Access restricted notice.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Found by the SDEV-539-865 role sweep: 16 Settings pages showed Access restricted for providers and support staff, 15 for front desk, 2 for admins, when opened by address.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
SettingsShell drew a restriction notice in place by design; nothing moved the person to a page they may open, though settingsHref already knows it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Redirect in SettingsShell to settingsHref(context), the same target /settings uses.
- Added settled to NavigationContext (portal features read answered or failed) so patient-messages access is known before anyone is moved; nothing is drawn until then.
- Kept the notice only when no Settings page is open to the person.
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
- New settings-shell test: 3 pass; 2 fail on the old shell.
- settings-layout, setup-landing, use-navigation-context tests: 20 pass together with the new one (23).
- biome check (error level) on 4 files and web tsc --noEmit: pass.
- Browser on local :3000: provider -> My availability, front desk -> Clinic info from every restricted page; front desk keeps Patient messages and Notifications; clinic admin unchanged.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-18T16:58:40.4868568+05:00 — Task claimed.
- 2026-11-18T17:10:21.3057241+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-539-settings-redirect-before.png
- 2026-11-18T17:10:25.9275808+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-539-settings-redirect-after.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Related to #865. Settings pages a role cannot use now redirect to that role first Settings page; waits for the late patient-messages permission.
<!-- engineering-memory:change-description:end -->
