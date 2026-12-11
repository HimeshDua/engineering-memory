<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-SITE-SEARCH",
  "title": "Site search reports files it could not read",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-228-site-search",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-thecmo-228-site-search",
  "claimId": "59274cb3-1775-4877-a5de-08c84bf89a83",
  "startedAt": "2026-12-10T22:27:32.8989937+05:00",
  "updatedAt": "2026-12-10T23:14:59Z",
  "completedAt": "2026-12-10T23:14:59Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228 audit 2026-12-10; separate problem and branch",
  "changeRequest": {
    "provider": "github",
    "id": "696",
    "url": "https://github.com/marzigo/marzigo/pull/696",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-228-site-search",
    "title": "THECMO-228: Say when a website search missed files, and list old values left after an edit",
    "updatedAt": "2026-12-10T23:19:40Z",
    "mergedAt": "2026-12-10T23:14:59Z",
    "closedAt": "2026-12-10T23:14:59Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-SITE-SEARCH: Site search reports files it could not read

## Summary
<!-- engineering-memory:summary:start -->
Website search now says when some files could not be read, and after a link, email or phone change it names the pages that still show the old value.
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
- 2026-12-10T22:27:32.8989937+05:00 — Task claimed.
- 2026-12-10T23:14:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `site_files` now says when it could not read every file. GitHub can refuse or drop a file read (a rate limit, for example). Before, that looked like "not on the site". Now the result has `incomplete` and `files_unread`.
- After an exact find and replace in `site_write` (a link, email or phone number), Marzigo searches the draft for the old value. It also checks a link without its scheme and without "www.". Other pages that still hold it come back in `old_value_left` (page words, at most 10, no file paths), with a note to ask the owner. If some files could not be read, `left_check_incomplete` is true.
- Decision D1060 and a progress line are added. Catalog row, contract and OpenAPI are regenerated.

## Why
In production a changed YouTube link left the old channel in the page's JSON-LD, and nothing told the AI or the owner.

## How to test
- `packages/core`: `pnpm exec vitest run test/site/site.test.ts` (78 passed)
- `apps/app`: `pnpm exec vitest run test/github/site-tools.test.ts` (28 passed; workerd printed a hung-request notice at exit, all tests passed)
- Typecheck: `tsc --noEmit` in `packages/core`, `packages/catalog`, `apps/app` (clean)
- `pnpm contracts`: no drift (272 tools, 42 generated files)

## Merge notes
Merged `origin/main`. Conflicts were only in `docs/decisions.md` and `docs/progress.md`; took main's files and re-added this branch's lines. D1060 is free on every `origin/*` branch.

## Follow-ups
- None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/696?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
