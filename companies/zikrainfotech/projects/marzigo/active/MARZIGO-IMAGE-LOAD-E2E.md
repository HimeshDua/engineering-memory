<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-IMAGE-LOAD-E2E",
  "title": "Image load e2e checks poll until the picture loads",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/e2e-image-load-wait",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/unruffled-goldwasser-92508e",
  "claimId": "e07087f5-b452-438b-b98c-9295430c51a6",
  "startedAt": "2026-12-04T02:12:58.2795796+05:00",
  "updatedAt": "2026-12-04T02:29:12.0133173+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Possible matches are other open PRs and the empty placeholder branch fix/e2e-image-load-poll from this task; no open PR changes the image load checks",
  "changeRequest": {
    "provider": "github",
    "id": "610",
    "url": "https://github.com/marzigo/marzigo/pull/610",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/e2e-image-load-wait",
    "title": "e2e: wait for images to load before checking them",
    "updatedAt": "2026-12-03T21:18:13Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-IMAGE-LOAD-E2E: Image load e2e checks poll until the picture loads

## Summary
<!-- engineering-memory:summary:start -->
Image e2e checks now wait for the picture to load, so a slow Preview no longer fails the brand kit test.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
brand-kit.e2e.ts checked logo and icon naturalWidth once right after toBeVisible; PR 587 run 47163249604 failed at line 175 when the image was visible but not loaded.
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
- 2026-12-04T02:12:58.2795796+05:00 — Task claimed.
- 2026-12-04T02:17:05.5974376+05:00 — Replaced the one-shot checks in brand-kit.e2e.ts (logo, icon) and file-link.e2e.ts (PNG read link) with expect.poll, 15 s, 250 ms, with a message.,Left full-logo.e2e.ts (in-page retry loop with src reset), landing.e2e.ts (awaits decode) and uploads.e2e.ts (already polls) unchanged.,Checks: Biome on both files clean; tsc -p tests has no errors in the changed files; e2e run of both files against the local stack on :8787 (perf-speed-sprint worktree): file-link 3/3 pass, brand-kit 3/3 pass on second run after a blank first page load.,Commit 1c7d0626 on fix/e2e-image-load-wait in the unruffled-goldwasser worktree; not pushed, no PR yet. Planned worktree fix-e2e-image-load-wait is empty and detached; awaiting OK to remove it and rebind.
- 2026-12-04T02:18:30.8100835+05:00 — Pushed fix/e2e-image-load-wait and opened draft PR 610.
- 2026-12-04T02:20:31.6699590+05:00 — Task rebound: Session hook allows edits only in the session worktree; the empty planned worktree was removed
- 2026-12-04T02:29:12.0133173+05:00 — Codex review (gpt-6.2-sol, medium) of commit 1c7d0626: no findings; agrees full-logo, landing and uploads do not have the race.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
The brand kit Look row e2e test checked the logo and icon once, right after `toBeVisible`. Visible does not mean loaded, so a slow image on a Preview failed the check. PR 587's e2e run failed this way at `tests/context/brand-kit.e2e.ts:175` ([run 47163249604](https://github.com/marzigo/marzigo/actions/runs/47163249604/job/144474712307)).

- `tests/context/brand-kit.e2e.ts`: the logo and icon load checks now use `expect.poll` (15 s, every 250 ms, with a message), like `tests/files/uploads.e2e.ts`.
- `tests/library/file-link.e2e.ts`: the PNG read link check had the same one-shot `naturalWidth` read. It now polls too.

Left as they are:
- `tests/context/full-logo.e2e.ts` already retries inside the page and reloads the image source.
- `tests/landing/landing.e2e.ts` awaits `decode()` before it reads `naturalWidth`.
- `tests/files/uploads.e2e.ts` already polls.

Test-only change. No app code, contracts or migrations.

## How to test
```bash
pnpm exec e2e run tests/context/brand-kit.e2e.ts tests/library/file-link.e2e.ts
```
Locally against a `pnpm dev` stack: `file-link` 3 of 3 pass, `brand-kit` 3 of 3 pass. Biome is clean on both files.

## Follow-ups
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798924693&installation_model_id=444514&pr_number=610&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F610&variant=start_proof&signature=1e85bd7c3b27c2b4acda9f3b9e54050d673228e8d67c7bc168ee6eba8353b08c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/610?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
