<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-DEPS",
  "title": "Fix zod and other dependency advisories",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/deps-zod-advisories",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-deps",
  "claimId": "b44f1b9f-dae2-40c4-a2e8-b7d43116b2a4",
  "startedAt": "2026-12-14T16:10:58.2562112+05:00",
  "updatedAt": "2026-12-14T17:03:07.6057736+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix set of 2026-12-14, one area per branch. Matches are keyword hits: sibling LAUNCH-* tasks own other areas and files, PR 599 is the business-link connect flow, and the historical records are closed.",
  "changeRequest": {
    "provider": "github",
    "id": "717",
    "url": "https://github.com/marzigo/marzigo/pull/717",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "launch/deps-zod-advisories",
    "title": "Launch deps: lift zod, hono and transitive copies past their advisories",
    "updatedAt": "2026-12-14T12:01:56Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LAUNCH-DEPS: Fix zod and other dependency advisories

## Summary
<!-- engineering-memory:summary:start -->
Production dependencies no longer carry a high or critical advisory: zod and hono updated on every request path, transitive copies lifted by overrides.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Launch audit 2026-12-14: pnpm audit --prod showed 1 critical and 8 high, including zod below 4.6.6 (memory exhaustion) on every MCP tool input; hono below 4.13.16 had middleware-skip advisories.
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
1. zod 4.6.5 to 4.6.7 in app, core, adapters, catalog, contracts,hono 4.13.13 to 4.13.23 in cmo-app, cmo-jobs, cmo-public,pnpm-workspace overrides: cross-spawn 7.1.2, dompurify 3.5.1, seroval 1.6.11, undici 8.12.4, zod 4.6.7 (D1097)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm audit --prod: 0 critical, 0 high (5 moderate, all build or dev only),tsc --noEmit: contracts, catalog, adapters, core (+test), jobs, public, app (+test), web all pass,pnpm contracts: no drift, 272 tools,vitest: contracts 16/16, app security/guards 10/10, connector protocol and routing 16/16
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:10:58.2562112+05:00 — Task claimed.
- 2026-12-14T16:10:58.7313245+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:03:07.6057736+05:00 — Draft PR passed the check job and is marked ready for review; Preview e2e runs next.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Production dependencies no longer carry a high or critical advisory (launch audit fix 10, D1097).

- zod 4.6.5 to 4.6.7 in apps/app, packages/core, adapters, catalog and contracts. Below 4.6.6, zod can exhaust memory on oversized collections, and the MCP server checks every tool input with it.
- hono 4.13.13 to 4.13.23 in cmo-app, cmo-jobs and cmo-public. Before 4.13.16, hono can skip wildcard middleware for some route sets and let `mount()` forward a path past middleware. The auth and origin guards are middleware.
- `pnpm-workspace.yaml` overrides lift transitive copies inside their major version: cross-spawn 7.1.2, dompurify 3.5.1 (replaces the 3.4.17 override), seroval 1.6.11, undici 8.12.4 and zod 4.6.7.

No release note: nothing visible changed.

## How to test

- `pnpm audit --prod`: 0 critical, 0 high. Before: 1 critical, 8 high.
- `pnpm contracts`: no drift.

## Checks run

- `pnpm audit --prod --json`: 0 critical, 0 high, 5 moderate (all build or dev only: esbuild under drizzle-kit, css-what under astro's svgo, astro's Node image endpoint).
- `tsc --noEmit` for packages/contracts, catalog, adapters, core (and its test config), apps/jobs, apps/public, apps/app (and its test config) after `wrangler types`, and apps/web: all pass.
- `node packages/catalog/scripts/generate.ts`: "No drift: 272 tools, 42 generated files match the schemas and the catalog."
- Vitest: packages/contracts 16 of 16; apps/app `test/security/guards.test.ts` 10 of 10; `test/connector/protocol.test.ts` and `routing.test.ts` 16 of 16.
- Not run locally: the full `pnpm check`. The check job runs it.

## Follow-ups

- The MCP Inspector (dev dependency) keeps hono 4.13.13 through `@hono/node-server`. It never ships.
- Moderate advisories left are build or dev only (listed above).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799840186&installation_model_id=444514&pr_number=717&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F717&variant=show_it_working&signature=021d3a777ac607aeb9792ce6c0a1e6cb9ddd787e588f38b7690a8c8697afe35e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/717?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
