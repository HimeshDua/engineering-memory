<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-SEEDED-FRONTEND-LOGIC-20260902",
  "title": "Fix seeded encounter feature and schedule UI gating",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/seeded-frontend-logic",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-poc\\.worktrees\\seeded-frontend-logic",
  "claimId": "ed3a39c5-fa7d-4279-877d-d605df070446",
  "startedAt": "2026-09-02T19:10:02.6069277+05:00",
  "updatedAt": "2026-12-31T23:30:32.1330996+05:00",
  "completedAt": "2026-10-07T22:22:48.9551789+05:00",
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "Reviewed PR #54; it is an unrelated Dependabot transformers update. This task branches from PR #55 because it depends on the compact dev seeder.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-SEEDED-FRONTEND-LOGIC-20260902: Fix seeded encounter feature and schedule UI gating

## Summary
<!-- engineering-memory:summary:start -->
On a clinic without the Encounters feature, staff no longer see a Start Session button that fails; a notice explains why and links super admins to the setting.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Seeded checked-in appointments exposed Start Session, but encounters/sessions:create failed with FEATURE_DISABLED because the compact development clinic had no encounter feature override.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The base dev seeder created encounter and pre-visit workflows without enabling their default-off feature flags. Schedule also rendered encounter actions without consulting resolved org features, and its context-menu path could transition an appointment before encounter creation failed.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Seed only explicit encounter and previsit org overrides instead of isDemo=true, preserve replay timestamps when flags are already healthy, and fail closed in every Schedule entry point while feature state loads or is disabled.
- Keep login seed-button presentation out of fix/dev-seeder-hardening and own its final styling in fix/seeded-frontend-logic.
- The frontend branch must have no effective devSeed fixture or devSeed test diff against dev, even though it was originally stacked on the seed branch.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Added idempotent required-feature reconciliation and completeness checks to seedDevData. 2. Hid Start/View encounter actions and pre-visit content when the corresponding feature is disabled. 3. Guarded calendar navigation and prevented context-menu partial transitions.
2. Added a disabled-Encounters notice to the appointment sheet, with a direct feature-settings link for super admins and ownership guidance for other roles.
3. Replaced saturated waitlist urgency gradients with adaptive semantic background gradients for urgent, normal, and flexible cards so foreground text remains readable in light and dark themes.
4. Restored the dev-seeder branch login panel to its pre-UI state and simplified the UI branch seed action to the standard small outline button without the heavy warning fill, double border, or shadow.
5. Restored convex/devSeed.ts and convex/devSeed.test.ts exactly from dev in the frontend worktree, leaving only auth, Schedule, and feature-settings UI changes.
6. Rebased the published UI branch onto origin/dev as one frontend-only commit; removed inherited devSeed files and history from the branch, while the seed branch separately removed its login styling.
7. Lightened the pending intake-link panel from the full brand gradient to a theme-aware brand-soft tint fading into the card surface, restoring masked-link and icon readability.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- convex/devSeed.ts, convex/devSeed.test.ts, Schedule page, appointment detail sheet, calendar context menu, and Schedule regression test.
- Schedule appointment detail sheet; organization settings tab deep-link resolution; feature switchboard anchor; focused regression tests.
- Waitlist urgency-card visual contrast and its focused regression coverage.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 45 focused dev-seed and Schedule tests passed; 15 feature-flag admin/resolve tests passed; Biome check passed on all six touched files; git diff --check passed. Typecheck, build, and browser validation were not run because they were not requested.
- Biome check passed for 5 touched files; 73 affected tests passed; git diff --check passed. Typecheck, build, and browser validation were not run because they were not requested.
- Focused contrast regression passed; all 17 Schedule tests passed; Biome passed for the 2 touched files; git diff --check passed. Browser, typecheck, and build were not run because they were not requested.
- Auth integration suite passed independently in both worktrees with 56 tests each; Biome passed for the login component in both worktrees; diff checks passed. The dev-seeder working copy matches the parent commit for the login file.
- Confirmed both seeder files match dev byte-for-byte through git diff; frontend diff is 9 tracked files. Biome passed on 10 affected files, 85 targeted tests passed, and git diff --check passed.
- Remote comparison confirms fix/seeded-frontend-logic has no convex/devSeed files and fix/dev-seeder-hardening has no dev-login-panel diff. Both branches are synchronized with origin and both commits show Himesh as sole author and committer.
- Biome passed for the intake session page and git diff --check passed. No focused test exists for this presentation-only row; browser, typecheck, and build were not run because they were not requested.
- Latest local gradient adjustment passed touched-file Biome and git diff --check. Its browser appearance remains unverified because browser validation was not requested.
- Confirmed no process is listening on local port 3003 after shutdown.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-02T19:10:02.6069277+05:00 — Task claimed.
- 2026-09-02T19:18:32.1806966+05:00 — Committed cd876801 as Himesh with no co-author trailer and pushed branch fix/seeded-frontend-logic to origin. Worktree is clean and tracks origin/fix/seeded-frontend-logic.
- 2026-09-02T19:27:58.6567242+05:00 — Task resumed.
- 2026-09-02T19:32:12.8866540+05:00 — Disabled-Encounters sheet guidance is implemented and verified locally. Changes remain uncommitted and unpushed pending explicit authorization.
- 2026-09-02T19:48:32.5222036+05:00 — Branch separation and simplified seed-button styling are complete locally; neither worktree change is committed or pushed.
- 2026-09-02T20:14:51.4774244+05:00 — Seeder removal is prepared locally on fix/seeded-frontend-logic. The remote branch still contains inherited seed commits until explicit commit authorization and push.
- 2026-09-02T20:17:15.2836163+05:00 — Published: UI commit fa938e24 and seed-branch separation commit 0a23875c. A local recovery ref backup/seeded-frontend-logic-before-cleanup-20260902 preserves the pre-rewrite state.
- 2026-09-02T20:31:28.9355472+05:00 — Intake-link gradient contrast fix is complete locally on the frontend branch and remains uncommitted and unpushed.
- 2026-09-02T21:58:05.4242359+05:00 — Latest state: fix/dev-seeder-hardening is pushed at 0a23875c without login UI styling; fix/seeded-frontend-logic is pushed at fa938e24 with no seeder files, plus one local uncommitted intake-link gradient contrast adjustment. The local server is running on HTTPS port 3003.
- 2026-09-02T21:59:34.3559188+05:00 — The local Next development server previously running for the frontend worktree on HTTPS port 3003 has been stopped.
- 2026-10-05T15:05:59.8264465+05:00 — Task rebound: summit-poc moved from the Windows checkout to WSL on 2026-10-05; same branch, worktree recreated at the same commit with its uncommitted changes re-applied
- 2026-10-07T22:22:39.4416015+05:00 — PR #57 https://github.com/Summit-EHR/summit-poc/pull/57 (fix/seeded-frontend-logic at fa938e24) verified merged into dev on 2026-09-07. The leftover uncommitted intake-link gradient tweak is obsolete: that panel no longer exists on dev.
- 2026-10-07T22:22:48.9551789+05:00 — Task closed as completed: PR #57 merged into dev on 2026-09-07; verified live on GitHub.
- 2026-12-31T23:30:32.1330996+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
