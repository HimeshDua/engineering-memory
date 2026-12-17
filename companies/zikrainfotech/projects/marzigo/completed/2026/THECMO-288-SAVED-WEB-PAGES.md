<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-288-SAVED-WEB-PAGES",
  "title": "Library opens browser-saved web pages (MHTML and Webpage Complete)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-288-saved-web-pages",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/determined-brattain-2a900e",
  "claimId": "954108b4-0fb1-4cd0-b393-677496d05596",
  "startedAt": "2026-12-17T19:51:09.3805586+05:00",
  "updatedAt": "2026-12-17T16:58:56Z",
  "completedAt": "2026-12-17T16:58:56Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New Library recovery for MHTML and Webpage Complete saves; stacks on the Claude viewer branch (D1225), touches no site tools or media limits",
  "changeRequest": {
    "provider": "github",
    "id": "790",
    "url": "https://github.com/marzigo/marzigo/pull/790",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-288-saved-web-pages",
    "title": "THECMO-288: browser-saved web pages open in the Library",
    "updatedAt": "2026-12-17T16:59:00Z",
    "mergedAt": "2026-12-17T16:58:56Z",
    "closedAt": "2026-12-17T16:58:56Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-288-SAVED-WEB-PAGES: Library opens browser-saved web pages (MHTML and Webpage Complete)

## Summary
<!-- engineering-memory:summary:start -->
Web pages owners save from the browser (.mhtml single file, or Webpage Complete without its files folder) now open in the Library and on share links with their pictures.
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
- D1237: open .mhtml into one HTML page at save time (styles inline, pictures and fonts as data addresses, no SVG, 40 pictures, 30 style files, 2 MB each, 8 MB total),D1237: Webpage Complete files fetched via fetchPublicFile from same-name page addresses, srcset hints, then beside the saved-from page; page always kept, note names what will not show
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
- core: tsc src and test clean; Biome clean on touched files,vitest core: library-saved-pages (19) plus claude-viewer, library, page-format, chat-file, page all pass,vitest app: files-uploads and library-import pass (35); app tsc clean,Independent Opus high review: 6 real findings fixed in fd9414411; memory peak on a 20 MB .mhtml not measured
- Focused Opus high review of the merge with D1225: upload race bug fixed in e2135d089 with a race test,PR 790 CI on 55353abbe: check job, Preview, e2e, MCP Inspector all pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T19:51:09.3805586+05:00 — Task claimed.
- 2026-12-17T19:54:14.5297056+05:00 — Task rebound: Desktop session edits only its own worktree
- 2026-12-17T19:54:18.1363772+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T20:23:05.9838493+05:00 — Commits 1cc63d2d2 and fd9414411 on local branch fix/thecmo-288-saved-web-pages, stacked on fix/thecmo-288-claude-viewer-pages; not pushed, no PR; Himesh decides push and PR
- 2026-12-17T21:59:13.0071341+05:00 — PR 790 merged 2026-12-17 as 7df14a737 (merge commit), on Himesh approval relayed by the starting session; not released yet
- 2026-12-17T16:58:56Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Web pages owners save with their browser now open in the Library and on share links as the real page, with its pictures (D1237).

- **"Webpage, Single File" (`.mhtml`, `.mht`)** was refused before. Uploads and `library_save` now open it into one HTML page when it is saved:
  - Linked stylesheets become style blocks.
  - Pictures and fonts become data addresses, never SVG.
  - Limits: 40 pictures, 30 style files, 2 MB each, 8 MB together, and 12 MB of added characters, counted at each use.
  - Past a limit, a file keeps its web address. The share page loads it over https.
  - An uploaded `Clinic home.mhtml` becomes `Clinic-home.html`.
  - A file with no page inside, or a file over 20 MB, is refused with a plain message.
- **"Webpage, Complete" uploaded without its `_files` folder:** each missing picture and stylesheet is fetched through `fetchPublicFile` and kept inside the page. The candidate addresses are tried in this order:
  1. An address the page itself names with the same file name.
  2. The picture's other srcset sizes in the same tag.
  3. The same file name next to the page on the site in its `saved from url` line.

  Fetching stops at 30 requests, 4 at a time, 20 seconds in total. The page is always kept. The version note, the upload reply and the `library_save` note say how many files were found, and name the ones that will not show.
- Scripts and templates are never rewritten, and every scan is linear.
- An upload that was already made whole keeps its name and note on a second pass, and that pass does not fetch anything again. It uses the same etag guard as the Claude viewer fix (D1225).

Main code: `packages/core/src/library/saved-page.ts`. It hooks into `completeUploadObject` (`uploads.ts`) and `saveChecked` (`service.ts`). `mime.ts` takes `.mhtml` and `.mht` at upload.

Note on history: the merge commit from `main` also holds the per-use character limit. That limit came from comparing this branch with the Claude viewer review on `main`.

## How to test

- `cd packages/core && npx vitest run test/library-saved-pages.test.ts` (21 tests: each shape through `completeUploadObject` and `saveItem`, plus hostile input, a page used many times and the upload race)
- Manual: save any public page in Chrome as "Webpage, Single File", upload it on the Files page, and open its share link. Repeat with "Webpage, Complete" and upload only the `.html`.

## Checks run

- `tsc` for core (source and tests) and the app: clean. Biome on the touched files: clean.
- Vitest core: `library-saved-pages`, `library-claude-viewer`, `library`, `library-page-format`, `library-chat-file`, `library-page`: all pass.
- Vitest app: `library/files-uploads`, `tools/library-import`: all pass.
- Two independent reviews (Opus, high effort): a full one and a focused one on the merge with D1225. All real findings are fixed.
- Not run locally: the full `pnpm check`. CI runs it on this draft.

## Follow-ups

- Measure peak memory for a 20 MB `.mhtml` in a Worker (128 MB limit). Lower `archiveBytes` if it comes close.
- Safari's `.webarchive` format is not handled.
- Chat files over 25 MB skip this conversion.
- The upload page does not show the new note yet. The owner sees it on the file's version, and the AI sees it in its reply.

## Spec questions

- Same-origin rule: guessed addresses stay on the page's own site. Addresses that the page itself names may be on any public host, but only for a file with the same name or in the same tag. Most sites serve pictures from a CDN, so a strict same-site rule would find almost nothing. Is this OK?

## Plan updates

None. No price changes.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/790?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
