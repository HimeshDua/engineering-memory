<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "PR73-LEGACY-ELIGIBILITY",
    "title":  "Preserve legacy eligibility reports during packet preparation",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/sdev-223-intake-orchestration",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\sdev-223-intake-orchestration",
    "claimId":  "a6d63068-3c99-4aa0-a75a-12c702b9da94",
    "startedAt":  "2026-09-11T20:20:57.9939530+05:00",
    "updatedAt":  "2026-09-14T13:53:16Z",
    "completedAt":  "2026-09-14T13:53:16Z",
    "fixCount":  5,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Focused review correction for PR 73 within the already recorded SDEV-223 stack.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "73",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/73",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "feat/sdev-223-intake-orchestration",
                          "title":  "feat(intake): orchestrate submission and eligibility",
                          "updatedAt":  "2026-09-14T13:53:26Z",
                          "mergedAt":  "2026-09-14T13:53:16Z",
                          "closedAt":  "2026-09-14T13:53:16Z"
                      }
}
engineering-memory:metadata:end -->

# PR73-LEGACY-ELIGIBILITY: Preserve legacy eligibility reports during packet preparation

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 73 review. loadIntakePdfData threw on a missing consent or card URL and always treated stale form-upload refs as fatal. That undid #72. Patient and staff Download PDF failed when one attachment was missing.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The orchestration branch dropped the live-path filter and the strictResponseUploadImages flag. getPacketPreparationData already rejects missing required consents. Live export callers share the helper and must stay lenient.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Restore origin/dev skip on missing consent and card URLs. Pass strictResponseUploadImages only from getPacketPreparationData. Keep unsubmitted export blocked.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Removed packet-preparation metadata as a proxy for eligibility provenance. Legacy eligibility is now identified by missing payment choice and request fingerprint, so export initialization cannot hide a valid historical verified report.
2. Restored the live PDF skip for missing consent and ID/insurance URLs. Restored strictResponseUploadImages for packet preparation only. Updated module tests to prove live skip versus prep throw.
3. Removed 1,400 lines of self-implemented wizard tests while retaining the tests that invoke production helpers.
4. Unified duplicate new-patient insertion paths in QR intake while preserving contact collision checks and consistent timestamps.
5. Removed three redundant intakeSessions tests: obsolete draft-packet extraction scheduling coverage, duplicated eligibility settlement coverage, and duplicated missing consent blob coverage.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Regression test failed before the production fix because the report became undefined after packet preparation metadata was added. After the fix, all 140 convex/intakeSessions.test.ts tests passed; touched-file Biome and git diff --check passed. No typecheck, build, or browser checks were run.
- Six retained production helper tests passed. Scoped Biome and git diff check passed.
- Intake session suite passed 141 tests. Scoped Biome and diff checks passed.
- Focused Bun run passed 145 cases across intakeSessions and intakeEligibility. Biome and git diff check passed. Local test cleanup remains uncommitted.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-11T20:20:57.9939530+05:00 — Task claimed.
- 2026-09-11T20:21:04.1802144+05:00 — Task rebound: Bind the focused review task to the existing PR 73 worktree.
- 2026-09-11T20:34:14.4785151+05:00 — Committed the verified legacy eligibility export correction as ada1d997e1730d19008f5ceaff365f7e9b751d43 and pushed normally to origin/feat/sdev-223-intake-orchestration. Local and remote heads match; working tree is clean.
- 2026-09-11T21:37:40.8836026+05:00 — Task resumed.
- 2026-09-11T21:42:40.9037633+05:00 — Abdullah review on PR 73 is implemented locally on feat/sdev-223-intake-orchestration. Waiting for Summit to authorize commit and push before thread replies.
- 2026-09-11T21:50:16.6655096+05:00 — Committed 2db482eb8 as Himesh and pushed to origin/feat/sdev-223-intake-orchestration.
- 2026-09-14T16:59:54.1656836+05:00 — Committed and pushed test-only cleanup as 48778c1a0. PR 73 Checks and Greptile Review passed.
- 2026-09-14T13:53:16Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Connects the final ΓÇ£Submit My FormsΓÇ¥ action.
Runs eligibility only after successful submission.
Skips eligibility for self-pay patients.
Regenerates packets after eligibility finishes.
<!-- engineering-memory:change-description:end -->
