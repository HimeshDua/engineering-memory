<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LIBRARY-FILE-ACTIVITY",
  "title": "Library file sheet: Activity tab for the Marzigo team",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/library-file-activity",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/library-file-activity",
  "claimId": "153121e7-daa7-4cc5-b7f8-0cdc35e188cb",
  "startedAt": "2026-12-24T17:10:18.8222481+05:00",
  "updatedAt": "2026-12-24T17:37:16.6175147+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "All overlaps are finished historical tasks that share Library or Activity keywords. None adds an Activity tab to the Library file sheet or links posts to Library files.",
  "changeRequest": {
    "provider": "github",
    "id": "869",
    "url": "https://github.com/marzigo/marzigo/pull/869",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/library-file-activity",
    "title": "Library: an Activity tab on each file for the Marzigo team",
    "updatedAt": "2026-12-24T12:36:48Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LIBRARY-FILE-ACTIVITY: Library file sheet: Activity tab for the Marzigo team

## Summary
<!-- engineering-memory:summary:start -->
The Marzigo team can see who made a Library file and every step that made or used it, in a read-only staff view. Customers see no change.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A usage row names one result only, so posts never named the files they used and only the first picture of a set was linked to the step that made it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1400: the tab shows in a staff view only, and the route refuses every customer session (owner choice).,callTool collects Library ids in one place for every tool that is not a read, in place of code in each tool.,Links live in the new usage table call_file; an index on call_record.result_ref finds older steps with no backfill.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A route missing from the route list test; a slow lookup for a busy business; a page error when the tab opened just after a deploy.,A large file saved by an AI app, a brand kit change, a cloud copy check, a replayed request, a site audit report and a step waiting for a yes now link and read correctly.,A long name or email no longer widens the sheet at 375 px.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Library file sheet in a staff view, usage message and writer, image job finish row, usage migration 0005.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of core, db, app, web and e2e tests, and Biome on changed files: clean. No tests run locally, CI runs them.
- Three independent read-only reviews; the lookup SQL run on an in-memory SQLite database. Typecheck and Biome clean. CI of PR 869 not finished yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T17:10:18.8222481+05:00 — Task claimed.
- 2026-12-24T17:10:19.6895707+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T17:37:16.6175147+05:00 — Draft PR 869 opened. Next: CI green, an after screenshot, then the owner decides on ready and merge.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Marzigo team can now see who made a Library file and every step that made or used it. **Customers see the file sheet exactly as before.**

**1. An Activity tab on the file sheet, in a staff view only (D1400)**
- It shows who made the file, the AI app and the time to make. A file someone uploaded shows who added it and how.
- Below that, each linked step in plain words, newest first, with its problem if it had one. A step opens today's "What happened" sheet.
- `GET /api/activity/files/:itemId` answers a staff view only. It refuses every customer session, owners included.

**2. The links that were missing**
- `callTool` now collects Library file ids in one place, from what a step was given and what it made. Read tools link nothing.
- So a post is linked to its video, cover and thumbnail, also when the post failed or waits for a yes.
- When AI makes several pictures at once, every picture is linked. Before, only the first one was.
- A repeated request, a check on a cloud copy and the unchanged part of a brand kit link nothing.
- A site audit's report links to the call that asked for the audit.

**Data:** usage migration `0005_call_file.sql` adds the table `call_file` and the index `call_record_org_result_idx`. Expand only. The release deploys `cmo-jobs` before `cmo-app`, so the reader of the new `library_item_ids` field is always there first. On staging, or in a rollback, the two Workers can briefly be out of step: the usage row is retried, then kept in the dead-letter queue. Money is not affected.

## How to test

1. As staff, open a business in the admin console and choose "View as business".
2. Open Library, open a file, then choose Activity.
3. Choose a step: its "What happened" sheet opens.
4. End the view and open the same file as the owner: there is no Activity tab.

New tests cover the links in `callTool`, the lookup, the image set, the route (staff allowed, customers and other businesses refused), the tab and the migration. `tests/files/file-activity.e2e.ts` covers both sides, on a local run only, because it needs a local database.

Checked on this machine: typecheck and lint of the changed packages. No tests ran locally, CI runs them.

## Known limits

- A post made before this change is not linked: it never stored which files it used.
- A retry of one post from a bulk calendar (`social.bulk_post`) is not listed on the file, because the calendar's row names no single post.
- In an older set of pictures, only the first picture names the step that made it.

## Screenshots

To add: the tab in a staff view, from the Preview or staging.

## Follow-ups

None.

## Spec questions

None.

No release note: nothing visible changed for customers.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800707807&installation_model_id=444514&pr_number=869&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F869&variant=show_it_working&signature=3e088e43c23f4c5f705ec98de3a3f55f37bea4c0aa100252d373173195af977e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/869?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
