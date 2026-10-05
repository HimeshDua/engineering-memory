<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "SUMMIT-PR20-REPUTATION-DASHBOARD",
    "title":  "Reputation dashboard redesign only",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/reputation-dashboard-redesign",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\reputation-dashboard-redesign",
    "claimId":  "1d8d9990-af9a-4f5e-a281-91c150d8760c",
    "startedAt":  "2026-08-21T23:23:25.3708115+05:00",
    "updatedAt":  "2026-08-25T13:23:23Z",
    "completedAt":  "2026-08-25T13:23:23Z",
    "fixCount":  7,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Focused Reputation-only successor to superseded combined PR #6. Placeholder binding is required because the real Git worktree pre-existed the memory record.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "20",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/20",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "feat/reputation-dashboard-redesign",
                          "title":  "Feat/reputation dashboard redesign",
                          "updatedAt":  "2026-08-25T13:23:23Z",
                          "mergedAt":  "2026-08-25T13:23:23Z",
                          "closedAt":  "2026-08-25T13:23:23Z"
                      }
}
engineering-memory:metadata:end -->

# SUMMIT-PR20-REPUTATION-DASHBOARD: Reputation dashboard redesign only

## Summary
<!-- engineering-memory:summary:start -->
Re-reviewed eight reputation dashboard comments against current PR head. Six valid defects are already fixed, the queries.ts naming claim is unsupported, and bounded legacy anonymity remains intentionally fail-closed. PR merge remains blocked by the add/add .greptile/files.json conflict.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Validate Abdullah review feedback on PR 20. Confirmed candidate defects include DST-sensitive rating buckets, a 500-row feed ceiling with a non-terminating load-more control, filtered totals disagreeing with view counts, non-exhaustive AI summary result handling, and an incorrectly scoped first-row dot style. Saved views and operation-file naming require scope and architecture decisions; legacy anonymity requires preserving privacy intent while refining visible submitted-event handling.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Reputation date selections were converted with the viewer browser timezone, while backend timelines used UTC fixed-duration buckets. The organization timezone never owned the range contract.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- PR #20 is the sole delivery path for the Reputation dashboard redesign. Do not copy fixes back to PR #6 or use the combined worktree. Keep Analytics dashboard work out of this branch; it belongs to PR #21.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Resolved TS2322 at the saved-view return boundary by aligning FeedFilters.topics with ReviewTopicValue[] and locationId with Id<locations> or none, and by narrowing persisted topics through a ReviewTopicValue type guard. Runtime filtering and schema behavior are unchanged.
2. 4. Suppressed appointment patientId in review detail when the internal feedback response is anonymous, preserving non-identifying visit context.
3. Added UTC-stable weekly bucketing and a DST regression test.
4. Made Load More terminate at the bounded context total and removed orphaned saved-view and view-count schema, API, contracts, tests, types, and docs.
5. Added exhaustive seven-state AI summary dispositions with correct request ID lifecycle and fixed delivery-dot positioning by row index.
6. Changed reputation ranges to YYYY-MM-DD organization calendar keys, added review.read-scoped server resolution to half-open bounds, used org calendar buckets and prior periods, and formatted dashboard/export timestamps in the org timezone.
7. Pruned branch-only test overhead: deleted exact PDF token tests, removed source-text and styling-class assertions, consolidated top-review and status-transition cases, simplified chart coverage, and centralized repeated review-detail fixtures. Retained distinct security, organization-timezone, DST, pagination, truncation, and row-read coverage.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Scope: Reputation dashboard UI, reputation feed/backend/report code, and directly relevant tests and guides. Branch feat/reputation-dashboard-redesign; canonical worktree .worktrees/feat/reputation-dashboard-redesign; PR https://github.com/Summit-EHR/summit-poc/pull/20.
- Reduced test code by about 227 lines. Also removed unused calendar-range response fields and avoided a redundant organization read when the caller already supplies the organization timezone.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 2026-08-21 typecheck is NOT green at pushed HEAD 1033f445. bun run typecheck exited 1 with TS2322 at convex/feedback/reputationFeed.ts(245,2): listSavedViews returns FeedFilters.topics as broad string[] while feedFiltersValidator requires the controlled review-topic literal union. Fumadocs generation completed first. Git status was unchanged before/after; only the pre-existing modified convex/_generated/api.d.ts remains.
- Typecheck failure resolved at commit 74928fd1349d1f41f2127db72a9a91ed74025e09. Fresh bun run typecheck exited 0; 39 focused reputation/feed/schema tests passed; Biome passed the two touched files; git diff --check passed. Commit pushed to feat/reputation-dashboard-redesign and local/remote SHAs match. Pre-existing convex/_generated/api.d.ts remains unstaged.
- Anonymous patient identity regression completed red-green: focused test first failed with patient-1 and passed after the fix. Reputation feed suites passed 38 tests; Biome checked both touched files; git diff --check passed.
- 51 focused tests passed. Biome and diff checks passed. Independent review found no issues. PR head matches 4412f4c4.
- Focused review suite passed: 48 tests, 109 assertions. Biome passed on 12 relevant files. git diff --check passed.
- Focused Bun verification passed 199 tests with 514 assertions. Biome passed 49 scoped files. Convex codegen completed and git diff checks passed. Browser, build, and full project typecheck were not run.
- Focused branch suite passed: 181 tests and 510 assertions across reputation feed, timezone/DST, UI behavior, layout, and feedback regression tests. Biome passed on 8 cleanup-touched files; git diff --check passed. Typecheck, build, and browser validation were not run.
- Post-merge focused suite passed: 214 tests and 621 assertions across analytics, reputation, timezone/DST, layout, and shared report tokens. Biome passed on the three conflict-resolved files; staged diff check passed; no unmerged paths or conflict markers remain. Merge is staged and intentionally uncommitted because commit authorization was not given.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-21T23:23:25.3708115+05:00 — Task claimed.
- 2026-08-21T23:23:45.3237620+05:00 — Task rebound: Bind the new focused record to the verified pre-existing reputation-only branch and canonical worktree after placeholder claim.
- 2026-08-21T23:24:17.5026548+05:00 — Focused record created from the split decision. Verified live mapping on 2026-08-21: PR #20 is open against dev, branch HEAD and origin are 1033f445208bc2180bec4e8d7ccd9da3e8aef53b. Latest review fixes cover bounded-data disclosure, billing-field authorization, and saved-filter validation.
- 2026-08-21T23:47:26.9660546+05:00 — Committed anonymous reviewer identity protection as d4e81c9b and pushed feat/reputation-dashboard-redesign; local and remote SHA verified equal.
- 2026-08-25T15:02:16.8412923+05:00 — Task resumed.
- 2026-08-25T15:20:58.7238295+05:00 — Added focused red regression coverage for DST weekly buckets, listFeed limits above 500, and seven summary result dispositions. The scoped run failed on all three defects as intended; production fixes remain pending.
- 2026-08-25T15:32:06.3964584+05:00 — Fixes a996c753 and 4412f4c4 pushed to PR 20. Preserved query naming and fail-closed anonymity.
- 2026-08-25T17:35:58.3458273+05:00 — Implementation is complete and remains uncommitted/unpushed because the current request did not authorize Git delivery.
- 2026-08-25T18:00:11.7643798+05:00 — Fetched origin/dev at 55f4a2a8 and prepared a no-commit merge into feat/reputation-dashboard-redesign. Resolved shared conflicts by combining dev visit-row reuse with reputation timezone and previous-calendar-range inputs, retaining both analytics and reputation header behavior tests, and preserving dev shared PDF-token coverage. All prior local timezone and test-cleanup work was restored.
- 2026-08-25T18:09:34.1583257+05:00 — Committed the resolved dev integration and organization-calendar reputation fixes as ecb050fc, authored and committed by Himeshz360 with no co-author or tool attribution, then pushed feat/reputation-dashboard-redesign and verified the remote head matches.
- 2026-08-25T13:23:23Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Redesigned reputation dashboard.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/20"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1789921194&installation_model_id=432349&pr_number=20&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F20&signature=5a595db1542249c08dae00ab9f9f63587d4563eb9d955fa11eabc849844ea43f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
