<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-422",
  "title": "Library Page Redesign",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-422-library-redesign",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-422-library-redesign",
  "claimId": "adbf5dd2-1d54-4e7a-b7cf-666b70bf3857",
  "startedAt": "2026-10-20T22:08:54.7950034+05:00",
  "updatedAt": "2026-10-20T19:14:51Z",
  "completedAt": "2026-10-20T19:14:51Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Split out of the SDEV-399 umbrella (PR 394): SDEV-399 keeps the filter bar, SDEV-422 takes the Library menu views and page redesign",
  "changeRequest": {
    "provider": "github",
    "id": "399",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/399",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-422-library-redesign",
    "title": "SDEV-422: Library page redesign: settings rows, status tabs, Add all",
    "updatedAt": "2026-10-20T19:15:45Z",
    "mergedAt": "2026-10-20T19:14:51Z",
    "closedAt": "2026-10-20T19:14:51Z"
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
- 2026-10-20T22:56:40.0548124+05:00 — Re-split: PR 401 menu views (in-between catalog, 171 tests pass), PR 399 Library page now based on 401; merge order 398, 400, 401, 399
- 2026-10-20T23:06:45.6643289+05:00 — Status 2026-10-20: PR 401 (menu views) and PR 399 (Library page) open, not merged, pushed. Merge order 398, 400, 401, 399. Waiting for review.
- 2026-10-20T23:07:16.3249617+05:00 — Ready for review: PRs 401 and 399 (umbrella 394); prototype link added at the top of each PR description
- 2026-10-20T19:14:51Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Design prototype: https://claude.ai/artifact/8Bk85FE2i2znJaPMbV1U1e

> Split from the umbrella #394 (kept open for whole-diff review). Stack, merged in this order: #398 → #400 → #401 → #399. Use a regular merge or rebase-and-merge, not squash.

## Blueprint milestone

SDEV-422, Library Page Redesign, part 2 of 2: the Library page itself. The Settings menu views landed in #401.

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

- On this branch alone: `bun test --isolate` on Settings, templates, Library, layouts and `tests/stack/ui-policy.test.ts`: 171 pass, 0 fail.
- `tsc -p apps/web/tsconfig.json --noEmit`: clean. Biome from the repo root at `--diagnostic-level=error` on changed files: clean.
- Live checks on a local stack (desktop 1440, phone 390, motion on and reduced) were done on the umbrella; no page errors and no horizontal scroll.
- A Codex (gpt-6.1-sol) review of the umbrella found two issues, both fixed with tests. The one in this PR: Add all unmounted itself while it ran.

## Architecture and security impact

- Web only. No API, schema or permission change.
- No API, schema or permission change.


<!-- engineering-memory:change-description:end -->
