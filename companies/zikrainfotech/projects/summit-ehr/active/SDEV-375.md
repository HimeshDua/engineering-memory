<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-375",
  "title": "Use Toast instead of Banners",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-375-toast-feedback",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-375-toast-feedback",
  "claimId": "7f992c61-a649-4c72-a5b1-6fc2787efd7e",
  "startedAt": "2026-10-08T14:20:33.0120609+05:00",
  "updatedAt": "2026-10-08T14:53:22.7679051+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 250 (ai-chat QA) and 182 (python deps) do not touch action-feedback banners",
  "changeRequest": {
    "provider": "github",
    "id": "257",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/257",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-375-toast-feedback",
    "title": "feat(web): report action results with toasts instead of banners",
    "updatedAt": "2026-10-08T09:53:04Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-375: Use Toast instead of Banners

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Admin Organizations and the schedule calendar still showed action results as banners; the rest of the app already used toasts.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Toast only action results; keep dialog/form errors, load errors, access and archived notices, autosave status and deep-link messages inline.,Persistent high-priority toasts for the default-templates recovery and unconfirmed booking; closed when the next action succeeds.,Manage team link becomes a persistent toast action that closes itself; CreatedOrganizationTeamLink replaced by createdOrganizationTeamHref.
- Template library: useTemplateLibrary onActionError option sends failures to a toast; the editor keeps actionError inline. The message is the toast title because one path is a partial success.,Archive and delete dialogs close on failure so the error toast is not hidden behind them.,Calendar success toast titled per action via ACTION_DONE_TITLES.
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
- bun test: organization-status-update, navigation-journey, schedule-load.dom, ui-policy, settings-ui, ui-shell pass,tsc apps/web clean; biome lint and format on edited files clean,Subagent review: fixed persistent action toast and stale error toasts
- New use-template-library hook test (3 cases) plus template, scheduling and org tests: 31+ pass; tsc and biome clean,Second subagent review: no significant issues; fixed toast title and added packet-path test
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-08T14:20:33.0120609+05:00 — Task claimed.
- 2026-10-08T14:31:26.8068604+05:00 — Committed d8de4e1ad on feat/sdev-375-toast-feedback; not pushed, no PR. Follow-ups: template library action errors; calendar done toast says Appointment saved after cancel.
- 2026-10-08T14:40:01.6964063+05:00 — Amended to 2a99936ff with template library and calendar title follow-ups; local dev fast-forwarded to origin/dev. Not pushed, no PR.
- 2026-10-08T14:53:22.7679051+05:00 — Toast layer raised to z-60 above dialogs; commit 9 pushed and PR 257 opened against dev. Browser check of z-60 still owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-375: use toasts instead of banners for action results.

### The issue

- Most pages already confirm actions with toasts: Team, Account, Clinic, Kiosk, Notifications and the patient chart.
- Three places still showed action results as banners at the top of the page:
  - **Admin → Organizations:** create, update, archive, restore and default-template results.
  - **Schedule calendar:** an "Appointment saved." line under the calendar.
  - **Templates library:** archive, restore, delete, pin and duplicate failures.

### The fix

- **Organizations:** every result is a toast now.
  - The "Manage team" link after creating an organization is now the toast's action button. The toast stays until it is closed and closes itself when clicked.
  - "Default templates not added" stays until it is closed, and closes once templates are added.
  - `CreatedOrganizationTeamLink` is replaced by `createdOrganizationTeamHref`.
- **Calendar:** the toast says what happened: booked, rescheduled, cancelled, checked in, no-show or completed. Before, every action said "Appointment saved", even a cancel.
  - "Booking not confirmed" stays until it is closed, and closes on the next booking.
- **Templates library:** `useTemplateLibrary` takes an optional `onActionError`. The library page uses it to show failures as toasts. The editor doesn't pass it, so its inline error is unchanged.
  - Archive and delete dialogs now close when the change fails. Before, a failed archive left the dialog open with the error hidden behind it.
- **Toast layer:** toasts moved from `z-50` to `z-60`, above dialogs and sheets. Before, a toast raised while a dialog was open sat under the dialog's backdrop.

### Kept as banners, on purpose

- A toast reports a finished action. A banner shows the state of the page, so these stay inline:
  - errors inside a dialog or form, where the user fixes the input;
  - load errors, access-denied and archived-clinic notices;
  - intake autosave status, sign-in "code sent", and the calendar's "Appointment unavailable" link message.

## Verification

- `bun test --isolate` on organization-status-update, navigation-journey, schedule-load.dom, the new use-template-library hook test, template-library, library-filters, ui-policy, settings-ui and ui-shell: all pass.
- `tsc -p apps/web/tsconfig.json --noEmit`: clean.
- `biome lint` and `biome format` on the edited files: clean. `bun run lint:css`: clean.
- Not run locally: e2e specs and `make check`; CI runs them. `admin-default-templates.spec.ts` only drops the trailing period from two expected strings.
- No browser check yet. The `z-60` change should be checked by opening a dialog that raises an error toast, such as Add patient.

## Architecture and security impact

- Web only. No API, tenancy, authorization or clinical-data change.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/257?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794045183&installation_model_id=432349&pr_number=257&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F257&signature=0d406d0667e7f69e8a181f85f2fa921d77c59e8c3ed64a3b1c6baa434d53a01c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
