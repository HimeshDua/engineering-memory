<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "DEADCODE-AUDIT",
  "title": "Remove unused web dependencies and retired skipped tests",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/deadcode-cleanup",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/deadcode-audit-eae0d2",
  "claimId": "b6bb5e72-2296-4134-87f9-077ef622aa97",
  "startedAt": "2026-12-16T15:03:00.5194878+05:00",
  "updatedAt": "2026-12-16T11:12:20Z",
  "completedAt": "2026-12-16T11:12:20Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 764, 770 touch neither apps/web/package.json nor the workspace tests; earlier cleanup tasks covered CSS and test data, not these items",
  "changeRequest": {
    "provider": "github",
    "id": "772",
    "url": "https://github.com/marzigo/marzigo/pull/772",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "chore/deadcode-cleanup",
    "title": "Remove unused web dependencies and the tests skipped since D847",
    "updatedAt": "2026-12-16T11:12:23Z",
    "mergedAt": "2026-12-16T11:12:20Z",
    "closedAt": "2026-12-16T11:12:20Z"
  }
}
engineering-memory:metadata:end -->

# DEADCODE-AUDIT: Remove unused web dependencies and retired skipped tests

## Summary
<!-- engineering-memory:summary:start -->
Removes three web dependencies the app never imported and 16 tests that never ran since D847; nothing users see changes.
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
- D1197: delete D847 skipped tests instead of keeping them skipped; skipIf(RETIRED) cases stay,knip blocked by the permission check; unused exports not audited
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fixed stale e2e: switcher-invites checks the switcher button text; onboarding opens the folded audit line (same edits as PR 768)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Full check before: typecheck 20/20, Biome 2917 files, tests green when run alone (core, jobs, skills 5 s timeouts under load); build and contracts pass,After removal: frozen install, typecheck, Biome, 18/19 test tasks (jobs schedule timeout, passes alone 11/11), build with web cache miss pass,Independent Sonnet read-only review: no problems in 5 risk areas
- Pre-merge Opus review: merge-safe; fixed two facts in D1197 (22 cases, Activity dropped the table 2026-11-29); Recent-list coverage gap noted as follow-up
- PR 772 CI on 25312b87f: check job, Preview, MCP Inspector and e2e all pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T15:03:00.5194878+05:00 — Task claimed.
- 2026-12-16T15:03:01.7440712+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T15:03:05.4814825+05:00 — Task rebound: Desktop session works in its own worktree
- 2026-12-16T15:27:26.3456271+05:00 — Draft PR 772 open; CI pending; handoff: mark ready after the draft check job is green
- 2026-12-16T15:57:37.8889304+05:00 — Merge held: PR 772 e2e red on two known main failures (switcher-invites "invites waiting", onboarding save-a-website); check, Preview, MCP Inspector green; waiting on owner choice
- 2026-12-16T16:12:13.9480290+05:00 — Owner approved merge when fully green; merged with a merge commit pinned to 25312b87f
- 2026-12-16T11:12:20Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. This is a cleanup.

- **Web app dependencies:** removes `better-auth`, `@tanstack/react-table` and `react-hook-form` from `apps/web/package.json`. No web file imports them.
  - Sign-in still works the same way. The web app calls Better Auth over HTTP at `/api/auth` (`apps/web/src/lib/api.ts`), and `cmo-app` keeps its own `better-auth`.
  - Activity stopped using `@tanstack/react-table` on 2026-11-29 (D802). The last uses left with the 2026-12-08 Forms and Contacts redesigns.
  - `packages/ui` uses `react-hook-form` in `form.tsx` and lists it in its own dependencies, so the web entry was a duplicate.
- **Tests:** deletes 22 test cases skipped since D847 (14 `it.skip` in `workspace.test.ts`, 2 `describe.skip` blocks with 8 cases in `workspace-google-composio.test.ts`). They covered Google Docs, Sheets and Slides, which answer "not available" since D847, and they never ran. The `skipIf(RETIRED)` cases stay, because they run for the live workspace tools.
- **D1197** in `docs/decisions.md` records both choices.
- **Two stale e2e tests** that failed on `main` and on this Preview:
  - `tests/auth/switcher-invites.e2e.ts`: the invite count now sits inside the switcher button (" · 2 invites"), so the test checks the button text instead of the removed "2 invites waiting" line.
  - `tests/onboarding/onboarding.e2e.ts`: "Start your audit" is a folded details block until the step is done, so the test opens it first.
  - Both edits match PR 768 line for line, so the two merge cleanly.

No release note: nothing visible changed.

## How to test

- `pnpm i --frozen-lockfile`
- `pnpm check` and `pnpm build`
- `cd apps/app && npx vitest run test/tools/workspace.test.ts test/tools/workspace-google-composio.test.ts` (72 pass)

## Checks run locally

- Frozen-lockfile install: pass.
- Typecheck (20 of 20 tasks), `tsc -p tests`, Biome (2917 files): pass.
- Tests, every package one at a time: 18 of 19 tasks pass. `@cmo/jobs` `test/schedule.test.ts` hit the 5 s timeout under load. It passes alone (11 of 11) and failed the same way on `main` before this change. This PR does not touch `apps/jobs`.
- `pnpm build`: pass. `@cmo/web` rebuilt with a cache miss after the dependency removal.
- After rebasing on `main`: web typecheck, app test typecheck and the two edited test files pass again.
- Two independent read-only reviews (Sonnet, then Opus before merge) checked for hidden imports, `@cmo/ui` resolution of `react-hook-form`, peer dependencies and shared test setup. Neither found a breaking problem; the second fixed two facts in D1197.

## Follow-ups

- The retired Docs, Sheets and Slides route code and screens (kept by D847 for a later card) now have no tests. If those tools are not coming back, remove that code in its own PR.
- Two Recent from Google rules were only asserted in the deleted Sheets and Docs tests: another business never sees your Recent rows, and a failed Recent write never fails the tool. Drive save uses the same `recordGoogleRecent` and could assert both.
- Some local test timeouts (`@cmo/jobs` schedule, `@cmo/core` library chat file, `@cmo/skills` build) fail at 5 s when the machine is busy. Not changed here.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
