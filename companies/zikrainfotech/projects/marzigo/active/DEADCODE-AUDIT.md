<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "DEADCODE-AUDIT",
  "title": "Remove unused web dependencies and retired skipped tests",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/deadcode-cleanup",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/deadcode-audit-eae0d2",
  "claimId": "b6bb5e72-2296-4134-87f9-077ef622aa97",
  "startedAt": "2026-12-16T15:03:00.5194878+05:00",
  "updatedAt": "2026-12-16T15:27:26.3456271+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 764, 770 touch neither apps/web/package.json nor the workspace tests; earlier cleanup tasks covered CSS and test data, not these items",
  "changeRequest": {
    "provider": "github",
    "id": "772",
    "url": "https://github.com/marzigo/marzigo/pull/772",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "chore/deadcode-cleanup",
    "title": "Remove unused web dependencies and the tests skipped since D847",
    "updatedAt": "2026-12-16T10:26:59Z",
    "mergedAt": null,
    "closedAt": null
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Full check before: typecheck 20/20, Biome 2917 files, tests green when run alone (core, jobs, skills 5 s timeouts under load); build and contracts pass,After removal: frozen install, typecheck, Biome, 18/19 test tasks (jobs schedule timeout, passes alone 11/11), build with web cache miss pass,Independent Sonnet read-only review: no problems in 5 risk areas
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T15:03:00.5194878+05:00 — Task claimed.
- 2026-12-16T15:03:01.7440712+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T15:03:05.4814825+05:00 — Task rebound: Desktop session works in its own worktree
- 2026-12-16T15:27:26.3456271+05:00 — Draft PR 772 open; CI pending; handoff: mark ready after the draft check job is green
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. This is a cleanup.

- **Web app dependencies:** removes `better-auth`, `@tanstack/react-table` and `react-hook-form` from `apps/web/package.json`. No web file imports them.
  - Sign-in still works the same way. The web app calls Better Auth over HTTP at `/api/auth` (`apps/web/src/lib/api.ts`), and `cmo-app` keeps its own `better-auth`.
  - The Activity table stopped using `@tanstack/react-table` in the 2026-12-08 Forms and Contacts redesigns.
  - `packages/ui` uses `react-hook-form` in `form.tsx` and lists it in its own dependencies, so the web entry was a duplicate.
- **Tests:** deletes 16 tests skipped since D847 (14 `it.skip` in `workspace.test.ts`, 2 `describe.skip` in `workspace-google-composio.test.ts`). They covered Google Docs, Sheets and Slides, which answer "not available" since D847, and they never ran. The `skipIf(RETIRED)` cases stay, because they run for the live workspace tools.
- **D1197** in `docs/decisions.md` records both choices.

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
- An independent read-only review checked for hidden imports, `@cmo/ui` resolution of `react-hook-form`, peer dependencies and shared test setup. It found no problems.

## Follow-ups

- The retired Docs, Sheets and Slides route code and screens (kept by D847 for a later card) now have no tests. If those tools are not coming back, remove that code in its own PR.
- Some local test timeouts (`@cmo/jobs` schedule, `@cmo/core` library chat file, `@cmo/skills` build) fail at 5 s when the machine is busy. Not changed here.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800008819&installation_model_id=444514&pr_number=772&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F772&variant=prove_it_works&signature=d514e2c85a4d663269f52198b65f93cf506f268b6f04a717cb3f220ad8cd9cf7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/772?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
