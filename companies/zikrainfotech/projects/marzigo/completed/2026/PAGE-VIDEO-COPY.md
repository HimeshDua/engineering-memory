<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PAGE-VIDEO-COPY",
  "title": "Videos in AI-made pages play on Marzigo, from any source",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/page-video-copy",
  "worktree": "/home/hems/projects/marzigo/.worktrees/page-video-copy",
  "claimId": "1c64a07b-5c42-4f45-b242-955fee3f76cd",
  "startedAt": "2026-12-11T15:40:57.7743706+05:00",
  "updatedAt": "2026-12-11T12:46:14Z",
  "completedAt": "2026-12-11T12:46:14Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or recent branch touches page-images, share serve or hosts; THECMO-229 is Seedance video generation, a different area; SHARE-SANDBOX-LINKS (PR 694) is merged and this builds on it",
  "changeRequest": {
    "provider": "github",
    "id": "705",
    "url": "https://github.com/marzigo/marzigo/pull/705",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/page-video-copy",
    "title": "Videos in AI-made pages play on Marzigo, from any source",
    "updatedAt": "2026-12-11T12:46:17Z",
    "mergedAt": "2026-12-11T12:46:14Z",
    "closedAt": "2026-12-11T12:46:14Z"
  }
}
engineering-memory:metadata:end -->

# PAGE-VIDEO-COPY: Videos in AI-made pages play on Marzigo, from any source

## Summary
<!-- engineering-memory:summary:start -->
A page the AI saves with a video from another site, such as Google Drive, now plays it on Marzigo: public videos are copied into the Library during the save, private ones need the owner's yes.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A page the AI made played its Google Drive reel in Claude's preview but showed black on the Marzigo share page; PR 694 only refuses Drive media, so owners still get no working video.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Drive sends Cross-Origin-Resource-Policy same-site (measured on the 99.3 MB reel), so no browser plays it on another site; Drive's embed is blocked by frame-src none and the sandbox, and a relay per view is an open relay.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Copy public videos into the Library inside library_save: one request per outside address decides plays, copy, private, not_a_file or large,Lasting address /s/m/<token> from a new page_media table; serves while the page has a live share or was saved in the last hour (owner preview before the yes),Copies over 100 MB are refused with the library_upload next step; no new money path this round,Rejected: relative media path (breaks on /s/launch previews), Drive iframe embed, per-view relay, separate library_publish per video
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
- core vitest library-page-media, library, share: 85 passed,apps/public vitest share: 27 passed; adapters vitest cloudflare: 78 passed,tsc core, core/test, db, adapters, testing, catalog, public, app: clean; Biome on changed files clean,skills check up to date; marzigo-library eval 11 of 11, routing 5 of 5; catalog generate no drift,Codex gpt-6-astra high review: 2 findings fixed; recheck 2 more fixed; final recheck 1 more fixed (own /s/m addresses),Not run: full pnpm check, e2e, MCP Inspector, browser playback on staging
- CI run 1 failed in packages/db: move script and schema table list did not know page_media and page_media_version; fixed in fa995077b, db schema and move tests 75 passed,Local full core package: 3981 passed, 1 timed out at 5 s (library-chat-file 25 MB stream) while app tests ran beside it; code path unchanged without headersTimeoutMs
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T15:40:57.7743706+05:00 — Task claimed.
- 2026-12-11T17:32:43.4120189+05:00 — PR 705 opened as draft; CI table list fix pushed; merging on a green check job at Himesh request
- 2026-12-11T12:46:14Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

- **A page's video from another site now plays on Marzigo.** When the AI saves a page, `library.save` checks each outside `<video>`, `<audio>` and `<source>` address once. A public video that its own site keeps to itself (Google Drive sends `Cross-Origin-Resource-Policy: same-site`) is copied into the Library by streaming, up to 100 MB, and the page plays the copy from `/s/m/<token>`. A video that already plays stays on its own site.
- **Drive share links work.** `drive.google.com/file/d/<id>/view`, `uc?id=` and `open?id=` are read as the file itself.
- **The save stops and says what to do** for a private video (the owner is asked once, since the page makes it public, and a no leaves a plain link), a web page in place of a video file, or a file over 100 MB (upload link).
- **`library:<item id>` works for Library videos and sounds** in those tags.
- **Videos follow the owner's yes.** `/s/m/<token>` plays while the page's live link shows a version that names it, or for an hour after a save (the preview before the yes). A draft's new video never plays on the strength of an older approved version.
- **Old pages do not change.** Stored pages are never rewritten. An older page with a Drive video plays once it is saved again and shared again. Pages that play a share link's `/file` keep working, with no request.
- **Skill:** `marzigo-library` 1.3.0 tells the AI how to handle each case.

Found on a live share page: a 99.3 MB Drive reel played in Claude's preview and stayed black on marzigo.com. PR #694 (D1059) only refused it.

## How to test

1. Save an HTML page with `<video src="https://drive.google.com/file/d/<public id>/view">`. The save note says the video was copied, and the stored page names `/s/m/<token>`. Preview it: the video plays.
2. Save it again: no request to Drive, same address.
3. Use a restricted Drive file: the save is refused with `fields.media[0].kind = "private"`.
4. Publish, wait over an hour (or move `page_media.saved_at` back), and the video still plays. Unpublish: it stops.

## Checks run locally

- `vitest` packages/core `library-page-media`, `library`, `share`: 85 passed
- `vitest` apps/public `share`: 27 passed. packages/adapters `cloudflare`: 78 passed
- `tsc` for core, core tests, db, adapters, testing, catalog, apps/public, apps/app: clean. Biome on changed files: clean
- `skills:check` up to date. `marzigo-library` eval 11 of 11, routing 5 of 5. Catalog generate: no drift (the `library.save` description changed)
- Not run: full `pnpm check`, e2e, MCP Inspector, and playback in a browser on staging

## Review

Codex gpt-6-astra at high effort, read-only, three rounds. Fixed:
- A draft's video stayed public past the hour while an older version was shared. Added `page_media_version`.
- A page copied with `source_item_id` played the original page's addresses. It now gets its own.
- The version tie read the version back after a later save could move it. `writeVersion` now reports the exact version.
- Copying a page reloaded its pictures. The copy now keeps its stored HTML.
- A page saved again with its own `/s/m/<token>` lost the tie for the new version. That address is now kept.

## Migration

`0093_page_media`: two new tables, `page_media` and `page_media_version`. Expand only, and every index starts with `org_id`.

## Follow-ups

- Copies over 100 MB in the background, with a price and a yes.
- `poster="library:<id>"` for a Library picture.
- A read-only count of stored pages that still name a Drive video.

## Spec questions

- `/s/m/<token>` plays for one hour after a save with no live link, so the owner's preview shows the video before the yes. Please confirm that one hour is right.

No release note in `docs/`: progress line and D1070 added.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/705?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
