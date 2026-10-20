<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-422",
  "title": "Library Page Redesign",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-422-library-redesign",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-422-library-redesign",
  "claimId": "adbf5dd2-1d54-4e7a-b7cf-666b70bf3857",
  "startedAt": "2026-10-20T22:08:54.7950034+05:00",
  "updatedAt": "2026-10-20T22:33:13.7198739+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Split out of the SDEV-399 umbrella (PR 394): SDEV-399 keeps the filter bar, SDEV-422 takes the Library menu views and page redesign",
  "changeRequest": {
    "provider": "github",
    "id": "399",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/399",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-422-library-redesign",
    "title": "SDEV-422: Library page redesign",
    "updatedAt": "2026-10-20T17:21:31Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-422: Library Page Redesign

## Summary
<!-- engineering-memory:summary:start -->
The Settings Library opens on templates not added yet, lists its views in the Settings menu, and gives each row one clear action.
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
- 2026-10-20T22:08:54.7950034+05:00 — Task claimed.
- 2026-10-20T22:22:13.3384666+05:00 — Split from umbrella PR 394; PR 399 stacked on PR 398 (SDEV-399). Checks on branch: tsc clean, biome clean, settings/templates/library/universal tests + ui-policy all pass
- 2026-10-20T22:31:40.9986168+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-422-before.png
- 2026-10-20T22:33:13.7198739+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-422-after.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
> Split from the umbrella PR #394 (kept open for whole-diff review). **Stacked on #398 (SDEV-399): merge that one first**, then retarget this PR to `dev`. Use a regular merge or rebase-and-merge, not squash, so this branch keeps a clean diff after the base merges.

## Blueprint milestone

SDEV-422, Library Page Redesign: the Settings Library page is reworked to match the new filter bar.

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

- On this branch: `bun test --isolate` on Settings layout and nav, the Library catalog, packet and adoption tests, universal components and `tests/stack/ui-policy.test.ts`: all pass.
- `tsc -p apps/web/tsconfig.json --noEmit`: clean. Biome from the repo root at `--diagnostic-level=error` on changed files: clean.
- Live checks on a local stack (desktop 1440, phone 390, motion on and reduced) were done on the umbrella; no page errors and no horizontal scroll.
- A Codex (gpt-6.1-sol) review of the umbrella found two issues, both fixed with tests. The one in this PR: Add all unmounted itself while it ran.

## Architecture and security impact

- Web only. No API, schema or permission change.
- `nav.ts` gains optional `views` on a nav item. Only Library uses it.

<!-- engineering-memory:change-description:end -->
