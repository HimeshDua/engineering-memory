<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-JOBS-DEV-STATE",
  "title": "Local usage log: cmo-jobs dev uses the shared local state",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/jobs-dev-persist",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/jobs-dev-persist",
  "claimId": "75cb4c7d-3aef-4cdd-9202-f1c71ea7dfd9",
  "startedAt": "2026-12-04T00:40:23.8200899+05:00",
  "updatedAt": "2026-12-03T20:57:26Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or active record edits apps/jobs/package.json; this is a one-line dev script fix",
  "changeRequest": {
    "provider": "github",
    "id": "602",
    "url": "https://github.com/marzigo/marzigo/pull/602",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/jobs-dev-persist",
    "title": "Local dev: cmo-jobs shares the local state, so Activity shows local calls (D928)",
    "updatedAt": "2026-12-03T20:57:26Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-JOBS-DEV-STATE: Local usage log: cmo-jobs dev uses the shared local state

## Summary
<!-- engineering-memory:summary:start -->
Local tool calls now show on Activity: cmo-jobs writes the usage log into the same local database as the app.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Local Activity stayed empty: tool calls never showed on the page during pnpm dev.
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
- 2026-12-04T00:40:23.8200899+05:00 — Task claimed.
- 2026-12-04T00:47:17.3483251+05:00 — Root cause: apps/jobs dev had no --persist-to, so the usage queue consumer wrote to an unmigrated local D1 (no such table: call_record) and messages went to the dead letter queue.
- 2026-12-04T00:47:33.5466886+05:00 — Fix (D928): apps/jobs dev uses --persist-to ../../.wrangler/state like app and public; commit on fix/jobs-dev-persist, not pushed.
- 2026-12-04T00:47:45.4317583+05:00 — Checks: ran app (8807) and jobs (8809) via their dev scripts; one usage.summary call landed in call_record, queue 1/1, no usage_write_failed, /api/activity listed it; biome clean.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`apps/jobs` now runs `wrangler dev --persist-to ../../.wrangler/state`, the same as `apps/app` and `apps/public` (D928).

Before this, local Activity stayed empty during `pnpm dev`:

- cmo-jobs consumes the usage queue and writes each call to the usage database.
- With no `--persist-to`, it used its own local folder (`apps/jobs/.wrangler/state`).
- `pnpm db:migrate:local` never migrates that folder, so every write failed with `no such table: call_record`.
- After 6 tries the message went to `cmo-usage-dlq-dev`, so the call never reached Activity.

D928 also replaces the last sentence of the Card 13 note: separate `pnpm dev` processes now share one local D1.

## How to test

1. Run `pnpm db:migrate:local`, then `pnpm dev`.
2. Make any tool call (for example `usage_summary`) from a connected AI or through `/v1/call/usage.summary`.
3. Open Activity. The call shows there, and the cmo-jobs log has no `usage_write_failed`.

Checked locally: app and jobs started through their own `dev` scripts. One `usage.summary` call was taken from the queue (1 of 1), landed in the shared `call_record` table, and `/api/activity` listed it. Biome is clean.

## Follow-ups

- The comment in `skills/build/publish.ts` still says local files land in `apps/app/.wrangler/state`. They land in the repo's `.wrangler/state`.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798919400&installation_model_id=444514&pr_number=602&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F602&variant=start_proof&signature=e334e11a43a3b666bd5fbcdd585831a534b5cbace3161407fc7f48b05de77353"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/602?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
