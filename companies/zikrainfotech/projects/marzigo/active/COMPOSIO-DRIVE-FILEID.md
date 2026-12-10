<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "COMPOSIO-DRIVE-FILEID",
  "title": "Fix Composio Drive metadata argument name",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/composio-drive-file-id",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/stoic-torvalds-4354f6",
  "claimId": "e6dd198f-3926-49f9-853e-b868aaff30c1",
  "startedAt": "2026-12-10T16:54:56.6375001+05:00",
  "updatedAt": "2026-12-10T17:01:39.5903335+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 is website edits; matched branches and old tasks do not touch Composio Drive argument names",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# COMPOSIO-DRIVE-FILEID: Fix Composio Drive metadata argument name

## Summary
<!-- engineering-memory:summary:start -->
Saving to a named Google Drive folder on the Composio connection now passes the folder check, because the check sends Composio's own argument name fileId.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
workspace.drive_save into a named folder on the Composio Drive connection would fail at the folder check.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
composioDriveHasFolder sent file_id to GOOGLEDRIVE_GET_FILE_METADATA; the Composio googledrive toolkit names it fileId (docs read 2026-12-10). The MSW fake read file_id too, so tests hid it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. drive.ts sends fileId and the header comment lists each action argument as the toolkit spells it.,2. Composio and cloud-drive MSW fakes refuse Drive calls missing the toolkit argument name.,3. composio-workspace.test.ts asserts the argument names of every Drive action.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- adapters composio-workspace test 13 pass (failed first with old name); app workspace-google-composio, library-import, drive-accounts, apps, connections-page 127 pass; jobs library-import 7 pass; tsc adapters and testing clean; biome clean on 4 files.,Prod usage DB read-only: workspace.drive_save 8 ok, 12 needs_approval, 9 refused; no error rows yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T16:54:56.6375001+05:00 — Task claimed.
- 2026-12-10T16:55:13.0631197+05:00 — Task rebound: Desktop session edits only its own worktree; planned path was never created
- 2026-12-10T17:01:39.5903335+05:00 — Committed d10f0a432 on fix/composio-drive-file-id; not pushed, no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
