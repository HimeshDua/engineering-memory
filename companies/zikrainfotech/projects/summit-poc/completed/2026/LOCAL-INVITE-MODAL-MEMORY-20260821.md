<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "LOCAL-INVITE-MODAL-MEMORY-20260821",
    "title":  "Document invite modal and check-in CI follow-through",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/invite-modal-provider-setup",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktree\\invite-modal-provider-setup",
    "claimId":  "d0685e51-e865-4345-85f2-2f955b67b911",
    "startedAt":  "2026-08-21T15:11:58.5726464+05:00",
    "updatedAt":  "2026-08-21T15:13:39.3025243+05:00",
    "completedAt":  "2026-08-21T15:13:39.3025243+05:00",
    "fixCount":  3,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "CLI claim is blocked by exact git-worktree match on this existing branch. Documents finished invite-modal work and PR 10. Distinct from analytics and editor tasks. Closed INVITE-PROVIDER-SETUP is the prior empty record for the same work.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# LOCAL-INVITE-MODAL-MEMORY-20260821: Document invite modal and check-in CI follow-through

## Summary
<!-- engineering-memory:summary:start -->
Remove the extra Provider setup alert from the workspace team invite modal, then fix the CI check-in resume import failure.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The team invite modal showed a redundant Provider setup alert. CI later failed because Bun on Linux could not import a named export from the use-client check-in wizard.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
InviteMemberModal rendered ProviderSetupNotice for provider person types even though the person-type tooltip already covered that context. The CI failure was a client-module export drop, not an invite-modal logic bug.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Delete ProviderSetupNotice instead of shortening it; the person-type tooltip already explains provider context.
- Keep invite mutation, fields, and both info-icon tooltips unchanged.
- Move hasSufficientConsentToResumeLive into check-in-resume.ts so Linux Bun can import it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Removed ProviderSetupNotice and the personType watch from invite-member-modal.tsx.
2. 2. Updated invite modal tests to assert the alert copy is gone and the tooltip remains.
3. 3. Extracted check-in resume consent helper and retargeted check-in-wizard-resume tests.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Workspace team invite modal on settings/workspace/team.
- src/components/settings/team/invite-member-modal.tsx and its test.
- check-in-resume.ts, check-in-wizard.tsx, and check-in-wizard-resume.test.tsx.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Invite modal tests passed. Check-in tests 89 passed. Full bun test 7004 passed locally before the CI helper extract; after extract, full suite had one flaky generateChartNotePdf timeout that passed in isolation.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-21T15:11:58.5726464+05:00 — Task claimed.
- 2026-08-21T15:13:23.0322401+05:00 — Pushed f3dbc3d7 and 8c2e973f on fix/invite-modal-provider-setup. PR 10 is the live change request.
- 2026-08-21T15:13:39.3025243+05:00 — Task closed as completed: Invite modal alert removed and check-in CI import helper shipped on PR 10.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Remove the team invite Provider setup alert. Move check-in resume consent helper out of the client wizard so CI can import it.
<!-- engineering-memory:change-description:end -->
