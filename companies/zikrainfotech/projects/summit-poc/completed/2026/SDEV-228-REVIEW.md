<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "SDEV-228-REVIEW",
    "title":  "Resolve packet preparation review feedback",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/sdev-228-intake-packet-generation",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\sdev-228-intake-packet-generation",
    "claimId":  "736feb05-c6e9-4eda-a4e1-243b6e4a8fa4",
    "startedAt":  "2026-09-11T19:23:16.4669139+05:00",
    "updatedAt":  "2026-09-11T15:07:48Z",
    "completedAt":  "2026-09-11T15:07:48Z",
    "fixCount":  4,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Existing PR 72 is the focused packet-generation split from the active intake stack. This record covers only review feedback on that branch.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "72",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/72",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "feat/sdev-228-intake-packet-generation",
                          "title":  "feat(intake): add packet generation",
                          "updatedAt":  "2026-09-11T15:08:09Z",
                          "mergedAt":  "2026-09-11T15:07:48Z",
                          "closedAt":  "2026-09-11T15:07:48Z"
                      }
}
engineering-memory:metadata:end -->

# SDEV-228-REVIEW: Resolve packet preparation review feedback

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Completed intake submission did not initialize or schedule packet preparation. Eligibility settlement did not regenerate the pending packet. Shared PDF loading also applied packet-strict attachment failures to on-demand exports, and capture selection omitted canonical secondary insurance images.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Initialize and schedule packet preparation on successful submission, then bump and reschedule generation when eligibility settles.
2. Include current primary and secondary insurance captures while filtering stale or self-pay insurance documents.
3. Keep on-demand exports tolerant of unavailable consent and response-upload blobs while retaining strict rejection in asynchronous packet preparation.
4. Treat canonical insurance_primary_front as satisfying the legacy required insurance-front attachment and add a focused completed-session regression test.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Scoped TypeScript and Biome checks passed. The focused intakeSessions suite passed 88 tests. Diff checking passed. Commit 03c1100eb was pushed normally to PR 72.
- Biome passed for convex/intakeSessions.ts and its test; bun test convex/intakeSessions.test.ts passed 89 tests; git diff --check passed. No typecheck, build, or browser checks were run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-11T19:23:16.4669139+05:00 — Task claimed.
- 2026-09-11T19:23:26.6363737+05:00 — Task resumed.
- 2026-09-11T19:49:59.9812371+05:00 — Committed canonical insurance attachment validation fix as e6e071ba96b1d1f2b0b17d710e3118c526c86db8 and pushed it normally to origin/feat/sdev-228-intake-packet-generation. Local and remote heads match; working tree is clean.
- 2026-09-11T15:07:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Generates intake PDF and JPEG exports.
Includes patient details and uploaded documents.
Includes completed consent signatures.
Displays the appropriate eligibility status.
<!-- engineering-memory:change-description:end -->
