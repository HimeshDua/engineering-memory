<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-CHECK-SPEED",
  "title": "Apply test migrations in one batch and trim check job deps",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/check-job-speed",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-check-speed",
  "claimId": "dbdeb8a5-c077-48c6-82dc-57bc2fc26e1e",
  "startedAt": "2026-12-14T16:57:34.8548991+05:00",
  "updatedAt": "2026-12-14T13:43:43Z",
  "completedAt": "2026-12-14T13:43:43Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "733",
    "url": "https://github.com/marzigo/marzigo/pull/733",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "infra/check-job-speed",
    "title": "Infra savings: faster app test setup, app tests skip web-only changes, 2 vCPU main check (D1112, D1113)",
    "updatedAt": "2026-12-14T13:43:46Z",
    "mergedAt": "2026-12-14T13:43:43Z",
    "closedAt": "2026-12-14T13:43:43Z"
  }
}
engineering-memory:metadata:end -->

# INFRA-CHECK-SPEED: Apply test migrations in one batch and trim check job deps

## Summary
<!-- engineering-memory:summary:start -->
The check job spends less time loading test modules, and a web app, landing or design system change no longer reruns every app test.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1112: setup is module loading (migrations 0.6 s of 24 s per file); prebundle npm packages with Vitest's SSR optimizer in app, jobs and public; migration squash rejected (under 1 percent).
- D1113: @cmo/app#test depends on explicit package builds without web and www; landing-build readers move to @cmo/app#test:site; main's cache dry run lists both tasks; main-push check job on 2 vCPU.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- App file modules 2,282 to 1,086; subset setup median 178 to 147 s (noisy); jobs 273 to 222 s; 44 app files, 9 public, 18 db pass; Sonnet review: one P3 (main dry run dropped test:site cache) fixed.
- Rebased on 04f0a1fbe: guard and headers tests 13 passed, testing tsc 0, biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:57:34.8548991+05:00 — Task claimed.
- 2026-12-14T16:57:35.3547344+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T18:14:02.9751971+05:00 — Draft PR 733 open; check job watcher running; merge with a main merge first (log files conflict after each merge).
- 2026-12-14T18:43:31.4883247+05:00 — Merged to main with a merge commit after a main merge (ci.yml and package.json merged cleanly) and a fresh green check job.
- 2026-12-14T13:43:43Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why
The check job spent 3,423 s in app test setup against 759 s in the tests themselves, and a web, landing or design system change reran every app test (infra audit CHK-01, CHK-02, DEP-04).

## What changed
- **Setup is module loading, not migrations (D1112).** Measured per app test file: the migrations take about 0.6 s of about 24 s of setup. Squashing them would save under 1 percent, so this pull request leaves them alone.
- The app, jobs and public test configs prebundle their npm packages with Vitest's SSR dependency optimizer (`packages/testing/src/prebundle.ts`). An app test file now loads 1,086 modules instead of 2,282; a jobs file loads 745 instead of 1,316.
- **App tests wait only on the builds they read (D1113).** `@cmo/app#test` depends on adapters, catalog, contracts, core, db and search. A change to `apps/web`, `apps/www` or `packages/ui` keeps its cache.
- The three tests that read the landing build (ask-above-copy, med-spas-page, pricing) run in a new task, `@cmo/app#test:site`, which still waits on every build. `pnpm test` runs both tasks.
- A guard test (`apps/app/test/turbo-tasks.test.ts`) fails when the dependency list misses a workspace package, or when another test file reads the landing build.
- The main-push check job runs on 2 vCPU; pull requests keep 4 vCPU. Main only builds there, since the pull request already ran the tests.

## How to test
- The CI check job on this pull request runs `pnpm test`, which now includes `test:site`.
- Turbo dry runs: edits to `apps/web/src/main.tsx`, a `packages/ui` file and `apps/www/src/pages/404.astro` leave the `@cmo/app#test` hash unchanged; edits to `apps/www/src/data/home.ts`, `apps/web/index.html` and a core file change it.

## Numbers
Measured locally on a busy machine (load 4 to 13 on 8 cores), so wall times are noisy. Compare this pull request's check job time with a recent one.
- 12-file app subset, setup median: 178 s before, 147 s after.
- Jobs, 48 files, setup: 273 s before, 222 s after (one run each).

## Follow-ups
- About 1,040 workspace source modules per app file still load one by one. The next lever is a bigger runner or sharding the app tests (audit CHK-03, CHK-04).

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/733?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
