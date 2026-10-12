<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-371",
  "title": "Bulk delete patients and intake packets",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-371-bulk-delete",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-371-bulk-delete",
  "claimId": "19b43942-1d24-428d-a611-72e9ad8f10f4",
  "startedAt": "2026-10-09T20:23:41.7378340+05:00",
  "updatedAt": "2026-10-12T14:42:11.8073096+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword noise: open PRs 262-287 cover encounters, registration, packet PDF and consents; SDEV-373 is the appointment card. None add multi-select delete to the patient list or the packet library.",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned PR (not opened): Bulk delete on the patient list and the packet library. Patients: Delete in the selection bar; a dialog names everyone (with DOB and MRN), deletes one by one through the existing audited endpoint with progress, keeps failures with reasons, stops on 401/403, counts 404 as gone, up to 100. Packets: checkboxes on the clinic own packets, controls beside the section heading; the dialog splits deletable from kept (sent or completed) with reasons and archive advice. One selected row opens the existing single-delete dialog. DataTable gains optional selection; SelectionBar is shared. No API change. Open question: squash the three local commits into one before push.
<!-- engineering-memory:change-description:end -->
