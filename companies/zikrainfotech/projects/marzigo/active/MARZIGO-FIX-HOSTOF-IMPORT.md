<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FIX-HOSTOF-IMPORT",
  "title": "Fix main typecheck: one hostOf import in site service",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/hostof-import",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/fix-hostof-import",
  "claimId": "a3ff3834-e4e1-423b-93ee-83b2f15ab460",
  "startedAt": "2026-12-03T16:50:02.0837077+05:00",
  "updatedAt": "2026-12-03T11:57:04Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 571 does not touch the site service. PR 537 (draft since Nov 27) edits a wording regex in site/service.ts, not its imports.",
  "changeRequest": {
    "provider": "github",
    "id": "572",
    "url": "https://github.com/marzigo/marzigo/pull/572",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/hostof-import",
    "title": "Site: use the shared hostOf so main typechecks again (D872)",
    "updatedAt": "2026-12-03T11:57:04Z",
    "mergedAt": null,
    "closedAt": null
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
- 2026-12-03T16:50:02.0837077+05:00 — Task claimed.
- 2026-12-03T16:57:53.7259341+05:00 — PR 562 merged after PR 569 and re-added a private hostOf; main failed typecheck with a duplicate identifier.,Removed the site copy; service and connection use @cmo/core/http. Biome and core typecheck clean; PR 572 opened.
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
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798891023&installation_model_id=444514&pr_number=572&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F572&variant=prove_it_works&signature=15bd333a37acccaa976bb8b0b101b607e1f81a15255c18f18e9a39f7e593a853"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/572?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
