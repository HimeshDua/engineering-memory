<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MODEL-ID-CHECK",
  "title": "Warn when a supplier drops a fixed model id",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/model-id-check",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/laughing-bohr-a8037b",
  "claimId": "4d29ddfd-feec-4e05-977c-1ca97f3ba291",
  "startedAt": "2026-12-24T19:49:11.5538449+05:00",
  "updatedAt": "2026-12-24T20:28:04.9829631+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New nightly check of fixed model ids. MEDIA-WATCH-MODEL (PR 880) moves one id and adds no check; open PRs 599 865 874 do not add one.",
  "changeRequest": {
    "provider": "github",
    "id": "881",
    "url": "https://github.com/marzigo/marzigo/pull/881",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/model-id-check",
    "title": "Warn the team when a supplier drops an AI model Marzigo uses",
    "updatedAt": "2026-12-24T15:08:02Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MODEL-ID-CHECK: Warn when a supplier drops a fixed model id

## Summary
<!-- engineering-memory:summary:start -->
The team now gets a warning when OpenRouter drops or is ending a model Marzigo uses, before customers hit the failure (built, not merged).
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
- D1409: daily check of every fixed OpenRouter model id against the public all-models list; production emails the team; 30 day warning before a listed end date.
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
- Typecheck (adapters, adapters tests, jobs, jobs tests, app) and Biome on edited files passed; tests not run locally; no live cron run.
- After merging main c2b518ddc: typecheck and Biome passed; a live run of the check found no gone or ending id; added the saved voice model; tests not run.
- PR 881 on ab3c4382d: check, Preview, MCP Inspector and e2e passed; main CI and staging deploy for 868 passed before the merge. The nightly step has not run on staging or production yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T19:49:11.5538449+05:00 — Task claimed.
- 2026-12-24T19:49:12.9172984+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T19:49:27.2308084+05:00 — Task rebound: Planned path replaced by the real session worktree
- 2026-12-24T19:52:19.5616662+05:00 — Committed locally as 9b49ec3b9 on feat/model-id-check; not pushed; independent review running.
- 2026-12-24T19:55:08.9823106+05:00 — Independent review found no bug; its one test gap is fixed. Committed locally, not pushed; push and draft PR wait for Himesh.
- 2026-12-24T20:09:19.7654631+05:00 — Draft PR 881 opened at ab3c4382d by the supervising chat; watching its draft check.
- 2026-12-24T20:23:05.9465349+05:00 — Himesh asked to merge PR 881 once every check is green; marked ready after the draft check passed on ab3c4382d.
- 2026-12-24T20:28:04.9829631+05:00 — Merged PR 881 at Himesh's request.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Marzigo now checks once a day that every OpenRouter model id fixed in the code is still offered. If one is gone, or ends within 30 days, the jobs Worker logs it, and production also emails the team.

No customer sees a change.

## Why

OpenRouter dropped `google/gemini-2.5-flash`. Watching a video then failed on every call, and the only sign was a failed call (fixed in #880).

## How it works

- `packages/adapters/openrouter/pinned.ts` collects the ids from the model maps and constants.
- `cmo-jobs` compares them with OpenRouter's public model list, at the same minute as the daily OpenRouter check. The read is free and needs no key.
- If the list cannot be read or is empty, the daily step fails and alerts on its own. It never reports every model as gone.
- A test reads every file of the OpenRouter adapter, so a new id there cannot be left out.

Decision: D1409.

## Not covered

Options that are not available yet, reAPI's model, Workers AI models, and a model that stays listed but loses the provider a call pins.

## How to test

CI runs the tests. None was run locally. Typecheck and Biome pass, and one live run of the check found no dropped id.

After the merge, the staging log of `cmo-jobs` shows `pinned_models` with status `ok` at the daily check.

## Screenshots

None: no screen changed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800716882&installation_model_id=444514&pr_number=881&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F881&variant=show_it_working&signature=19c6ea487355b02fe0a28d497f461f1d937c81f926a0f7e10d9d14c9ed71bdeb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/881?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
