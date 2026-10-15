<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-371",
  "title": "Bulk delete patients and intake packets",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-371-bulk-delete",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-371-bulk-delete",
  "claimId": "19b43942-1d24-428d-a611-72e9ad8f10f4",
  "startedAt": "2026-10-09T20:23:41.7378340+05:00",
  "updatedAt": "2026-10-15T11:56:18Z",
  "completedAt": "2026-10-15T11:56:18Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword noise: open PRs 262-287 cover encounters, registration, packet PDF and consents; SDEV-373 is the appointment card. None add multi-select delete to the patient list or the packet library.",
  "changeRequest": {
    "provider": "github",
    "id": "327",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/327",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-371-bulk-delete",
    "title": "Delete several patients or packets at once (SDEV-371)",
    "updatedAt": "2026-10-15T11:56:21Z",
    "mergedAt": "2026-10-15T11:56:18Z",
    "closedAt": "2026-10-15T11:56:18Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-371: Bulk delete patients and intake packets

## Summary
<!-- engineering-memory:summary:start -->
Clinic admins can now select many patients, or many of their own intake packets, and delete them in one go, with each refusal named and the rest still deleted.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Patients and intake packets could only be deleted one row at a time from their row menus; clearing test or duplicate records took many clicks.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No new bulk API: the page loops the existing per-item endpoints (DELETE /v1/patients/:id, packet remove), one at a time; each is already authorized, audited and atomic, so partial failure stays clean and progress is visible.
- Sequential, not parallel: each patient delete takes the clinic intake lock, so parallel requests would only queue; a 403 stops the run since every other delete would fail too.
- Patients cap at 100 per run (the largest page size); packets select only the clinic own rows, never default copies, and only rows the current filter shows.
- DataTable gains optional row selection and SelectionBar becomes shared, with two real consumers (patients list, packet library).
- Run loops stop on page leave rather than finishing in the background: each delete is atomic and the remaining rows stay visible, which is safer than surprise deletions after navigation.
- User chose a minimal patients bulk dialog: count-only question, no patient list; only patients not deleted are named, with reasons. Packets dialog keeps its list (it splits deletable from kept).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Patients bulk delete: 404 counts as gone (left out of retry and selection), 401 stops like 403, leaving the page stops the run, patients unselected during loading are dropped, DOB and MRN shown per row.
2. Packets bulk delete: removals commit onto the newest snapshot, a run cannot start twice, leaving the page stops it, archive advice only for unarchived kept packets.
3. UX: one selected row opens the existing single-delete dialog; packet selection sits in the section heading so rows do not shift; progress announced; focus returns to the list when the selection empties.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web patients list page, new delete-patients-dialog, _lib/patient-deletion (deletePatients, PATIENT_BULK_DELETE_LIMIT)
- apps/web template library packets tab, library-dialogs DeleteManyDialog, _lib/bulk-deletion, use-template-library removePackets
- apps/web shared DataTable (optional selection) and new universal/data/selection-bar; docs/roles-and-administration.md two one-line notes
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc --build clean; root biome lint --diagnostic-level=error clean on changed files; 108 related unit, DOM and stack tests pass with bun test --isolate. No browser check run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-09T20:23:41.7378340+05:00 — Task claimed.
- 2026-10-09T20:38:45.4161343+05:00 — Implemented both bulk deletes on feat/sdev-371-bulk-delete (commit 4b4906b74); tsc, root biome lint, and 100 related unit and stack tests pass; Opus review round started.
- 2026-10-09T21:00:41.7971170+05:00 — Two Opus reviews applied in fix commit 4bdf9a0de; a third Opus review of the fixes is running.
- 2026-10-09T21:09:46.1855206+05:00 — Third Opus review applied in d9712fa72 (focus after single delete from a selection, stopped-run and archive copy). Branch has 3 local commits, not pushed; awaiting user OK to squash and push, plus before/after screenshots.
- 2026-10-12T14:29:30.0113841+05:00 — Local stack rebuilt from feat/sdev-371-bulk-delete at the user request (was sdev-381-pending-invite-schedule); all services healthy, web serves the branch code.
- 2026-10-12T14:42:11.8073096+05:00 — User approved the dialog UX after two copy rounds (commits 6d1ce0a02, 144553928); 5 local commits, not pushed; awaiting OK to squash, push and open the PR.
- 2026-10-14T17:49:08.4558064+05:00 — Merged dev (defaults moved to the Library; packets list now only clinic-owned), checkbox dash fix, opened PR #327 to dev; 86 targeted tests, tsc and biome lint pass
- 2026-10-14T18:05:33.4388105+05:00 — Self-review (Opus bugs, Sonnet redundancy): fixed dark indeterminate checkbox, packet run stops on 401/403, stopped dialog copy, focus target on empty page, hidden-filter selection; shared useFocusAfterDelete and DOM test window; 189 targeted tests pass
- 2026-10-14T18:18:32.6970105+05:00 — Handed off for lead review on PR #327
- 2026-10-14T18:28:38.8213191+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-371-after.png
- 2026-10-14T21:35:02.7863664+05:00 — Second self-review (Opus): fixed search-term mismatch, clinic switch mid-lookup, silent no-match delete, untried packets after 403; merged packet-deletion modules; ~344 lines cut incl. duplicate tests; 184 targeted tests pass
- 2026-10-15T11:56:18Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr-recordings:start -->
### Recording · latest tested version — `27188a85`

https://github.com/user-attachments/assets/6e79a189-1248-4061-932f-e0de03f7d1e3

### Recording · earlier fixes — `a6633b66`

https://github.com/user-attachments/assets/18f1c074-f53b-4378-b307-3bb709e49550

<!-- summit-pr-recordings:end -->

My wording:

Claude's wording:

<!-- summit-pr-e2e:start -->
### PR acceptance review
<!-- Review SHA256: 148ee28bd9d7c626d212e4a5492cceab58ec28441b0cce782f2ccc704823c626 -->
PR head: 27188a85ae06a0f22f43af3a6b70ef16cbe2a635
Result: **PASSED** · 5 selected scenarios · 50.4 seconds
Scope: managed web checkout; Bulk-delete web acceptance at the exact PR revision using the existing synthetic API/Medplum. Recent dev-merge backend/auth/visit-agent changes, migrations, registration, consent workflows, and patient visit-summary link revocation are excluded. This does not attest the complete merged backend.

<!-- Recording hosted above: https://github.com/user-attachments/assets/6e79a189-1248-4061-932f-e0de03f7d1e3 -->
<!-- summit-pr-e2e:end -->

## Blueprint milestone

SDEV-371: staff can tick several patients on `/patients`, or several packets under Settings → Templates → Packets, and delete them in one go.

**How it deletes**
- No new bulk API. The page calls the existing audited per-item endpoint once per row, one after another: `DELETE /v1/patients/:id`, and the packet `remove` lifecycle action with its expected version.
- The server still checks each item: role, version, and what depends on it.
- Patients: at most 100 at a time. A refused role or an ended session stops the run at once. A patient already gone (404) counts as done. Others that fail stay in the dialog with their reason, and a second try goes only to them.
- Packets: a refused role or an ended session also stops the run. Before asking, the page splits the selection into packets it can delete and packets it keeps, with the reason (a system default, sent to patients, completed by patients, or used in another packet). Kept packets stay selected, and archiving is offered only for those not archived yet.

**What staff see**
- A checkbox column. The header box ticks the current page only. Some ticked shows a filled dash.
- Patients: a selection bar with Delete. The dialog asks by count ("Delete 3 patients?") and names only patients that were not deleted.
- Packets: Delete sits beside the "Your packets" heading. The count shows only when packets span more than one page, and the clear button only when more than one is ticked. One ticked packet uses the row menu's existing dialog.
- A row hidden by a filter is never deleted. It stays ticked for when it shows again.
- Focus returns to the list after a delete removes the button that opened the dialog, even when the page empties.
- Deleting one patient uses the same short text as the bulk dialog.

**Shared code** (new props on shared components are optional and default to today's behaviour)
- `DataTable` takes `selection` (`selected`, `onChange`, `label`).
- New `SelectionBar` for both pages.
- `ui/checkbox.tsx`: an indeterminate box is filled and shows a dash, in light and dark mode. Its shadcn manifest hash is re-recorded.
- New `useFocusAfterDelete` hook, used by both pages.
- New `components/__tests__/dom-window.ts`: one happy-dom setup for the new DOM tests.
- The four delete dialogs take a required `finalFocus`. `TemplateLibrary` gains `removePackets(urls)`.

**Merged with dev**: dev moved default packets to the Library, so this page lists only the clinic's own packets, and bulk delete selects from that one list.

**Checks run**: `tsc --build`, `biome lint` on changed files, and `bun test --isolate` on the UI policy, Mira, provenance and UI shell guards, data table, patient list, patients and templates tests: 184 pass. Two self-review rounds fixed small edge cases and cut repeated code, tests and comments (latest: 0352a6c92). No browser check yet; the e2e spec text was updated but not run.

## Review fixes (a6633b669)
- Patient deletion now intersects selected IDs with the current clinic, search, and age filter. Rows hidden by filters remain selected and undeleted; matching rows on other pages still participate. A changed filter during lookup cancels the confirmation.
- Packet deletion checks persisted, clinic-scoped Tasks before confirmation, across pages and packet versions. Assigned/completed packets are kept with their reason. Failed reads or changed filters/selection do not open confirmation. The server remains the final guard.
- Verification: 47 focused tests passed, targeted Biome checks passed, and independent review findings were resolved. Five recorded local Tester Army E2E scenarios passed against exact commit a6633b669 using freshly created synthetic patients, packets, and a real assignment, verified through actual API readback and UI. The harness, fixtures, MCP configuration, and videos remain local and are absent from the PR.
- Local E2E scope: exact PR frontend with the existing synthetic API/Medplum through loopback CORS bridges. Patient visit-summary link revocation is excluded because the shared backend is older.

**Follow-ups, not in this PR**
- The single patient dialog still offers a retry after a 404.
- The patients selection bar still pushes the rows down.
- `patient-table.tsx` keeps its own "Select all" / "Clear selection" labels.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/327?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794574094&installation_model_id=432349&pr_number=327&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F327&signature=d6eee8e56696c9a272b3f466a589774d5fb1a29f99641383a198d6b2ab3a6425"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->




<!-- engineering-memory:change-description:end -->
