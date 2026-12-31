<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PAGE-VIDEO-SAVE-PATHS",
  "title": "Library videos play in pages saved by any route",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/page-video-every-save-path",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/page-video-save-paths",
  "claimId": "65a45f4b-499b-4238-b752-c4aad5fe10b6",
  "startedAt": "2026-12-31T16:21:11.7170627+05:00",
  "updatedAt": "2026-12-31T12:30:06Z",
  "completedAt": "2026-12-31T12:30:06Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 929, 928, 599, 537 cover the home page, share picture, connect links and site edits; PAGE-VIDEO-COPY is finished and this extends its save-time swap to the upload, file, link and base64 routes",
  "changeRequest": {
    "provider": "github",
    "id": "939",
    "url": "https://github.com/marzigo/marzigo/pull/939",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/page-video-every-save-path",
    "title": "Show Library videos on a shared page whichever way it was saved",
    "updatedAt": "2026-12-31T12:30:08Z",
    "mergedAt": "2026-12-31T12:30:06Z",
    "closedAt": "2026-12-31T12:30:06Z"
  }
}
engineering-memory:metadata:end -->

# PAGE-VIDEO-SAVE-PATHS: Library videos play in pages saved by any route

## Summary
<!-- engineering-memory:summary:start -->
Videos and pictures from the Library now show on every shared page, whichever way the page was saved, and a page with a missing file is refused before it is shared (THECMO-386, reported by Zain Ul Aabdin).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Reported by: Zain Ul Aabdin, Google Chat, 2026-12-31. A report page with an explainer video played in the Claude artifact, but showed an empty player at 0:00 on its Marzigo share link, with no error anywhere.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
library.save put Library files (library:<item id>) into an HTML page only when the page came as content. Pages sent as content_base64, source_url, file, source_item_id or an upload were stored with the raw name, and the publish check did not look for it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1472: one shared step (library/page-files.ts) runs on every way to save a page, and the publish check refuses a page that still names a Library file.
- Videos on other sites stay unchecked on the ways other than content, so saved web pages that worked are not refused.
- A page stored broken before this is mended by one save with item_id and source_item_id both set to it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Every field of library.save and both upload paths put Library pictures and videos in.
2. A page saved again from its stored HTML as base64 keeps its video past the first hour.
3. New publish rule named library, with a plain message for the owner and a next step for the AI.
4. A test runs one page through every save field and fails when a new field is not covered.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/library: page-files.ts (new), service.ts, uploads.ts, page-media.ts, page-images.ts, store.ts
- packages/core/src/share: check.ts, guard.ts; apps/web/src/lib/error-text.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Before the fix: the live share page held the raw library: name in its video tag, and the player stayed empty in the built-in browser.
- First independent review (Codex, read-only) found real issues: upload timing, saving and publishing disagreeing on a name, a dropped upload warning and two test gaps. All fixed.
- No tests, typecheck or lint ran on the laptop; they run in CI on PR 939.
- Second independent review (Codex, read-only) found five points: four real and fixed (an unused video tied to the page, rows left after a stop, saving and publishing reading encoded names differently, a test type error); one is older than this change and is listed as a follow-up in the PR.
- First CI run on PR 939 failed at typecheck on one line of the new test; fixed in the second push.
- Third CI run (temporary commit with lint set to report only): typecheck, build and all tests passed, the 25 new page tests included. Its one lint error was formatting in packages/db/test/ids.test.ts, fixed in the next push with the normal lint script back.
- Final CI on PR 939 with the normal lint: check, Preview, MCP Inspector and e2e all passed (148 browser tests passed, 16 skipped). Both new browser tests ran and passed: a visitor plays the Library video on a shared page, and an upload with a missing video shows the warning.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T16:21:11.7170627+05:00 — Task claimed.
- 2026-12-31T16:21:12.9451902+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T16:43:37.2821585+05:00 — Draft PR 939 opened; a second review covers the upload fixes made after the first one.
- 2026-12-31T17:08:04.3369750+05:00 — Ticket THECMO-386 created in Project OS, in progress, assigned to Himesh: https://projects.z360.cloud/zikra-infotech/projects/9ed2d056-0047-47ab-8a68-5bacdf98389d/issues/33a418ae-0769-46fe-b644-7355292896a2
- 2026-12-31T17:08:07.8229558+05:00 — Reported by: Zain Ul Aabdin, Google Chat, 2026-12-31, for a client report.
- 2026-12-31T17:08:09.6891465+05:00 — Himesh asked to merge PR 939 once all checks are green. Not merged and not released yet.
- 2026-12-31T17:30:40.6616141+05:00 — PR 939 merged with a merge commit after every check was green, as Himesh asked. Not released: after the release, tell Zain Ul Aabdin so their AI saves the report again.
- 2026-12-31T12:30:06Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A page saved to the Library now shows its Library videos and pictures, whichever way it was saved.

- **Before:** Marzigo put Library files into a page only when the AI sent the page as text. A page sent as a file, a link, a copy or an upload kept the raw name (`library:<item id>`). Its share link showed an empty video player at 0:00, with no error.
- **Now:** one shared step (`packages/core/src/library/page-files.ts`) runs on every way to save a page.

Reported by Zain Ul Aabdin on 2026-12-31: a report video played in Claude but not on the shared page.

## How this stays fixed

1. **Publish check:** a page that still names a Library file is refused before it is shared. The owner reads what is wrong, and the AI gets the next step.
2. **Test on every field:** one test reads the file fields from the `library.save` input and sends the same page through each. A new field with no row in the test fails it.
3. **Upload warning:** the upload page and the Library page say so when an uploaded page is missing a file.

Two related problems are fixed too:

- A page saved again from its stored HTML as a file lost its video after one hour.
- The web request and the queue job can finish one upload at the same time. Both now make the same item.

Decision: D1472.

## How to test

- `packages/core/test/library-page-files.test.ts`: every save field, uploads, uploads finished twice at once, a missing file, and mending a broken page.
- `packages/core/test/share-check.test.ts`: the new publish rule.
- `apps/app/test/library/files-uploads.test.ts`: the upload warning.
- `tests/share/file-view.e2e.ts`: a visitor's browser loads the video on a shared page. Playback runs on the Preview only, because a shared page takes video from https addresses only.
- `tests/files/uploads.e2e.ts`: the warning on the Library page.

Two independent read-only reviews found upload timing problems, a mismatch between saving and publishing, a missing upload warning and two test gaps. All are fixed here, except one older timing problem listed under Follow-ups. No tests ran on the laptop; they run in CI.

## Screenshots

Not needed: no layout changed. The Library upload list can now show one more sentence.

## Follow-ups

- A page already shared with an empty player stays that way until its AI saves it again after the release. One `library_save` with `item_id` and `source_item_id` both set to the page's id is enough.
- Videos on other sites are still checked only when the page comes as text. Checking them on the other ways would refuse saved web pages that work today.

- Older than this change: when one pass over an upload refuses a Claude page while the other pass saves it, the refusing pass can delete the saved file. The window is a few milliseconds, between its last check and the delete in `completeUploadObject`.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
