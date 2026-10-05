<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "SDEV-139-B2-ORG-OFFBOARDING",
    "title":  "Super Admin org export then delete",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/sdev-139-org-offboarding",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\sdev-139-org-offboarding",
    "claimId":  "cc3500c2-9dd3-4e64-badc-cb927c898013",
    "startedAt":  "2026-08-24T17:47:35.7573869+05:00",
    "updatedAt":  "2026-08-28T19:57:21.4046243+05:00",
    "completedAt":  "2026-08-28T19:57:21.4046243+05:00",
    "fixCount":  5,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct from analytics/reputation dashboard records and their worktrees. This task is SDEV-139 B2 only: Super Admin offboarding export then org purge. No shared feature branch or open change request for org delete.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# SDEV-139-B2-ORG-OFFBOARDING: Super Admin org export then delete

## Summary
<!-- engineering-memory:summary:start -->
Hardened Super Admin organization offboarding with broader designated-record-set exports, shared storage ownership, registry-derived export gating, bounded purge retries, failed-state recovery, archive retention, post-delete navigation, and a 15-minute latest-completed-export requirement. Delivered on feat/sdev-139-org-offboarding and merged as PR #28.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Greptile/Cursor reviews claimed archive deletion, thin zip, missing-blob unlock, patient-only canDelete, leftover inboxRecipientStates, scheduler churn, and Settings crash on getOffboardingState.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Storage ownership and DRS eligibility were duplicated across patient purge, org purge, export collection, and validators. Org purge had no bounded failure state, so permanent step errors left disabled clinics locked in active retry.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- After purge, keep a deletedOrganizations row with orgId, name, slug, and deletedAt so a later Super Admin page can list deleted clinics and join auditLogs by orgId. Do not keep the live organizations document.
- Fail export when any document blob is missing. Gate delete on orgNeedsOffboardingExport (patients, appointments, intake, forms, templates, packets, clinical tables). Keep latest zip; skip orgOffboardingExports in purge. Isolate Danger zone in OffboardingCardBoundary.
- Kept patient graph traversal separate from the ordered org tenant sweep, while sharing declarative storage ownership. Derived export gating from the executable tenant purge registry with explicit DRS exclusions. Excluded orgBillingAccounts because it contains Stripe credential material. Used a nested Convex mutation so failed purge steps roll back while the outer mutation persists attempts and error state.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. After requestDelete succeeds, Super Admin is sent to /admin/organizations with router.replace so they do not stay on the deleted clinic page.
2. Kept the completed offboarding zip after purge; export now includes medications, allergies, immunizations, problems, treatment plans, encounters, session documents, messages, and prescriptions; inboxRecipientStates is purged; org purge waits 15s when a patient purge job is already running.
3. Added shared storage ownership collection across patient purge, message cleanup, export packaging, and org purge; added missing intake and referral artifact cleanup; expanded DRS exports and registry-derived gating; added five-attempt failed state, error visibility, Super Admin retry, and failed-state UI; removed unused ownership lists, manual validator literals, unused purgePhase query, and fixed the button dark invalid-ring class.
4. Branch comment audit found zero comments or suppressions introduced by this branch. Removed one duplicate forms export-gate test and redundant direct-state assertions while preserving distinct clinical, billing, registry, blob cleanup, and retry contracts.
5. Deletion and offboarding state now require the latest export job to be completed within 15 minutes. Older completed exports and older completions superseded by pending, running, or failed jobs do not unlock delete. Updated the operator error and technical documentation.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Organization export and purge orchestration, shared storage ownership, patient and message cleanup, Super Admin offboarding UI, organization documentation, and focused offboarding tests across offboardingExport.ts, purge.ts, storageOwnership.ts, and organizations.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Removed invalid feedbackResponses reviewed row via convex import --replace. Convex functions pushed. Browser: empty clinic delete completed with activate lock and audits kept; Sunrise delete gated until export. Purge indexes fixed. Patient export-then-delete not finished (1MiB package limit on large clinics).
- bunx biome check on edited offboarding files clean. bun test convex/model/organizations/__tests__/offboarding.test.ts 5 pass including forms-without-patients requires export and inboxRecipientStates/archive retention on empty delete.
- Focused offboarding and patient purge tests passed 24/24; patient messaging tests passed 44/44; touched-file Biome and git diff --check passed. No typecheck, build, server, or browser validation was run. Latest origin/dev has pre-existing committed-branch conflicts in convex/schema.ts and generated API declarations; this working diff overlaps none of the files changed on dev.
- Final focused run passed 68 tests across organization offboarding, patient purge, and patient messaging with 268 assertions. Final touched-file Biome and git diff --check passed.
- Scoped Biome passed on 25 branch-edited files. Focused post-cleanup and post-commit suites passed 67 tests with 265 assertions. Repository typecheck passed. git diff check, commit check, final comment scan, and clean worktree checks passed.
- Confirmed the regression test failed before the freshness rule and passed afterward. Focused offboarding suite passed 12 tests with 81 assertions; touched-file Biome and git diff check passed. No typecheck, build, browser, or server checks run.
- Post-delivery verification on 2026-08-27: Biome checked the 3 edited TypeScript files with no fixes; focused offboarding suite passed 12 tests, 0 failures, 81 assertions; bun run typecheck passed; git status remained clean.
- GitHub confirms feat/sdev-139-org-offboarding merged via PR #28 on 2026-08-27.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-24T17:47:35.7573869+05:00 — Task claimed.
- 2026-08-24T18:01:09.5057053+05:00 — Task resumed.
- 2026-08-27T15:33:05.9734370+05:00 — Feedback blockers and high-value deduplication implemented locally. Uncommitted and unpushed. Remaining production follow-ups are chunked or size-bounded export, authenticated expiring download with audit and retention, export freshness, and richer audit CSV.
- 2026-08-27T15:57:18.5119018+05:00 — Committed as 7d0b1114 fix: harden organization offboarding cleanup with Himeshz360 author and committer identity. Commit not pushed.
- 2026-08-27T16:10:29.4894497+05:00 — Pushed commit 7d0b1114 to origin/feat/sdev-139-org-offboarding with remote parity verified.
- 2026-08-27T16:47:58.5591183+05:00 — Committed stale-export guard as 43d805a6 after rebasing onto remote merge 3385465b. Corrected both author and committer to Himeshz360 and pushed with an exact lease; remote parity and clean worktree verified.
- 2026-08-27T16:50:47.8204827+05:00 — Resolved Greptile stale-export feedback: organization deletion and offboarding state now require the latest completed designated-record-set export to be no older than 15 minutes; newer pending, running, failed, or stale completed exports do not unlock deletion. Added focused stale-export regression coverage and updated platform-admin organization documentation. Delivered as commit 43d805a62adba92cf3f8315b3e4324f51d0268a7 on feat/sdev-139-org-offboarding and pushed to origin.
- 2026-08-28T19:57:12.0329311+05:00 — Live GitHub refresh 2026-08-28: PR #28 merged 2026-08-27T12:25:14Z (https://github.com/Summit-EHR/summit-poc/pull/28). Record stayed in_progress because no change-request was bound before merge.
- 2026-08-28T19:57:21.4046243+05:00 — Task closed as completed: PR #28 merged on 2026-08-27; Super Admin org export-then-delete is delivered.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
