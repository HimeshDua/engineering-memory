<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-SEEDER-HARDENING-20260902",
  "title": "Harden and reduce development seed data",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "codex/fix-dev-seeder-hardening",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix\\dev-seeder-hardening",
  "claimId": "a550d0b0-648e-4f3e-b286-875e784b90ca",
  "startedAt": "2026-09-02T16:37:31.2916036+05:00",
  "updatedAt": "2026-09-02T16:49:44.6120447+05:00",
  "completedAt": "2026-09-02T16:49:44.6120447+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct focused cleanup of the canonical dev seeder; historical seeder work is completed and active tasks own different files and behavior.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-SEEDER-HARDENING-20260902: Harden and reduce development seed data

## Summary
<!-- engineering-memory:summary:start -->
Implemented a compact, deterministic, self-repairing development clinic seed locally. The login seed check now validates all required fixtures, and the generated demo data is capped at six patients and two providers with representative workflow states.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The clinic seeder used coarse any-row checks and an early patient-exists exit, so partial databases were reported as complete and could not self-repair. It also generated stale, oversized synthetic history and hardcoded counters.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Keep five login personas, seed six deterministic patients, two providers, six appointments, four intakes, four feedback rows, six notifications, eight inbox items, and primary-care templates only; reconcile every fixture by stable natural key and preserve non-fixture data.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Replaced bulk random clinic generation with compact deterministic fixtures and removed obsolete random-data helpers.
2. Made base feedback and clinic rows replay-safe and repairable, strengthened login completeness checks, and recomputed counters from actual rows.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- convex/devSeed.ts and convex/devSeed.test.ts on local-only branch codex/fix-dev-seeder-hardening in .worktrees/fix/dev-seeder-hardening.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted Bun tests passed: 74 tests, 0 failures across devSeed and seedTemplatePacks suites.
- Biome check completed for both touched files and git diff --check passed; no typecheck, build, browser validation, deployment mutation, commit, or push.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-02T16:37:31.2916036+05:00 — Task claimed.
- 2026-09-02T16:49:39.3488723+05:00 — Implementation is complete in the local-only worktree. Changes remain uncommitted and unpushed, and no Convex deployment was mutated.
- 2026-09-02T16:49:44.6120447+05:00 — Task closed as completed: Implemented and verified locally; intentionally left uncommitted, unpushed, and unapplied to any Convex deployment.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
