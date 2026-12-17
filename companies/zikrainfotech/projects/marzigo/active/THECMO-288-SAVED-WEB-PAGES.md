<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-288-SAVED-WEB-PAGES",
  "title": "Library opens browser-saved web pages (MHTML and Webpage Complete)",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-288-saved-web-pages",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/determined-brattain-2a900e",
  "claimId": "954108b4-0fb1-4cd0-b393-677496d05596",
  "startedAt": "2026-12-17T19:51:09.3805586+05:00",
  "updatedAt": "2026-12-17T20:23:05.9838493+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New Library recovery for MHTML and Webpage Complete saves; stacks on the Claude viewer branch (D1225), touches no site tools or media limits",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T19:51:09.3805586+05:00 — Task claimed.
- 2026-12-17T19:54:14.5297056+05:00 — Task rebound: Desktop session edits only its own worktree
- 2026-12-17T19:54:18.1363772+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T20:23:05.9838493+05:00 — Commits 1cc63d2d2 and fd9414411 on local branch fix/thecmo-288-saved-web-pages, stacked on fix/thecmo-288-claude-viewer-pages; not pushed, no PR; Himesh decides push and PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
