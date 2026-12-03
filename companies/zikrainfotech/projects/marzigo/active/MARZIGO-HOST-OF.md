<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-HOST-OF",
  "title": "One shared bare-host helper in place of six copies",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "refactor/host-helper",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/host-helper",
  "claimId": "28abdf2b-2f45-49ca-bb26-f86d1f2b66d8",
  "startedAt": "2026-12-03T14:33:29.3360783+05:00",
  "updatedAt": "2026-12-03T10:59:26Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Merges copies of the bare-host helper; 562 only moves site's hostOf. The empty refactor/host-of branch was made before the claim by mistake and holds no work.",
  "changeRequest": {
    "provider": "github",
    "id": "569",
    "url": "https://github.com/marzigo/marzigo/pull/569",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "refactor/host-helper",
    "title": "One bare-host helper: hostOf in @cmo/core/http (D872)",
    "updatedAt": "2026-12-03T10:59:26Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-HOST-OF: One shared bare-host helper in place of six copies

## Summary
<!-- engineering-memory:summary:start -->
One shared helper reads a website's bare domain, so addresses typed without https:// now match in listing checks, SEO audit compares and first reports.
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
- D872: hostOf in @cmo/core/http (leaf module, no import loop) replaces six true copies.,Helpers with different rules kept apart: crawler keeps www, Search Console sc-domain, business host needs a dot, rank text parse, signup host check, pixel http only, origin with port, adapters.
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
- Core typecheck clean; core tests 398 pass (first-report, site, visibility, brand); new http-host test 2 pass; app typecheck clean; app tool tests 100 pass (listing-compare, seo-audit, web-media, first-report, review-sites); biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:33:29.3360783+05:00 — Task claimed.
- 2026-12-03T14:49:56.3222409+05:00 — Sol medium review: no findings. PR 569 marked ready.
- 2026-12-03T15:56:12.2094998+05:00 — Task resumed.
- 2026-12-03T16:00:00.7267292+05:00 — Review fix pushed after Sonnet and Astra review: hostOf trims the address, so a listing website with spaces still matches
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Six modules each had a private copy of the same helper: the bare host of a web address. They now share one, `hostOf` in `@cmo/core/http` (D872).

- New: `packages/core/src/http/host.ts`, exported from `@cmo/core/http`. A leaf module, so no import loop.
- Removed copies: `site/service.ts`, `first-report/report.ts`, `visibility/execution.ts` (`hostOfUrl`), `brand/website.ts`, `apps/app/src/tools/listing-check.ts`, `seo-audit.ts` (`siteHost`) and `web.ts`.
- 13 files, +44 / -68.

**One small behaviour change:** listing check, SEO audit compare and the first report now read an address typed without `https://` (such as `copperlineplumbing.example`). Before, those gave nothing, so a match was missed.

**Kept apart on purpose** (different rules, listed in D872): the crawler keeps "www.", Search Console reads `sc-domain:`, a business host needs a dot, rank tracking parses plain text, sign-up sources check a host name, the pixel takes only http and https, origins keep their port, and adapters do not import core.

## How to test

- `pnpm test --filter @cmo/core -- http-host first-report site visibility brand`
- In `apps/app`: `pnpm exec vitest run test/tools/listing-compare.test.ts test/tools/seo-audit.test.ts test/tools/web-media.test.ts test/tools/first-report.test.ts test/tools/review-sites.test.ts`

## Screenshots

None. No screen changes.

## Follow-ups

- When this merges, #562 should import `hostOf` from `../http/host` and drop its copy in `site/hosts.ts`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798882760&installation_model_id=444514&pr_number=569&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F569&variant=run_proof_on_this_pr&signature=a1d25d152118271455cd24f9a91e5577f57ff671c7c9dac77cd2f039eead1698"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-light.svg"><img alt="Run Proof on this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark-3x.png" width="168" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/569?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
