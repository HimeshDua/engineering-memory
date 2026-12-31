<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "UPLOAD-REFUSAL-RACE",
  "title": "Never lose an uploaded page when two passes finish it at once",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/upload-refusal-race",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/page-video-save-paths",
  "claimId": "d9a0ab88-eadc-443f-a5a9-70e8d1e6bd27",
  "startedAt": "2026-12-31T17:42:15.6659014+05:00",
  "updatedAt": "2026-12-31T13:10:22Z",
  "completedAt": "2026-12-31T13:10:22Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 938, 940, 929 and 537 do not touch the Library upload code; this is the follow-up PR 939 listed: the refusing pass can delete the file the other pass saved",
  "changeRequest": {
    "provider": "github",
    "id": "942",
    "url": "https://github.com/marzigo/marzigo/pull/942",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/upload-refusal-race",
    "title": "Never lose an uploaded page when two passes finish it at once",
    "updatedAt": "2026-12-31T13:10:25Z",
    "mergedAt": "2026-12-31T13:10:22Z",
    "closedAt": "2026-12-31T13:10:22Z"
  }
}
engineering-memory:metadata:end -->

# UPLOAD-REFUSAL-RACE: Never lose an uploaded page when two passes finish it at once

## Summary
<!-- engineering-memory:summary:start -->
An uploaded page can no longer lose its file when Marzigo finishes the same upload twice at the same moment.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Found by the independent review of PR 939 (THECMO-386); Himesh asked for the fix on 2026-12-31. No customer reported it. The web request and the event job can finish one upload at once, and the one that refuses the file could delete the page the other had just saved, leaving a Library item with no file.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The refusing pass looked at the file and then deleted it in two separate steps, and R2 has no delete that needs an unchanged file.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1480: a refused file is swapped for a marker with a conditional write, and only the pass that wrote the marker deletes it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A refused upload is swapped for a marker by a write that needs an unchanged file, so a saved page is never deleted.
2. A pass whose file is gone when it reads it makes no item.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/library/uploads.ts (completeUploadObject); packages/core/test/library-claude-viewer.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent review (Codex, read-only) found real issues: two passes could both delete the marker, a test that could fail by chance and a test that proved nothing. All fixed.
- No tests, typecheck or lint ran on the laptop; they run in CI on PR 942.
- Second independent review found one unlikely case (a file with the same bytes as the marker); each marker now has its own id, with a test.
- Final CI on PR 942: check, Preview, MCP Inspector and e2e all passed (24 browser tests passed, 5 skipped). The 20 tests in library-claude-viewer.test.ts passed. An earlier run failed on lint only: a test helper named before counts as a test hook.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T17:42:15.6659014+05:00 — Task claimed.
- 2026-12-31T17:42:16.6128259+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T17:42:27.8055963+05:00 — Task rebound: The session reuses its own worktree; the planned path was never created
- 2026-12-31T17:48:08.5246076+05:00 — Draft PR 942 opened. Himesh asked to merge it once all checks are green.
- 2026-12-31T18:10:45.7010831+05:00 — PR 942 merged with a merge commit after every check was green, as Himesh asked. Not released.
- 2026-12-31T13:10:22Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

An uploaded page can no longer lose its file when Marzigo finishes the same upload twice at once.

- **Before:** the web request and the bucket's event job can both finish one upload. For a page saved from Claude, one of them may get the real page and the other may not. The one that could not looked at the file and then deleted it. If the other saved its page between those two steps, the page was deleted, and the Library kept an item with no file.
- **Now:** a refused file is first swapped for a small marker, and then deleted. That write lands only when the file is unchanged, so it can never remove a page the other pass saved. While the marker is there, no new file can land, so the delete only removes the marker.
- An upload whose file is already gone when it is read no longer becomes an item with no file.
- A pass that finds the marker gives the same answer, with the same reason.

Follow-up from [marzigo/marzigo#939](https://github.com/marzigo/marzigo/pull/939), found by its independent review. Decision: D1480.

## How to test

`packages/core/test/library-claude-viewer.test.ts`, the last group. It runs the second pass at the exact moment the file is read, written or thrown away, and sends a file again to the same link after a refusal. An older test there no longer mixes a refusing pass into a run of two saves at once: a refusal that lands first is a valid outcome, so that test could fail by chance.

An independent read-only review found a marker that two passes could both delete, a test that could fail by chance and a test that proved nothing. All three are fixed. No tests ran on the laptop; they run in CI.

## Screenshots

Not needed: no screen changed.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/942?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
