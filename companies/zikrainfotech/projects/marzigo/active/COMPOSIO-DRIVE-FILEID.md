<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "COMPOSIO-DRIVE-FILEID",
  "title": "Fix Composio Drive metadata argument name",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/composio-drive-file-id",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/stoic-torvalds-4354f6",
  "claimId": "e6dd198f-3926-49f9-853e-b868aaff30c1",
  "startedAt": "2026-12-10T16:54:56.6375001+05:00",
  "updatedAt": "2026-12-10T12:05:38Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 is website edits; matched branches and old tasks do not touch Composio Drive argument names",
  "changeRequest": {
    "provider": "github",
    "id": "683",
    "url": "https://github.com/marzigo/marzigo/pull/683",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/composio-drive-file-id",
    "title": "Send fileId to Composio's Drive folder check",
    "updatedAt": "2026-12-10T12:05:38Z",
    "mergedAt": null,
    "closedAt": null
  }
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
## What changed

`workspace.drive_save` into a named folder on the Composio Google connection now passes the folder check.

- `packages/adapters/composio/drive.ts`: the folder check (`GOOGLEDRIVE_GET_FILE_METADATA`) sends `fileId`. It sent `file_id`, but Composio's googledrive toolkit names that argument `fileId` (docs.composio.dev/toolkits/googledrive, read 2026-12-10). Every save into a named folder would have failed at the check.
- The header comment lists each Drive action's arguments as the toolkit spells them. The toolkit mixes the two spellings: `GOOGLEDRIVE_CREATE_PERMISSION` does take `file_id`.
- The MSW fakes in `packages/testing/src/handlers/` (`composio.ts`, `cloud-drive.ts`) now refuse a Drive call that leaves out the toolkit's own argument name. The old fake read `file_id`, which hid the bug.
- `packages/adapters/test/composio-workspace.test.ts` asserts the argument names of every Drive action.

Checked against the same docs page, with no change needed: `GOOGLEDRIVE_GET_ABOUT`, `GOOGLEDRIVE_COPY_FILE_ADVANCED`, `GOOGLEDRIVE_CREATE_FOLDER`, `GOOGLEDRIVE_UPLOAD_FILE`, `GOOGLEDRIVE_CREATE_PERMISSION`, and `GOOGLEDOCS_EXPORT_DOCUMENT_AS_PDF` in `docs.ts`.

Production usage log (read-only): `workspace.drive_save` has 8 ok, 12 waiting for a yes and 9 refused rows, and no error rows. No folder save has reached the broken check yet.

## How to test

- `cd packages/adapters && npx vitest run test/composio-workspace.test.ts` (failed with the old name, passes now)
- `cd apps/app && npx vitest run test/tools/workspace-google-composio.test.ts test/tools/library-import.test.ts test/tools/drive-accounts.test.ts test/apps/apps.test.ts test/apps/connections-page.test.ts`
- `cd apps/jobs && npx vitest run test/library-import.test.ts`

Run locally: the tests above (13, 127 and 7 passed), `tsc --noEmit` in `packages/adapters` and `packages/testing`, and `biome check` on the four changed files. The full `pnpm check` runs in CI.

## Screenshots

None: nothing visible changed.

## Follow-ups

- The Composio upload staging flow is still unrecorded (K32). Re-record the Drive replies on the first live folder save.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799496338&installation_model_id=444514&pr_number=683&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F683&variant=test_this_pr&signature=abbe60d77072069e302b3d17f2c27e27cf225f209b41e8fbd98691715b4261a1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-light.svg"><img alt="Test this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark-3x.png" width="114" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/683?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
