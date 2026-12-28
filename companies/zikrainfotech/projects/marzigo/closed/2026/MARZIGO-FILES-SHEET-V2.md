<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FILES-SHEET-V2",
  "title": "Files sheet v2: one share panel, clear preview, error states",
  "status": "superseded",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "files/sheet-v2",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/files-sheet-v2",
  "claimId": "46dd034e-f446-444d-99e9-19ba81925816",
  "startedAt": "2026-12-03T14:59:05.9981953+05:00",
  "updatedAt": "2026-12-28T23:19:49.7276176+05:00",
  "completedAt": "2026-12-03T16:17:44.5827534+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Listed PRs touch GitHub connect, hosts and website states; none touch the Files sheet or share serving.",
  "changeRequest": {
    "provider": "github",
    "id": "570",
    "url": "https://github.com/marzigo/marzigo/pull/570",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "files/sheet-v2",
    "title": "Files: share link under the preview, so clients get a link that works (THECMO-19, D873)",
    "updatedAt": "2026-12-03T12:27:28Z",
    "mergedAt": "2026-12-03T12:25:36Z",
    "closedAt": "2026-12-03T12:25:36Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-FILES-SHEET-V2: Files sheet v2: one share panel, clear preview, error states

## Summary
<!-- engineering-memory:summary:start -->
The file sheet now shows the share link right under the preview and marks the preview as only for you, so people send clients a link that keeps working.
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
- 2026-12-03T14:59:05.9981953+05:00 — Task claimed.
- 2026-12-03T14:59:44.6922738+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\MARZIGO-FILES-SHEET-V2-before.png
- 2026-12-03T15:13:39.7497933+05:00 — Reviews: reviewer subagent found no gaps; Codex (Sol, medium) found one real issue, lost keyboard focus after a folder move or Cancel, fixed by refocusing the folder list,Rejected Codex point: inline preview retry for an ended frame link; a cross-origin frame failure cannot be detected, Open preview makes a fresh link; noted as a follow-up,Checks: Biome and apps/web tsc clean; Vitest files.test.ts 4 and files-folders.test.ts 5 passed; apps/public share.test.ts 21 passed; e2e not run locally,Draft PR 570 opened
- 2026-12-03T15:32:33.3778303+05:00 — Local check (cmo-app and cmo-public on localhost, fictional Larkspur Wellness Clinic) found the share panel overlapping the preview: the clipped preview box sat straight in the SheetBody grid and its row shrank once the sheet scrolled. Fixed with a wrapper div; the Only for you foot is now a solid strip under the frame. Committed locally, not pushed,After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-30\MARZIGO-FILES-SHEET-V2-after.png
- 2026-12-03T15:45:33.3092243+05:00 — Codex gpt-6.2-sol medium review: five real findings (stale link after a revoke with a failed refresh, Details tab unmount dropping the move guard, no who-can-view line before Make link, focus loss after turning a link off, 410 copy overstating who can open a preview). All fixed in 037490c4; the same focus fix also covers Make link,Checks: Biome and apps/web tsc clean; Vitest apps/web 9 passed, apps/public share.test.ts 21 passed; local browser check of the tab hiding, the new copy and focus after turning a link off,PR 570 marked ready for review; Preview and e2e now run in CI
- 2026-12-03T16:13:21.5394321+05:00 — Prototype and an 18 s stageshow film published to the PR artifact; PR description links them.,CI e2e failed on axe contrast while the tab highlight was still sliding; the test now waits for it (f5454e71). files.e2e.ts passed locally.
- 2026-12-03T16:17:44.5827534+05:00 — Task closed as superseded: Moved to ticket THECMO-19 (Marzigo link performance issue); same PR 570.
- 2026-12-28T23:19:49.7276176+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

A member sent a client the preview tab's address (`/s/launch/<token>`). That link is one-use and only for the person who opened it. It works for a short time, then returns 410. The client saw a slow page and then an error.

The file sheet made this easy to do: the preview button sat apart from the share link, and the share link was lower down. This change puts the share link where people look first and says plainly that the preview is only for you.

## What changed

**File sheet (`apps/web/src/pages/files.tsx`)**
- The preview's foot says "Only for you" next to "Open preview".
- The share panel sits right under the preview:
  - Not shared: "Make link" with a "Link ends" choice (Never, 1, 7 or 30 days).
  - Shared: a "Shared" badge, the link with "Copy link", "Anyone with it can view version N.", and the end date if there is one.
  - A newer version is saved: a warning, "Clients see version N.", with "Show version M".
  - "Turn off link" asks first: "Turn off this link?".
- Details and Versions are tabs. Versions shows "Newest" and "Shared" badges and a "Preview" button per version.
- The header names the type in words ("Markdown, version 3, 12 KB") through a new `typeLabel` in `apps/web/src/lib/files.ts`.

**Folder row (`apps/web/src/pages/files-folders.tsx`)**
- The folder is a pick list: "No folder", the business's folders, and "New folder", which opens a name box.
- Picking a folder moves the file at once.
- Focus goes back to the list after a move or Cancel.

**Used preview page (`packages/core/src/share/serve.ts`)**
- New title: "This preview link has ended".
- The text names no fixed time and tells a client to ask the sender for a share link.

**Error states**
- Inline preview failed: "The preview did not load." with "Try again".
- Share, "Show version" and turn-off errors show in a callout in the panel, with `role="alert"`.
- Sharing is off: one line says so. In a staff view it says share links are hidden.
- The link address is missing: the panel says the link is not available and to try later.
- A folder move fails or the name is not valid: the error shows under the row, and the list goes back to the current folder.
- Busy states have spinners and disabled buttons.

**Reuse**
- Only existing `@cmo/ui` parts: Sheet, Tabs, Callout, Badge, CopyField, NativeSelect, AlertDialog and Skeleton.
- Existing app helpers: StaffWriteButton, `folderProblem`, `moveItems`, `frameSandbox` and the share queries.
- No new library.

D873 in `docs/decisions.md`; a line in `docs/progress.md`.

## How to test

1. Open Library and open a file. The preview's foot says "Only for you".
2. Tap "Make link". The link shows with "Copy link" and "Anyone with it can view version 1."
3. Save a new version (over `/v1` or MCP). The panel warns "Clients see version 1." Tap "Show version 2".
4. Tap "Turn off link", then confirm. "Make link" is back, and the old link shows "This link is not available".
5. Open Versions. Tap "Preview" on a version.
6. In Details, pick "New folder" and name it. Then pick "No folder". Use only the keyboard and check that focus stays on the list.
7. Open a preview tab and copy its address. Open that address again after it ends. The page reads "This preview link has ended".

## Prototype and film

Prototype and film: https://claude.ai/artifact/NcDB1zdL6sNTa35CDHnmRX

The page has three parts:
- **Watch it:** an 18 second film of the new sheet.
- **Try it:** a usable prototype. You can make, copy and turn off a link, and switch tabs.
- **Play it:** the same story as an animated demo, with a Replay button.

The film shows one share from start to end, for a fictional clinic:
1. The file is not shared. The panel says anyone with the link can view it.
2. Tap "Make link". The panel turns green and shows the link.
3. Tap "Copy link". The button says "Copied".
4. A new version is saved. The header says version 2. A warning says "Clients see version 1."
5. Tap "Show version 2". The warning closes, and the panel says clients now see version 2.

Before and after screenshots of the sheet will be added in a comment.

## Checks run

- Biome on the changed files: clean.
- `tsc --noEmit` in `apps/web`: clean.
- Vitest in `apps/web`:
  - `src/lib/files.test.ts`: 4 passed.
  - `src/lib/files-folders.test.ts`: 5 passed.
  - `activity.test.tsx`: passed in the first round.
- Vitest in `apps/public`: `test/share.test.ts`, 21 passed.
- e2e `tests/files/files.e2e.ts` locally: 3 passed.
- Not run locally: `tests/files/folders.e2e.ts`. It passed on the Preview.

## Reviews and fixes

- Reviewer subagent: no rule or correctness gaps.
- Codex `gpt-6.1-sol`: keyboard focus dropped after a folder move or Cancel. Fixed.
- Local run on `localhost:8787` with a fictional clinic: the share panel overlapped the preview inside the scrolling sheet. Fixed in `ad470e60`.
- Codex `gpt-6.2-sol` (medium), all five fixed in `037490c4`:
  - Turning a link off drops it from the sheet at once, so a failed refresh never leaves a dead link to copy.
  - The Details tab stays mounted, so a running folder move keeps the list disabled after a tab switch.
  - Before a link exists, the panel says anyone with the link can view it.
  - After making, updating or turning off a link, focus moves to the share panel.
  - The ended preview page says preview links are meant for the person who made them.
- CI e2e: axe flagged contrast on the Details tab. The tab highlight was still sliding when axe ran, right after the test tapped Versions. The test now waits for the highlight to settle. Fixed in `f5454e71`.
- Not fixed: a timed link that ends while the sheet stays open still shows until the sheet refreshes.

## Follow-ups

- There are no e2e tests yet for "Show version N", the new-folder Cancel, the inline "Try again", or the "Shared" badge in Versions.
- The inline preview cannot detect a frame that loaded the ended-link page, because that page is on another origin. Today "Open preview" makes a fresh link, and reopening the sheet makes a new inline one. A "Reload preview" control on the frame could cover this if people hit it.

## Spec questions

- Should a share link get a default end date (for example 30 days) and not "Never"? This PR keeps "Never" as the default, as before.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798884775&installation_model_id=444514&pr_number=570&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F570&variant=start_proof&signature=f0c9aefb11e6c5ec7a7121fce84a4ce73e05e399dff9fdb2d112be0fa0d04226"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/570?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
