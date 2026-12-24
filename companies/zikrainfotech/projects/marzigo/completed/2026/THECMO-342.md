<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-342",
  "title": "Library: show the Marzigo team who made a file and where it was used",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/library-file-activity",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/library-file-activity",
  "claimId": "66372a1b-0334-4faa-bc0c-0196733d1d51",
  "startedAt": "2026-12-24T18:21:07.9037271+05:00",
  "updatedAt": "2026-12-24T18:22:22.3116799+05:00",
  "completedAt": "2026-12-24T18:22:22.3116799+05:00",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Same work as the completed record LIBRARY-FILE-ACTIVITY (PR 869, merged). The owner made ticket THECMO-342 after the merge and asked for the record under that number. A completed record cannot be renamed.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-342: Library: show the Marzigo team who made a file and where it was used

## Summary
<!-- engineering-memory:summary:start -->
The Marzigo team can see who made a Library file and every step that made or used it, in a read-only staff view. Customers see no change. Ticket THECMO-342, PR 869. Earlier record: LIBRARY-FILE-ACTIVITY.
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
- D1400: the tab shows in a staff view only, and the route refuses every customer session (owner choice).
- callTool collects Library ids in one place for every tool that is not a read, in place of code in each tool.
- Links live in the new usage table call_file; an index on call_record.result_ref finds older steps with no backfill.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review round 1: a route missing from the route list test, a slow lookup for a busy business, and a page error when the tab opened just after a deploy.
2. Review round 2: a large file saved by an AI app, a brand kit change, a cloud copy check, a replayed request, a site audit report and a step waiting for a yes now link and read correctly.
3. A long name or email no longer widens the sheet at 375 px.
4. A video joined from several clips now shows its time to make.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Library file sheet in a staff view, usage message and writer, image job finish row, usage migration 0005.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 869 on 43af6e372: check job, Preview, MCP Inspector and e2e passed (142 passed, 85 skipped). The customer-view test ran on the Preview.
- Typecheck and Biome clean on changed files. Three independent read-only reviews. No tests ran locally.
- Not run: the staff-side browser test (local database only), so nobody has seen the staff tab in a real browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T18:21:07.9037271+05:00 — Task claimed.
- 2026-12-24T18:21:09.1435457+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T18:21:26.0469617+05:00 — Task rebound: The work was done on this branch and worktree, merged in PR 869.
- 2026-12-24T18:21:57.8514142+05:00 — PR 869 merged 2026-12-24 13:16 UTC as 2a41aae7e. Not in production; it goes out with the next release.
- 2026-12-24T18:21:59.0778666+05:00 — Ticket THECMO-342 created in Projects OS and moved to Done, start and due 2026-12-24, tag feedback.
- 2026-12-24T18:22:00.0968210+05:00 — Still owed: one after screenshot of the sheet in a staff view.
- 2026-12-24T18:22:17.9348410+05:00 — The staging deploy of 2a41aae7e passed (CI run 51592876195).
- 2026-12-24T18:22:22.3116799+05:00 — Task closed as completed: PR 869 merged 2026-12-24 as 2a41aae7e. Ticket THECMO-342 is Done.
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

New tests cover the links in `callTool`, the lookup, the image set, the route (staff allowed, customers and other businesses refused), the tab and the migration.

**Customers see no change:** `tests/files/files.e2e.ts` opens a saved file as its owner, on every Preview. It checks that the sheet has Details and Versions only, that the browser neither asks for the activity nor downloads the tab's code, and that the server answers 403.

`tests/files/file-activity.e2e.ts` covers the staff side. It needs a local database, so it is skipped on a Preview.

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
<!-- engineering-memory:change-description:end -->
