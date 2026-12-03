<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-192",
  "title": "Display Email verification code as toaster on local dev",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-192-local-sign-in-code",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/thecmo-192",
  "claimId": "c0fe6000-5057-47b3-9dff-c8dfa636ce16",
  "startedAt": "2026-12-03T22:13:31.8936506+05:00",
  "updatedAt": "2026-12-03T17:44:08Z",
  "completedAt": "2026-12-03T17:44:08Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Possible overlaps are this task's own pre-claim branch dev/sign-in-code-local and its worktree; no other work",
  "changeRequest": {
    "provider": "github",
    "id": "595",
    "url": "https://github.com/marzigo/marzigo/pull/595",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-192-local-sign-in-code",
    "title": "THECMO-192: Display email verification code as toaster on local dev",
    "updatedAt": "2026-12-03T17:44:08Z",
    "mergedAt": "2026-12-03T17:44:08Z",
    "closedAt": "2026-12-03T17:44:08Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-192: Display Email verification code as toaster on local dev

## Summary
<!-- engineering-memory:summary:start -->
On local runs the email sign-in code now shows in the terminal and in a toast on the sign-in page.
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
- 2026-12-03T22:13:31.8936506+05:00 — Task claimed.
- 2026-12-03T22:14:13.2619936+05:00 — Added showCodeLocally to createAuth (dev only): logs code, returns devCode in send-code reply; sign-in page toasts it.,Checks: sign-in.test.ts 34 passed; tsc core/app/web clean; biome clean.,Draft PR #595 opened against main.
- 2026-12-03T22:44:23.0805024+05:00 — Codex gpt-6.2-sol high review: no findings.,CI build and Preview passed; PR 595 squash-merged into main as 5e7a851c (e2e and MCP Inspector were still running at merge).
- 2026-12-03T17:44:08Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-192

## What changed
On local runs (`ENVIRONMENT=dev`), the email sign-in code now shows in two places:
- **Terminal:** the `cmo-app` worker prints `Sign-in code for <email>: <code>`.
- **App:** the send-code reply carries `devCode`, and the sign-in page shows it in a toast for 60 seconds.

This works even when SES secrets are set locally. Before, a real address went through SES and the code was in no log.

Previews, staging and production are unchanged. The flag is `showCodeLocally`, set only when the environment is `dev`.

## How to test
1. `pnpm dev`, open `/app/sign-in`, enter any email, ask for a code.
2. The code shows in the terminal and in a toast. Enter it to sign in.

Test: `apps/app/test/auth/sign-in.test.ts` checks the reply carries the code on dev and not on a Preview.

## Checks run
- `vitest run test/auth/sign-in.test.ts` (apps/app): 34 passed.
- `tsc --noEmit` for packages/core, apps/app, apps/web: clean.
- Biome on the 4 changed files: clean.

## Follow-ups
- No e2e test added: the toast appears only on local runs, and e2e on Previews would not see it.


<!-- engineering-memory:change-description:end -->
