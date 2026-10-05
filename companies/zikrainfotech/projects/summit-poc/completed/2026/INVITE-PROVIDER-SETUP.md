<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "INVITE-PROVIDER-SETUP",
    "title":  "Remove Provider setup notice from team invite modal",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/invite-modal-provider-setup",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\invite-modal-provider-setup",
    "claimId":  "041447ef-5c9b-46a5-9239-0b7e7f1cb0c5",
    "startedAt":  "2026-08-19T19:33:54.1588001+05:00",
    "updatedAt":  "2026-08-19T19:40:25.8543913+05:00",
    "completedAt":  "2026-08-19T19:40:25.8543913+05:00",
    "fixCount":  1,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "PRs 3 (colorful-cards tokens) and 6 (analytics/reputation redesign) share only generic tokens like provider; neither edits invite-member-modal or the team invite Provider setup notice.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# INVITE-PROVIDER-SETUP: Remove Provider setup notice from team invite modal

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Settings > Workspace > Team invite modal shows a Provider setup alert when Person type is Provider. The extra copy is redundant with the Person type tooltip and clutters the form.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
InviteMemberModal renders a dedicated ProviderSetupNotice Alert whenever personType is provider. That notice was added as onboarding copy, not as a required invite field.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Remove the notice component entirely instead of hiding it with CSS. Keep the Person type tooltip so provider clinical-profile context remains on the field that actually chooses the type.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Deleted ProviderSetupNotice and its Alert from InviteMemberModal, including the unused personType watch.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/components/settings/team/invite-member-modal.tsx
- src/components/settings/team/__tests__/invite-member-modal.test.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test src/components/settings/team/__tests__/invite-member-modal.test.tsx — 2 pass, 0 fail
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-19T19:33:54.1588001+05:00 — Task claimed.
- 2026-08-19T19:39:29.9878907+05:00 — Worktree ready at .worktrees/invite-modal-provider-setup on branch fix/invite-modal-provider-setup. Notice removed; tests passing. Not committed.
- 2026-08-19T19:40:25.8543913+05:00 — Task closed as completed: Removed the team invite Provider setup alert in the isolated worktree; focused tests passed. No commit or PR requested.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Remove the Provider setup informational alert from the workspace team invite modal. Provider context stays on the Person type tooltip.
<!-- engineering-memory:change-description:end -->
