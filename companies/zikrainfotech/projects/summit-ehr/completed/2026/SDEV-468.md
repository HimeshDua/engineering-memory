<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-468",
  "title": "Archived organization should not display in the clinic dropdown",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-468-archived-clinic-switcher",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-468-archived-clinic",
  "claimId": "4b4c9240-012e-4f8a-ba90-6ed4f4486e32",
  "startedAt": "2026-10-29T16:45:39.7517333+05:00",
  "updatedAt": "2026-12-29T22:26:31.9531903+05:00",
  "completedAt": "2026-10-29T19:17:56.3205285+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Listed PRs are unrelated umbrellas and dependency bumps; none touch the clinic switcher or archived clinics.",
  "changeRequest": {
    "provider": "github",
    "id": "510",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/510",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-468-archived-clinic-switcher",
    "title": "SDEV-468: archived organizations leave the clinic switcher",
    "updatedAt": "2026-10-29T14:05:42Z",
    "mergedAt": "2026-10-29T14:05:40Z",
    "closedAt": "2026-10-29T14:05:40Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-468: Archived organization should not display in the clinic dropdown

## Summary
<!-- engineering-memory:summary:start -->
Archived organizations never appear in the clinic switcher; members whose only clinic is archived are refused sign-in with a clear message, and platform admins can still View an archived organization read-only.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The switcher listed every assigned clinic, archived ones included, so an archived clinic could still be chosen and opened.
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
- 2026-10-29T16:45:39.7517333+05:00 — Task claimed.
- 2026-10-29T16:48:00.0495402+05:00 — Root cause: clinicOptionsForOrganizations never read Organization.active, and the admin archive action did not refresh the shell's clinic list.
- 2026-10-29T16:48:03.0474611+05:00 — Fix: drop archived clinics (keep all if every clinic is archived), replacementClinic moves the shell off a no-longer-offered clinic, archive announces clinics-changed. Server access to archived clinics unchanged (writes already blocked).
- 2026-10-29T16:48:07.1350239+05:00 — Checks: authenticated-caller test (8 pass, failing-first), typecheck, biome lint+format on edited files. No browser check (stack not started). Commit 18ed72047 on fix/sdev-468-archived-clinic-switcher, not pushed.
- 2026-10-29T17:34:56.7332609+05:00 — Scope widened by user: non-admin session drops archived clinics and 403s when none are left; switcher never lists archived (or unread) clinics; Admin Organizations View action opens a clinic as acting clinic, archived stays read-only.
- 2026-10-29T17:35:03.5005068+05:00 — Codex deep review found 2 real issues (unread clinics offered while loading; View failed for organizations newer than the session), both fixed; focused re-review found none.
- 2026-10-29T17:35:10.5198728+05:00 — Checks: app.test.ts 29 pass; web auth-state, clinic-switcher, authenticated-caller, app-sidebar, organization-status-update 31 pass; typecheck; biome lint+format on edited files. No browser check. Commit amended on fix/sdev-468-archived-clinic-switcher, not pushed.
- 2026-10-29T18:01:57.6844076+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-468-after-*.png (5 files; 05 uses a mocked /v1/session 403). Side stack for this branch on :3008 left running.
- 2026-10-29T19:17:51.9079085+05:00 — Marked complete at the user's request with PR #510 open for review; side stack on :3008 still running for the user's own check.
- 2026-10-29T19:17:56.3205285+05:00 — Task closed as completed: Archived organizations leave the switcher, non-admins are refused sign-in, platform admins can View archived read-only; PR #510.
- 2026-12-29T22:26:31.9531903+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

SDEV-468. An archived organization stayed in the clinic switcher, and members could still open it.

- **Members who are not platform admins.** `/v1/session` leaves archived clinics out. With none left, sign-in is refused with a 403: "Your organization has been archived, so you can't sign in. Ask your Summit administrator." The existing sign-in error screen shows it.
- **Switcher.** It never lists an archived clinic, for any role. It also leaves out a clinic whose record is still loading or could not be read, because that clinic may be archived.
- **Admin > Organizations.** A new View action opens the organization as the acting clinic and goes to Schedule. Archived ones stay read-only through the existing write blocks; to edit, restore first. The switcher shows that clinic with an "Archived" label.
- **Live update.** Archiving or restoring announces the clinics-changed event, so the switcher updates without a reload.

## Decisions

- **Platform admins keep archived clinics in their session**, so View can open them. Only the switcher hides them.
- **A platform admin can choose a clinic newer than their session.** The API already lets platform admins act in any clinic of the project. `setActingClinic` now matches that and adds the clinic to the session's list, so View works for an organization another admin just created.
- **Accepted trade-off.** The API middleware still accepts an archived clinic in `X-Summit-Clinic` for reads. Blocking it would need an Organization read on every request, and no screen reaches it now. Writes stay blocked.

## Review notes

- `unarchivedClinics` uses one Medplum search with `_id` plus `active=false`. The API test uses a fake client, so the combined search on a real Medplum is worth one manual check.
- Codex (Astra, high effort) found two issues: unread clinics offered while loading, and View failing for newer organizations. Both are fixed, and a second pass found nothing.
- Checks run: `apps/api/tests/app.test.ts` (29 pass). Web: auth-state, clinic-switcher, authenticated-caller, app-sidebar and organization-status-update (31 pass). Typecheck and biome lint are clean. No browser check yet.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/510?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795870165&installation_model_id=432349&pr_number=510&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F510&signature=d1b6e1e7af8b9d5070290ec4d7ef02c5ab9d6a3fbd1cb070b1dced3b4d079dab"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
