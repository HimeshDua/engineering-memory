<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-SETTINGS-REDIRECT",
  "title": "Send staff from Settings pages they can't use to one they can",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-settings-redirect",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-settings",
  "claimId": "f30bd961-5a7e-409f-9974-88a66ec3f0ea",
  "startedAt": "2026-11-18T16:58:40.4868568+05:00",
  "updatedAt": "2026-11-18T12:27:18Z",
  "completedAt": "2026-11-18T12:27:18Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to SDEV-539-865 found by its role sweep; touches settings-shell and the navigation context only",
  "changeRequest": {
    "provider": "github",
    "id": "914",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/914",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-settings-redirect",
    "title": "SDEV-539: Send staff from a Settings page they can't open to one they can",
    "updatedAt": "2026-11-18T12:27:18Z",
    "mergedAt": "2026-11-18T12:27:18Z",
    "closedAt": "2026-11-18T12:27:18Z"
  }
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
- 2026-11-18T12:27:18Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Staff who open a Settings page their role can't use now land on their own first Settings page. Before, they got the Settings frame with an "Access restricted" notice.

## Issue

Related to #865, the same problem in Settings. Found by opening every Settings page as each test role.

## Screenshots

| Before (provider on `/settings/hours`) | After (same address, lands on My availability) |
|---|---|
| <img width="480" alt="Before: Access restricted notice" src="https://github.com/user-attachments/assets/06c4ece3-db9a-4731-84ca-229ed9e58265" /> | <img width="480" alt="After: My availability" src="https://github.com/user-attachments/assets/334761a3-2758-4945-b89b-2c70eb5f22d0" /> |

## What changed

- **Settings shell.** A restricted page now replaces the route with `settingsHref(context)`, the same page `/settings` sends each role to. Provider and support staff land on My availability, front desk on Clinic info.
- **Navigation context.** New `settled` field, false until the portal features read answers or fails. Patient messages' permission depends on that read, so the shell waits for it and draws nothing meanwhile. Without this, front desk would be sent away from Patient messages, which they may open.
- **The notice.** Stays only for someone with no Settings page at all.

## Review notes

- Before this change, 16 Settings pages showed the notice for providers and support staff, 15 for front desk, and 2 for admins.
- `settled` is optional on `NavigationContext`. Contexts built elsewhere, as in tests, leave it unset and never redirect.
- Independent of the #865 PR. They touch different files.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/enable-autofix?expires=1797596087&installation_model_id=432349&pr_number=914&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F914&signature=7b9c028b1104e7adc2053671d6a708ee444cb53c4d66e822e929cb4a975ce59c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/914?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
