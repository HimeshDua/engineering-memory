<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FIX-HOSTOF-IMPORT",
  "title": "Fix main typecheck: one hostOf import in site service",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/hostof-import",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/fix-hostof-import",
  "claimId": "a3ff3834-e4e1-423b-93ee-83b2f15ab460",
  "startedAt": "2026-12-03T16:50:02.0837077+05:00",
  "updatedAt": "2026-12-03T16:42:21Z",
  "completedAt": "2026-12-03T12:09:59Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 571 does not touch the site service. PR 537 (draft since Nov 27) edits a wording regex in site/service.ts, not its imports.",
  "changeRequest": {
    "provider": "github",
    "id": "572",
    "url": "https://github.com/marzigo/marzigo/pull/572",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/hostof-import",
    "title": "Site: use the shared hostOf so main typechecks again (D872)",
    "updatedAt": "2026-12-03T12:11:35Z",
    "mergedAt": "2026-12-03T12:09:59Z",
    "closedAt": "2026-12-03T12:09:59Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-FIX-HOSTOF-IMPORT: Fix main typecheck: one hostOf import in site service

## Summary
<!-- engineering-memory:summary:start -->
Main typechecks again: the site code uses the one shared hostOf, so every PR CI can pass.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Main failed its typecheck: packages/core/src/site/service.ts imported hostOf twice after PRs 569 and 562 merged, so every pull request's CI failed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
PR 569 moved hostOf to @cmo/core/http (D872) while PR 562 added a private copy in site/hosts.ts. Each passed CI alone and git saw no conflict; no typecheck ran after merging main into PR 562.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 572 (0bbb2011): removed the site copy; site/connection.ts, site/service.ts and site/index.ts use hostOf from @cmo/core/http.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site/connection.ts, hosts.ts, service.ts, index.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local: core, app and web typecheck clean; 96 site tests pass.
- PR 572 check job passed; main CI on 0bbb2011 passed. Its e2e and MCP Inspector failed only because the merge deleted the Preview mid-run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T16:50:02.0837077+05:00 — Task claimed.
- 2026-12-03T16:57:53.7259341+05:00 — PR 562 merged after PR 569 and re-added a private hostOf; main failed typecheck with a duplicate identifier.,Removed the site copy; service and connection use @cmo/core/http. Biome and core typecheck clean; PR 572 opened.
- 2026-12-03T17:20:57.1615159+05:00 — PR 572 merged; main CI on 0bbb2011 passed. Its own e2e and MCP Inspector failed only because the merge deleted the Preview mid-run.
- 2026-12-03T12:09:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

Main fails its typecheck since PR 562 merged (`f6029a6a`):

```
packages/core/src/site/service.ts(3,10): error TS2300: Duplicate identifier 'hostOf'.
packages/core/src/site/service.ts(5,60): error TS2300: Duplicate identifier 'hostOf'.
```

PR 569 (D872) made one `hostOf` in `@cmo/core/http` and pointed `site/service.ts` at it. PR 562 merged after it and still added its own `hostOf` in `site/hosts.ts`, imported in the same file. Every PR based on main now fails CI.

## What changed

- `site/hosts.ts`: the private `hostOf` copy is gone.
- `site/service.ts` and `site/connection.ts` use `hostOf` from `../http/host`, as D872 says.
- `site/index.ts` no longer re-exports `hostOf`. Nothing imported it from there.

The shared helper also trims spaces and returns null for an empty host. Site callers now read an address the same way the other D872 callers do. The shared helper imports nothing, so it adds no import loop.

## How to test

- `pnpm run typecheck` in `packages/core` passes.
- CI on this PR goes green.

## Checks run

- Biome on `packages/core/src/site/`: clean.
- `pnpm run typecheck` in `packages/core` (src and test): clean.
- Not run locally: Vitest. CI runs it.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/572?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
