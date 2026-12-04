<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-SOCIAL-STEPS-E2E",
  "title": "social-steps e2e: a connect link that names the business starts its connect",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/social-steps-e2e",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/social-steps-e2e",
  "claimId": "32e6d1b6-dcac-4b87-8c95-884b51d8ea04",
  "startedAt": "2026-12-04T01:08:38.2525187+05:00",
  "updatedAt": "2026-12-04T08:47:37Z",
  "completedAt": "2026-12-04T08:47:37Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches the social test or social pages; this fixes a test broken on main since PR 571",
  "changeRequest": {
    "provider": "github",
    "id": "604",
    "url": "https://github.com/marzigo/marzigo/pull/604",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/social-steps-e2e",
    "title": "Fix social-steps e2e: read network from the router (D930)",
    "updatedAt": "2026-12-04T08:51:38Z",
    "mergedAt": "2026-12-04T08:47:37Z",
    "closedAt": "2026-12-04T08:47:38Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-SOCIAL-STEPS-E2E: social-steps e2e: a connect link that names the business starts its connect

## Summary
<!-- engineering-memory:summary:start -->
A link from the AI that opens Social connections with a business and a network starts the connect again, so the social-steps e2e passes.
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
- None recorded.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T01:08:38.2525187+05:00 — Task claimed.
- 2026-12-04T01:18:31.2680552+05:00 — Root cause: TanStack Router writes the browser address a microtask after its state; zernio.tsx read window.location, still saw business, and never took network.,Fix (D930): read searchStr from useRouterState and replace through router.history; commit f728b512 on fix/social-steps-e2e.,Checks: biome, web tsc, switch-guards unit 5/5; e2e on a local stack: social-steps 4/4, zernio-connect 13/13, accounts 2/2, item-links 2/2 (one flaky miss on first run, passed 3 of 3 reruns and on the old stack).,Handoff: committed locally, not pushed; no PR yet.
- 2026-12-04T08:47:37Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
A link from the AI that opens Social connections with a business and a network starts the connect again. `tests/connections/social-steps.e2e.ts` has failed since PR 571.

Root cause: TanStack Router updates its own state at once, but writes the browser address one microtask later. After the shell removed `business`, `zernio.tsx` read `window.location`, still saw `business`, and waited for a change that had already happened. The connect never started.

Fix (D930): the page reads `network` and `account` from the router location (`useRouterState`) and removes `network` through `router.history`, the same way the app shell removes `business`. The `biome-ignore` for `window.history` is gone.

## How to test
- `pnpm exec biome check apps/web/src/pages/zernio.tsx`, web `tsc`, `switch-guards` unit test (5 of 5).
- e2e on a local stack built from this branch: `social-steps` 4 of 4, `zernio-connect` 13 of 13, `accounts` 2 of 2, `item-links` 2 of 2.
- Before the fix, on a stack without it, the social-steps test ended on `/app/connections/social?network=instagram` with no connect.

## Screenshots
No visual change.

## Follow-ups
- `tests/files/item-links.e2e.ts` ("a Library link opens in its business and leaves the address clean") failed once locally, then passed 3 of 3 reruns, and passes on a stack without this change. It may be the same router timing in the app shell's `business` strip. Not changed here.

## Spec questions
None.

<!-- engineering-memory:change-description:end -->
