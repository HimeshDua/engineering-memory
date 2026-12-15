<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LIBRARY-FILE-NAME-DASH",
  "title": "Library: no dash before a file extension",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/library-file-name-dash",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "0839bf40-2946-431e-af31-8248bc69960b",
  "startedAt": "2026-12-15T09:25:41.2229006+05:00",
  "updatedAt": "2026-12-15T09:18:07Z",
  "completedAt": "2026-12-15T09:18:07Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Small cleanFilename fix found while checking audit report read_url; no other task touches keys.ts",
  "changeRequest": {
    "provider": "github",
    "id": "753",
    "url": "https://github.com/marzigo/marzigo/pull/753",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/library-file-name-dash",
    "title": "Library: no stray dash before a file extension (D1170)",
    "updatedAt": "2026-12-15T09:18:10Z",
    "mergedAt": "2026-12-15T09:18:07Z",
    "closedAt": "2026-12-15T09:18:07Z"
  }
}
engineering-memory:metadata:end -->

# LIBRARY-FILE-NAME-DASH: Library: no dash before a file extension

## Summary
<!-- engineering-memory:summary:start -->
Downloaded Library files no longer get a stray dash before the extension (a site audit report downloads as ...-2026-12-14.md, not ...-2026-12-14-.md); the audit report read_url naming an older item was checked and is correct.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Seen in the staging audit loop: a site audit report's read_url named an older Library item's key path, and its download name ended in '-.md'.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
read_url: not a bug; two same-day audits with the same results write identical bytes (report shows the date only) and the Library dedupes by sha256 per business, so both items share the first item's R2 object. Dash: cleanFilename turned the ')' before '.md' into '-' and trimmed dashes only at the very end.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1170: cleanFilename trims dashes before the extension and after the 120-character cut,uploadKey keeps an already clean name so a multipart upload begun before the deploy keeps its key,Kept: shared read_url key path for identical bytes (dedupe design; delete keeps shared objects)
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. keys.ts cleanFilename: trim dash before the extension and after truncation,2. keys.ts uploadKey: keep a CLEAN_NAME as is
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Staging: both kababjees audits share one key; downloaded report shows only the date, so bytes match,core Library, forms files, share and audit tests 279/279 then 174/174 after the upload rule; app library and share 66/66, library-import 39/39; tsc and Biome clean,Both new test lines fail on the code before their fix
- CI check job passed on 5ce8e6951 (12m); merged with a merge commit on Himesh's yes
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T09:25:41.2229006+05:00 — Task claimed.
- 2026-12-15T09:25:42.0262744+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T09:25:46.8807424+05:00 — Task rebound: Session worktree is the working tree; planned path was never created
- 2026-12-15T09:18:07Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Downloaded Library files no longer get a stray dash before the extension (D1170).

- **File names.** `cleanFilename` turned a symbol just before the extension into a dash. A site audit report named "Site audit of example.com (2026-12-14).md" downloaded as `...-2026-12-14-.md`, and "Rye Loaf (1).JPG" as `Rye-Loaf-1-.JPG`. Now they are `...-2026-12-14.md` and `Rye-Loaf-1.JPG`. A name cut to 120 characters ends with no dash either.
- **Uploads in flight.** A multipart upload stores its cleaned name and builds its key again from it for each part. `uploadKey` now keeps a name that is already clean, so an upload begun before this deploy still finds its key.
- **Stored files.** Nothing moves. Reads use the key saved in each version row.

## Checked, kept as is

A site audit report's `read_url` can name an older Library item's key path. On staging, two kababjees.com audits on one day both pointed at the first item's file. The report shows only the date, so two same-day audits with the same results write the same bytes, and the Library stores the same bytes once per business (sha256 dedupe). The link opens the right content, and deleting either item keeps the shared file while the other uses it.

## Review notes, kept as is

- A double extension such as `a (1).tar.gz` still keeps one dash (`a-1-.tar.gz`). Widening the rule would rename more files for a rare case.
- `uploadKey` keeps any name made of safe characters. Every caller cleans the name first.

## How to test

- `pnpm test --filter @cmo/core` (`library`): the "keys" test covers both fixes. Each new line fails on the code before its fix.
- Checks run:
  - core Library, forms files, share and site audit tests
  - app Library, uploads, file route and share tests, and `library-import`
  - core typecheck (source and tests) and Biome on the changed files

Release note: `changes/fix-library-file-name-dash.md`.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/753?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
