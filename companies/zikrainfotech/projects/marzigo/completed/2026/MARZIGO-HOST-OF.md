<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-HOST-OF",
  "title": "One shared bare-host helper in place of six copies",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "refactor/host-helper",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/host-helper",
  "claimId": "28abdf2b-2f45-49ca-bb26-f86d1f2b66d8",
  "startedAt": "2026-12-03T14:33:29.3360783+05:00",
  "updatedAt": "2026-12-03T16:42:21Z",
  "completedAt": "2026-12-03T11:42:39Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Merges copies of the bare-host helper; 562 only moves site's hostOf. The empty refactor/host-of branch was made before the claim by mistake and holds no work.",
  "changeRequest": {
    "provider": "github",
    "id": "569",
    "url": "https://github.com/marzigo/marzigo/pull/569",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "refactor/host-helper",
    "title": "One bare-host helper: hostOf in @cmo/core/http (D872)",
    "updatedAt": "2026-12-03T11:42:43Z",
    "mergedAt": "2026-12-03T11:42:39Z",
    "closedAt": "2026-12-03T11:42:39Z"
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
Six private copies of a bare-host helper behaved differently, so a website typed without https:// did not match in listing checks, SEO audit compares and first reports.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Each module wrote its own host parsing instead of sharing one helper.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D872: hostOf in @cmo/core/http (leaf module, no import loop) replaces six true copies.,Helpers with different rules kept apart: crawler keeps www, Search Console sc-domain, business host needs a dot, rank text parse, signup host check, pixel http only, origin with port, adapters.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 569: one hostOf in @cmo/core/http (lower case, no www., with or without a scheme, trimmed, null when there is no host) replaces six private copies (D872).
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
- 2026-12-03T11:42:39Z — Change request merged.
- 2026-12-03T11:43:05Z — PR 562 merged after this PR and kept its own hostOf in site/hosts.ts, so main failed typecheck with a duplicate import. Fixed by PR 572 (MARZIGO-FIX-HOSTOF-IMPORT), merged 12:09:59Z.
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
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/569?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
