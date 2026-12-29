<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-399",
  "title": "Filter UI improvements: shared FilterBar for Patients and Templates",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-399-filter-bar",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-399-filter-bar",
  "claimId": "108d0ec1-62c2-4d34-a72d-fbdaaaee84d9",
  "startedAt": "2026-10-20T17:58:39.4420102+05:00",
  "updatedAt": "2026-12-29T22:26:39.1964187+05:00",
  "completedAt": "2026-10-21T22:58:24.7041707+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword hits only. No open PR or active task changes the patient list or template library toolbars; #371 edits library item naming, not filtering.",
  "changeRequest": {
    "provider": "github",
    "id": "394",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/394",
    "state": "closed",
    "isDraft": true,
    "sourceBranch": "feat/sdev-399-filter-bar",
    "title": "[Umbrella] SDEV-399 + SDEV-422: one filter bar for lists, and the Library page redesign",
    "updatedAt": "2026-11-18T14:33:42Z",
    "mergedAt": null,
    "closedAt": "2026-11-18T14:33:42Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-399: Filter UI improvements: shared FilterBar for Patients and Templates

## Summary
<!-- engineering-memory:summary:start -->
Patients and Intake share one filter bar; Library batch progress now stays visible until completion, and patient sorting uses one field definition.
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
- Shared FilterBar in components/universal/data/filter-bar with two consumers (Patients, Templates); state stays with each page in the URL.
- Patients Filter ships Gender only, server-side (gender / gender:not); insurance and contact details left out (need joined or untested searches).
- Add Patient moved into the page heading; View, Sort and Columns folded into Display.
- Branch web runs beside the fax stack on :3004 via .tmp/filter-web (Caddy proxy :4314/:8107), :3000 untouched.
- Library hides empty tabs and shows no counts on Add all; one row action per row, wording says where Add puts the item.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Patients list and template Library (filter bar, tabs, row actions, Add all), Settings sidebar (Patient intake now under Library), e2e specs for both pages; 33 files changed vs dev.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 132 targeted tests pass (patients, templates, filter-bar); web tsc and biome clean on changed files; live browser check on :3004 incl. Medplum gender:not semantics; full rebuild on :3000 healthy. E2E specs not run (CI).
- Review fixes: batch regression failed before the fix and passed afterward; eight Library catalog tests passed.
- Nine focused sort and filter-bar tests passed; Biome checks passed on all six changed files; diff whitespace checks passed.
- Browser indicator assertion updated but not executed; no browser, build, or typecheck run.
- Fixes pushed to PR 398 at c2319e9fd, PR 399 at f1295ad4a, and umbrella PR 394 at 4f75f0029. Relevant file contents match across the stack and umbrella.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-20T17:58:39.4420102+05:00 — Task claimed.
- 2026-10-20T18:15:18.9836764+05:00 — Commit 37666c929 on feat/sdev-399-filter-bar: FilterBar, Patients and Templates migrated, e2e specs updated.
- 2026-10-20T18:15:27.5628516+05:00 — Checks: bun test --isolate patients, templates, filter-bar (132 pass); tsc web clean; biome clean on changed files; live browser check on :3004 incl. Medplum gender:not semantics (AND-ed, includes missing).
- 2026-10-20T18:15:36.7848415+05:00 — Codex deep review found 2 real issues (selection during filter load, stale search e2e step); both fixed.
- 2026-10-20T18:15:40.9039415+05:00 — E2E specs not run; CI runs them.
- 2026-10-20T18:16:12.3845483+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-399-before.png
- 2026-10-20T20:55:39.3142115+05:00 — Library work on the same branch (15 commits ahead of dev, local only, not pushed, no PR): Patients and Templates filter bar got popovers and light motion, then extra motion was removed on request.
- 2026-10-20T20:55:41.7224366+05:00 — Settings: Patient intake moved out of the sidebar into a sub-nav list under Library with a short ease open and close; Library page reworked into settings-style rows in a tray per category.
- 2026-10-20T20:55:44.7485166+05:00 — Library row actions settled after review: icon Preview, soft blue Add, neutral Open; Add says where it adds (Add to Intake); Add all names its target and shows no count.
- 2026-10-20T20:55:47.1288018+05:00 — Library opens on Not added with no All tab; tabs show only when two or more statuses have items, empty tabs hide, and the view moves on when a tab empties (8d9599a0c).
- 2026-10-20T20:55:50.1311966+05:00 — Rebuilt all containers from this branch on :3000 (make rebuild, 5 services ready, 11 healthy). Branch is 2 behind dev and unpushed; no PR yet.
- 2026-10-20T22:05:54.6110655+05:00 — PR 394 opened against dev; Codex review found 2 real issues (Add all unmounting mid-batch, unnamed chip dialog), both fixed with tests
- 2026-10-20T22:22:06.1218556+05:00 — Split: PR 398 (feat/sdev-399-filter-bar-core, base dev) carries SDEV-399; PR 399 (SDEV-422) stacks on it; umbrella PR 394 stays open as draft
- 2026-10-20T22:33:10.2378381+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-399-after.png
- 2026-10-20T22:39:19.9577102+05:00 — Task resumed.
- 2026-10-20T22:56:37.2272037+05:00 — Re-split into 4 stacked PRs: 398 filter bar + Intake list, 400 Patients Gender filter, 401 (SDEV-422) menu views, 399 (SDEV-422) Library page; backups backup/sdev-399-filter-bar-core-2026-10-20 and backup/sdev-422-library-redesign-2026-10-20
- 2026-10-20T23:06:43.0638257+05:00 — Status 2026-10-20: PRs 398, 400, 401, 399 open, umbrella 394 draft; none merged. Merge order 398, 400, 401, 399. Waiting for review.
- 2026-10-20T23:07:04.8252784+05:00 — Ready for review: PRs 398 and 400 (umbrella 394); prototype link added at the top of each PR description
- 2026-10-21T22:58:03.3595415+05:00 — Status 2026-10-21: split PRs 398 (filter bar + Intake list) and 400 (Patients Gender filter) merged into dev on 2026-10-20 with 399 and 401 of SDEV-422. Umbrella 394 stays open as a draft for whole-diff review, never merged. Later URL-backed filter state continues under SDEV-425.
- 2026-10-21T22:58:24.7041707+05:00 — Task closed as completed: Split PRs 398 and 400 merged into dev on 2026-10-20 (with 399 and 401 of SDEV-422); umbrella 394 kept as draft for whole-diff review, never merged
- 2026-12-29T22:26:39.1964187+05:00 — Change request state refreshed: draft to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Design prototype: https://claude.ai/artifact/8Bk85FE2i2znJaPMbV1U1e

> **Umbrella PR: for whole-diff review only. Do not merge.** It covers two tickets and merges through one PR for each. This PR stays open.
>
> 1. **#398, SDEV-399:** the filter bar, first on the Intake template list. Base `dev`.
> 2. **#400, SDEV-399:** the Patients Gender filter on the bar.
> 3. **#401, SDEV-422:** Library's views as sub-links in the Settings menu (`?view=`).
> 4. **#399, SDEV-422:** the Library page: settings rows, tabs, Add all, starter set hidden.
>
> Each stacks on the one before. Merge in this order, with a regular merge or rebase-and-merge.

## Blueprint milestone

- **SDEV-399, Filter UI improvements:** one filter bar for every list, used first on Patients and the Intake template library.
- **SDEV-422, Library Page Redesign:** the Settings Library page is reworked to match.

**Filter bar** (SDEV-399, `components/universal/data/filter-bar/`)
- One row holds views with counts, search, Filter, Display and the page's own buttons. The filters that are on show as chips beneath it.
- Filter opens a popover of checkboxes. With a single field, it opens straight on the values. Chips flip between "is" and "is not", reopen their values, and remove.
- Display holds layout, order and columns in one popover.
- Below `sm`, the view tabs become a select. Taller rows on touch screens.
- Every part is optional and controlled, so each page keeps its state where it already lives, usually the address.

**Patients**
- A Gender filter: `gender=a,b` means any of, and `gender.not=a,b` means none of. The list, the export and the bulk delete all use the same search.
- The empty state offers "Clear filters" when filters hide everything.

**Intake library** (`/settings/templates`): the status tabs and search use the filter bar.

**Settings > Library** (SDEV-422)
- The page's "Patient intake" card is gone. All templates, Intake forms, Screeners and Intake packets are sub-links under Library in the Settings menu, and in the phone menu. They unfold while Library is open. The view lives in `?view=`.
- Templates are settings rows in a tray per category. Each row has one action, Add or Open, of one width, plus an icon Preview button. Add uses the soft blue info pair, and its tooltip says it adds a draft copy to Intake.
- The tabs are Not added, Added and Updates. There is no All, and the page opens on Not added. Empty tabs are hidden, and with a single status there are no tabs.
- "Add all templates" (or the view's own kind) adds what is shown, forms before packets, through the existing batch.
- The Primary care starter set is the whole Library today. So its banner and the Starter sets link are hidden until a second set exists. The sets page still opens by address.
- Repeated information is removed: the per-row Added chip, and the title and count over a single category.

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (not run locally; CI runs it)
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes (none needed)
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [x] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (no lifted code)

- `bun test --isolate` on the filter bar, Patients `_lib`, the Intake library, Settings layout and nav, the Library catalog, packet and adoption tests, and `tests/stack/ui-policy.test.ts`: all pass.
- `tsc -p apps/web/tsconfig.json --noEmit`: clean. Biome from the repo root at `--diagnostic-level=error` on changed files: clean. `bun run lint:css`: clean.
- Live checks on a local stack, desktop (1440) and phone (390), with motion on and with reduced motion: no page errors and no horizontal scroll. The Gender filter's "is not" semantics were checked against Medplum.
- A Codex (gpt-6.1-sol) review of the branch found two issues, both fixed with tests. Add all unmounted itself while it ran, and a chip's values dialog had no name.
- E2E specs were updated (`patients.spec.ts`, `intake-templates.spec.ts`) but not run locally.

## Architecture and security impact

- Web only. No API, schema or permission change.
- The new filter is a plain FHIR `gender` search inside the existing clinic compartment.
- `nav.ts` gains optional `views` on a nav item. Only Library uses it.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/394?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795107937&installation_model_id=432349&pr_number=394&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F394&signature=bc9978482259229dc5b55e7534a2a444a3f8d4dc0861fc229f6ccfa5ab9596dd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
