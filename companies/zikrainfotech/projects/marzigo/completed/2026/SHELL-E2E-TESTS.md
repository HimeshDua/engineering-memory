<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SHELL-E2E-TESTS",
  "title": "Fix the shell e2e tests for Report a problem and What is new",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/shell-e2e-tests",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/shell-e2e-tests",
  "claimId": "a878f947-d0c2-4f9a-9d63-998d3c9c0d39",
  "startedAt": "2026-12-15T18:16:55.8879959+05:00",
  "updatedAt": "2026-12-15T13:33:45Z",
  "completedAt": "2026-12-15T13:33:45Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical tasks only (THECMO-188, THECMO-228-AUTO-REPORT, THECMO-244). This fixes e2e tests broken on main by PRs 755 and 756, which merged with e2e cancelled; it blocks PR 758.",
  "changeRequest": {
    "provider": "github",
    "id": "761",
    "url": "https://github.com/marzigo/marzigo/pull/761",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/shell-e2e-tests",
    "title": "Shell e2e: match the feedback dialog and load axe before What's new opens",
    "updatedAt": "2026-12-15T13:33:48Z",
    "mergedAt": "2026-12-15T13:33:45Z",
    "closedAt": "2026-12-15T13:33:45Z"
  }
}
engineering-memory:metadata:end -->

# SHELL-E2E-TESTS: Fix the shell e2e tests for Report a problem and What is new

## Summary
<!-- engineering-memory:summary:start -->
Shell e2e tests for Report a problem and What is new pass again on Previews, so PRs that touch the shell or gateway can merge.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 758 e2e failed 3 shell tests unrelated to it: report-problem (2) and whats-new (1). PRs 755 and 756 merged with e2e cancelled, so these never ran on a Preview.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
report-problem.e2e.ts tested the pre-756 dialog (Send on empty, Send after a bad file, a toast). whats-new.e2e.ts called loadAxe after app.open; addInitScript only reaches later pages, so axe was undefined.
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
- tsc -p tests clean; Biome clean on both files. Local e2e not run (needs a built dev server and the test mailbox); the Preview e2e is the check.
- Round 2 head 55e9f865e: web tsc clean, Biome clean, whats-new unit tests 4/4.
- PR 761 head 55e9f865e all green before merge: check job, Preview, e2e (shell area incl. report-problem 4/4 and whats-new axe). MCP Inspector skipped by ci.yml rule (no connector file changed); Deploy to staging and Proof skipped as on every PR.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T18:16:55.8879959+05:00 — Task claimed.
- 2026-12-15T18:16:56.4689461+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T18:26:29.8883187+05:00 — Ticket: THECMO-258; this fix unblocks PR 758 (VIDEO-REAPI-FACE)
- 2026-12-15T18:28:47.7445211+05:00 — Round 2: report-problem passed 4/4 on the Preview. whats-new then found a real serious axe issue (scrollable-region-focusable on the notes area); the notes are now a focusable section named Release notes with an inset focus ring (whats-new.tsx, whats-new.module.css).
- 2026-12-15T18:33:40.8205138+05:00 — Merged PR 761 with a merge commit; next: merge main into PR 758 so its shell e2e runs against the fixed tests.
- 2026-12-15T13:33:45Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Three shell e2e tests failed on #758's Preview. #758 doesn't touch them. They broke when #755 and #756 merged with their own e2e cancelled, so they never ran on a Preview. Any PR that runs the shell area hits them.

- `tests/shell/report-problem.e2e.ts` now tests the dialog as it is after #756:
  - Send is off until there are words, so the test checks that it's disabled. The old test clicked it on an empty form and waited until it timed out.
  - A bad screenshot is refused when it's picked. The test checks the error and that no file is attached. The old test clicked Send next, which sent the report and cleared the error.
  - A sent report shows its id on a "Report sent" screen, not in a toast. The test reads the id there and closes it with Done before it opens the dialog again.
- `tests/shell/whats-new.e2e.ts` loads axe before the page opens. `loadAxe` adds an init script, and that script reaches only pages opened after it. Before, it was called after `app.open`, so `axe.run` was undefined.

- `apps/web/src/components/whats-new.tsx`: once axe loaded, it found a serious issue on the Preview. The notes area scrolls, but a keyboard couldn't reach it (`scrollable-region-focusable`). It's now a section named "Release notes" that takes focus. The focus ring sits just inside its edge, and the bottom fade turns off while it has focus, so the whole ring shows.

## How to test

- `tsc -p tests`, the web typecheck and Biome are clean. The What's new unit tests pass (4 of 4).
- The Preview e2e runs the shell area.

<!-- engineering-memory:change-description:end -->
