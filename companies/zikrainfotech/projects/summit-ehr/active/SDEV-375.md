<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-375",
  "title": "Use Toast instead of Banners",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-375-toast-feedback",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-375-toast-feedback",
  "claimId": "7f992c61-a649-4c72-a5b1-6fc2787efd7e",
  "startedAt": "2026-10-08T14:20:33.0120609+05:00",
  "updatedAt": "2026-10-08T14:40:01.6964063+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 250 (ai-chat QA) and 182 (python deps) do not touch action-feedback banners",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
