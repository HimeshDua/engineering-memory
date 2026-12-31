<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-246",
  "title": "Small edits in big website files",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-246-big-file-edits",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-246",
  "claimId": "da2bf4a3-1b13-4611-8947-a33435f8e31f",
  "startedAt": "2026-12-31T19:47:57.2382897+05:00",
  "updatedAt": "2026-12-31T15:36:24Z",
  "completedAt": "2026-12-31T15:36:24Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 is a November branch on the same files and does not change the file size limit, search of big files or the values helper. PRs 599, 928, 929 and 941 touch no website editing code. THECMO-375 and 379 are merged.",
  "changeRequest": {
    "provider": "github",
    "id": "945",
    "url": "https://github.com/marzigo/marzigo/pull/945",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-246-big-file-edits",
    "title": "THECMO-246: Edit website files up to 1 MB",
    "updatedAt": "2026-12-31T15:36:26Z",
    "mergedAt": "2026-12-31T15:36:24Z",
    "closedAt": "2026-12-31T15:36:24Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-246: Small edits in big website files

## Summary
<!-- engineering-memory:summary:start -->
Built, not live yet: an owner's AI can change a few lines in a website file of up to 1 MB (200 KB before), so a blog post that needs a line in a big file can be published. Above 1 MB it says what to do next.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Reported from production on 2026-12-14 by a customer's AI: site.write refused a large blog data file, so each new scheduled post was blocked. Search also skipped files over the limit without saying so.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
FILE_MAX_BYTES in packages/core/src/site/text.ts was 200,000 bytes, set with the first website tools (D778) with no reason recorded, for whole-file writes, edits and search. Raising it alone was unsafe: a helper took 44 s on a 1 MB list, the text cache was limited by files and not by size, and a search skipped large files silently.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1499: 1 MB limit for edits and search (GitHub gives inline text only up to 1 MB), 5 MB of large files per search or draft, no whole-file replace above 200 KB.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Edits, search and undo work for files from 200 KB to 1 MB; larger ones are refused with size, limit and next step,Searches, not found and the old-copies check name the files not read because of size,Per-call text memo and a cache limited by size, so no extra GitHub requests,Two slow helpers are linear now (44 s to 0.3 s on a 1 MB list),The lines shown beside a match always hold the match, also when a post is one long line
2. An edit that would push a file over 1 MB is refused, and large files never take a smaller file's place in a search
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site (service, text, text-cache, values, blocks), apps/app/src/tools/site.ts, packages/testing fake GitHub
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Two Codex (Sol, medium) reviews: 13 points, real issues found and fixed, the rest rejected with a reason,Old and new helpers gave the same answers: values on 1,590 repository files, edits on 8,112 cases
- CI on PR 945 at 4b736eb96: typecheck, lint, all tests and the build passed. None of them ran on the laptop.
- All checks green on 4b736eb96: typecheck, lint, tests, build, Preview, MCP Inspector and e2e (22 passed).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T19:47:57.2382897+05:00 — Task claimed.
- 2026-12-31T19:48:00.5710448+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T19:52:39.8252242+05:00 — Himesh Dua took the ticket on 2026-12-31. Plan: one 1 MB limit for edits and search, a refusal above it that names the size, and a faster value helper.,Open point: the size of the reported file is not known. If it is over 1 MB, this fix does not solve the report.
- 2026-12-31T20:13:35.8838899+05:00 — Draft PR 945 opened. Himesh approved the push, the PR and the merge when green on 2026-12-31. Owed after merge: a person edits a file above 200 KB on staging.
- 2026-12-31T20:35:36.1396887+05:00 — Ready to merge PR 945 with a merge commit. Not released. Owed: a person edits a website file above 200 KB on staging.
- 2026-12-31T15:36:24Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changes for users

An owner's AI can now change a few lines in a big website file. The limit was 200 KB, so a new blog post was blocked when the site keeps all its posts in one large data file. The limit is now 1 MB, for every customer's website.

- **Edits:** `site.write` makes find and replace edits in files up to 1 MB. Above that it says the file's size, the limit and what to do next.
- **Search:** `site.files` finds wording in these files, and names any file it did not read because of its size.
- **Same as before:** the owner's yes before publishing, and the locked, generated, vendored and lock files.

## Why 1 MB

GitHub gives a file's text with its details only up to 1 MB. Above that the text comes back empty. The full reasoning is in `docs/decisions/D1499.md`.

## Kept safe for the long term

- A file above 200 KB is never replaced whole, only edited, so no text gets lost through the chat.
- One search reads, and one draft changes, 5 MB of large files at most. Large files never take a smaller file's place in a search.
- An edit that would push a file over 1 MB is refused, so the next edit can still open it.
- One call never reads the same text from GitHub twice. A search does read each large file once, which it skipped before.
- Two slow steps are fast now: one took 44 s on a 1 MB list on a laptop and takes about 0.3 s.
- The lines shown beside a match always hold the match, also when a whole post is on one line.

## How to test

`packages/core/test/site/large-files.test.ts` takes a blog post with an entry in a 400 KB data file from draft to publish, for a post shown now and for a scheduled one. It also covers the limits, search, memory and speed. `site-tools.test.ts` covers the same through the tools.

CI ran the typecheck, lint and all tests; none ran on the laptop. Two independent reviews found 13 points; the ones that matter are fixed.

## Still owed

- **One staging test by a person:** edit a website file above 200 KB. GitHub does not document a size limit for the text we send when we save a draft, so tests cannot prove that part.

## Follow-ups

- After publish, Marzigo cannot confirm a line that only maps a post to its imported picture as "seen live". The owner's look at the pictures covers it, as today.

No contract, price or database change.

<!-- engineering-memory:change-description:end -->
