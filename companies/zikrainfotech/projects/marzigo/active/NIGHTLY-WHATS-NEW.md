<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "NIGHTLY-WHATS-NEW",
  "title": "Nightly e2e: What's new test fails when staging has no unreleased notes",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/nightly-whats-new",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/nightly-whats-new",
  "claimId": "db57c7f0-731c-49d4-99b0-ae5361f2703e",
  "startedAt": "2026-12-23T14:47:37.9021111+05:00",
  "updatedAt": "2026-12-23T15:26:37.2667697+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or active task edits whats-new.e2e.ts, audit-step.e2e.ts or apps/web/vite.config.ts; earlier nightly tasks fixed other tests.",
  "changeRequest": {
    "provider": "github",
    "id": "847",
    "url": "https://github.com/marzigo/marzigo/pull/847",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/nightly-whats-new",
    "title": "Nightly e2e: What's new tests skip when the build has no notes",
    "updatedAt": "2026-12-23T09:55:17Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# NIGHTLY-WHATS-NEW: Nightly e2e: What's new test fails when staging has no unreleased notes

## Summary
<!-- engineering-memory:summary:start -->
The nightly browser run no longer fails when staging has no unreleased notes, and a broken release-notes step now fails the CI build instead of passing silently.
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
- 2026-12-23T14:47:37.9021111+05:00 — Task claimed.
- 2026-12-23T14:47:38.8608321+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T14:50:27.9595821+05:00 — Root cause: v0.2.104 commit had zero new notes, so staging hid the What's new row and the test treated that as an error. Fix committed locally, not pushed. Checks: tests and web typecheck, Biome, docs check; no e2e run yet. Next: push, draft PR, run nightly by hand on the branch.
- 2026-12-23T15:26:37.2667697+05:00 — Nightly run 51303142514 on cbc0d666b: attempt 1 failed 3 unrelated tests because PR 846 deployed to staging mid-run (18 asset 404s, 10:04:46 to 10:05:17 UTC); attempt 2 green, 439 passed. PR 847 is a draft, check job green. Zero-notes skip not exercised yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- **What's new tests:** the nightly run failed because staging ran the v0.2.104 commit, which added no release notes, so the What's new row was correctly hidden. The Pages nav now carries the build's note count (`data-release-notes`). The tests skip, with a reason, only when it is zero. A row that is missing while there are notes still fails.
- **Web build:** in CI, the build fails when it cannot read the release notes. Before, it went out with none.
- **Audit step test (flaky):** the Copy button fades from "Copied" back to "Copy" after 1.6 s, and axe sometimes scanned during the fade. The test now waits for the change first.

No release note: nothing visible changed. Decision: D1372.

## How to test

- Run "Nightly e2e on staging" from the Actions tab on this branch.
- Checked locally: typecheck for `tests` and `apps/web`, Biome on the changed files, `docs:check`, and the web build config with readable and unreadable notes. The full `pnpm check` and the browser tests were not run locally.
- The zero-notes skip runs only after this is merged and staging has no unreleased notes.

## Screenshots

Not needed: nothing visible changed.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800611717&installation_model_id=444514&pr_number=847&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F847&variant=show_it_working&signature=435cce695fc2cb9f99064896e5b70ccea633e9b4166db6433f05fa7adb5f965f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/847?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
