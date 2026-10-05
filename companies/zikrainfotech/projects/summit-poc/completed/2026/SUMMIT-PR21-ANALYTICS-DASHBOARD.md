<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-PR21-ANALYTICS-DASHBOARD",
  "title": "Analytics dashboard redesign only",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/analytics-dashboard-redesign-only",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\analytics-dashboard-redesign-only",
  "claimId": "fcc47597-2dd2-432f-88ed-99011fb3a867",
  "startedAt": "2026-08-21T23:21:05.3872079+05:00",
  "updatedAt": "2026-08-25T12:40:17Z",
  "completedAt": "2026-08-25T12:40:17Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Focused Analytics-only successor to superseded combined PR #6. Placeholder binding is required because the real Git worktree pre-existed the memory record.",
  "changeRequest": {
    "provider": "github",
    "id": "21",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/21",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/analytics-dashboard-redesign-only",
    "title": "feat(analytics): redesign the clinic operational dashboard",
    "updatedAt": "2026-08-25T12:40:17Z",
    "mergedAt": "2026-08-25T12:40:17Z",
    "closedAt": "2026-08-25T12:40:17Z"
  }
}
engineering-memory:metadata:end -->

# SUMMIT-PR21-ANALYTICS-DASHBOARD: Analytics dashboard redesign only

## Summary
<!-- engineering-memory:summary:start -->
Verified PR 21 review feedback, fixed shared table usage and unused stat-card types, resolved two stale Cursor threads, and expanded PR metadata.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The original combined Analytics plus Reputation PR #6 had too many lines of code for reviewers to analyze reliably. Analytics therefore needs an isolated change request containing only the Analytics dashboard scope.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- PR #21 is the sole delivery path for the Analytics dashboard redesign. Do not copy fixes back to PR #6 or use the combined worktree. Keep Reputation dashboard work out of this branch; it belongs to PR #20.
- Retain public getAssistantInsightSummary in this PR because it predates the redesign and external callers are unknown; audit removal separately.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. aa354e7d uses shared ShadCN table primitives for provider rows and deletes unused composite stat-card interfaces.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Scope: Analytics dashboard UI, Analytics-specific backend/export/report code, and directly relevant tests. Branch feat/analytics-dashboard-redesign-only; canonical worktree .worktrees/feat/analytics-dashboard-redesign-only; PR https://github.com/Summit-EHR/summit-poc/pull/21.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 15 focused Bun tests passed across four Analytics files; touched-file Biome passed; git diff --check passed; remote head equals aa354e7d.
- Full lint passed across 2,952 files; full typecheck passed; full test rerun passed 7,137 tests with 0 failures; GitHub Checks passed and PR is conflict-free with zero unresolved review threads.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-21T23:21:05.3872079+05:00 — Task claimed.
- 2026-08-21T23:21:52.4879978+05:00 — Task rebound: Bind the new focused record to the verified pre-existing analytics-only branch and canonical worktree after placeholder claim.
- 2026-08-21T23:22:29.9046528+05:00 — Focused record created from the split decision. Verified live mapping on 2026-08-21: PR #21 is open against dev, branch HEAD and origin are 29ecd79076847503f6593a59e53387b791a56bb0.
- 2026-08-25T15:51:44.1395965+05:00 — Task resumed.
- 2026-08-25T15:59:40.8391486+05:00 — PR 21 has zero open review threads. CI fails on files outside the PR because the branch is 28 commits behind origin/dev. Rebase and co-author cleanup both require explicit force-with-lease approval.
- 2026-08-25T16:16:52.3346769+05:00 — Rebased the seven PR commits onto origin/dev 9ce484c4, normalized all author and committer metadata to Himeshz360 without co-author trailers, pushed guarded history rewrite, and retained the pre-existing generated api.d.ts ordering change locally and uncommitted.
- 2026-08-25T12:40:17Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

- Redesigns the clinic Analytics page while preserving the `analytics.read` access gate.
- Adds a page-owned header with the organization timezone, patient volume, intake completion, no-show rate, patient rating, acquisition sources, visit types, outcomes, and provider activity.
- Keeps CSV and PDF exports aligned with the dashboard metric set.

## Removed from Analytics

This redesign removes payer mix, assistant insights, the registration funnel chart, and the old channel, intake, and feedback cards. Patient rating still links to Reputation.

These removals are intentional. Product confirmation that clinics no longer need these views on Analytics remains required before merge.

## Review decisions

- Retains the public `getAssistantInsightSummary` query because it predates this PR and may have callers outside this repository. No in-repository UI calls it. Audit external usage before removing it in a follow-up.
- Uses the shared ShadCN table primitives for the provider list.
- Removes unused composite stat-card interfaces.
- Restores the shared chart card used by Reputation and keeps years in year-spanning date labels.

## Verification

- `bun test` on four focused Analytics test files. 15 tests passed.
- Biome check on the two touched files.
- `git diff --check`.
<!-- engineering-memory:change-description:end -->
