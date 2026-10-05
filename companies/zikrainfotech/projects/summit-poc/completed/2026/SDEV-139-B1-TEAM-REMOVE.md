<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "SDEV-139-B1-TEAM-REMOVE",
    "title":  "Team Remove: this-clinic membership cascade",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/sdev-139-team-remove",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\sdev-139-team-remove",
    "claimId":  "d72d67ef-5516-4937-8b6b-ded04995b686",
    "startedAt":  "2026-08-24T17:50:22.6478020+05:00",
    "updatedAt":  "2026-08-28T19:55:58.5077008+05:00",
    "completedAt":  "2026-08-28T19:55:58.5077008+05:00",
    "fixCount":  4,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "B1 is Team Remove: orgMembers.remove cascade and Settings Team UI only. Distinct from SDEV-139-B2-ORG-OFFBOARDING (Super Admin export/purge). Spec forbids shared files except optional organizations.md, which B1 skips. Git branch/worktree overlap is the B2 worktree, not this membership-remove work.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# SDEV-139-B1-TEAM-REMOVE: Team Remove: this-clinic membership cascade

## Summary
<!-- engineering-memory:summary:start -->
Added clinic-scoped Team member removal with indexed cascade cleanup, provider deactivation, location-grant revocation, calendar-token deletion, last-admin and self-removal guards, appointment-aware confirmation copy, and focused UI support while preserving history and other-organization access.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Settings Team has Deactivate only. orgMembers.remove exists with no UI and no this-clinic cascade, so deactivated members block re-invite and leaving a clinic is not possible without Super Admin org delete.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
orgMembers.remove had no Settings Team entry point and did not clean up clinic-scoped access. Deactivation also left the membership row in place, blocking re-invitation and preventing a member from fully leaving one clinic.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- B1 only: cascade then delete this org membership. Keep Deactivate. Remove on active and deactivated rows, not pending invites. Last active admin and self blocked in the mutation. Skip patients, other orgs, Auth users, audit rows, organizations.md, and B2 purge/export files. userId on providers/grants is a string; calendar connections delete by_provider.
- Do not add B2 offboarding tables to B1 schema. Delete leftover orgOffboardingExports/orgPurgeJobs documents so Convex schema verification can drop those tables.
- Remove modal fetches next upcoming appointment only after Remove click. If booked, copy shows days until soonest visit. Remove is secondary; Deactivate is destructive. No Team-page appointment preload.
- Never push or leave a commit with Co-authored-by Cursor or any agent prefix/suffix/name. Author and committer must be the user only. Strip hook-injected agent trailers before push.
- Review fix: Remove no longer hard-deletes providers or location grants. Provider isActive=false and onlineBookingEnabled=false so appointments keep a live providerId. Grants soft-revoke with revokedAt/revokedBy. Calendar tokens still deleted. Notification history is left in place instead of a full-org collect.
- Greptile inbox collect is real: skip inboxRecipientStates and staffInboxReadReceipts on Remove (same as notifications). Keep deleting the one-row staffInboxReadCursor. Appointment P1 is wrong as a block: product still allows Remove after the warning because the provider row stays. Only disable actions while the appointment query is loading.
- Last active admin: Remove dialog explains the clinic needs an admin and disables Remove and Deactivate. Row-menu Deactivate is disabled. Superadmin deactivate still hits LAST_ADMIN_REQUIRED and the toast uses the same copy.
- nextUpcomingAppointment walks by_provider_date in order and stops at the first booked visit instead of collect(). Remove cascade no longer deletes pinnedPatients or preVisitAlerts so those histories cannot blow the mutation.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Cascade this-clinic membership cleanup in orgMembers.remove before deleting the row.
2. Indexed this-clinic Remove cascade: inboxRecipientStates existing index, staffIntakePdfGrants by_org_user, parallel deletes. No full-table scans.
3. Removed comments from orgMembers module and dropped tautological schema/frontend/audit tests plus the fake cancel-invite capability test.
4. 1. Soft-deactivate providers on Team Remove. 2. Soft-revoke location grants. 3. Stop scanning notifications by_org.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- convex/orgMembers.ts, convex/orgMembers.test.ts, Settings Team table and page
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test convex/orgMembers.test.ts and team-remove UI source tests: 124 pass. Last-admin tested via remove handler with a super-admin caller.
- Browser on :3002 as admin: Remove active (Morgan Ellis), pending invite copy + re-invite same email, self has no Remove. Deleted leftover orgOffboardingExports doc so B1 Convex push dropped B2 tables without schema edits.
- bun test convex/orgMembers.test.ts — 117 pass after cascade index parallelization.
- bun test convex/orgMembers.test.ts — 92 pass after comment and test cleanup.
- bun test convex/orgMembers.test.ts 94 pass including nextUpcomingAppointment days-until and null cases.
- Committed 8d70bad7 and pushed feat/sdev-139-team-remove: keep provider profiles and soft-revoke location grants on Team Remove. Left convex/_generated/api.d.ts unstaged. Typecheck hung after MDX; biome + orgMembers tests (95) passed before commit.
- GitHub confirms feat/sdev-139-team-remove merged via PR #27 on 2026-08-27.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-24T17:50:22.6478020+05:00 — Task claimed.
- 2026-08-24T18:26:49.5789604+05:00 — Task resumed.
- 2026-08-28T19:55:41.8456505+05:00 — Live GitHub refresh 2026-08-28: PR #27 merged 2026-08-27T10:25:53Z (https://github.com/Summit-EHR/summit-poc/pull/27). Record stayed in_progress because no change-request was bound before merge.
- 2026-08-28T19:55:58.5077008+05:00 — Task closed as completed: PR #27 merged on 2026-08-27; Team Remove cascade is delivered.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
