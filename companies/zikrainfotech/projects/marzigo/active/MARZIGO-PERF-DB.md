<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-DB",
  "title": "Speed: Activity query and measured indexes",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/db",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-db",
  "claimId": "0ce2b03f-dc4f-4f06-af00-79b19a058ddc",
  "startedAt": "2026-12-03T14:32:42.9684796+05:00",
  "updatedAt": "2026-12-04T00:48:59.1192215+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": {
    "provider": "github",
    "id": "578",
    "url": "https://github.com/marzigo/marzigo/pull/578",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/db",
    "title": "[2/8] THECMO-190: Database: indexes for Activity, Approvals, Contacts and Billing; Files runs one query",
    "updatedAt": "2026-12-03T19:41:19Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-DB: Speed: Activity query and measured indexes

## Summary
<!-- engineering-memory:summary:start -->
Activity, files and usage queries use new indexes and lighter reads, so those screens stop waiting on slow database scans.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS6-db.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Merged origin/main f6029a6a (dbaddcea); perf index migration regenerated as core 0086 after main's 0085_github_install_request (4440844d). Final decision numbers D879 to D883 pending shift.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One file at a time: core answered-index 3, list-plan 2, page-plan 1, projection-lag 1, library-page 1, library 46, library-folders 24; db perf-indexes 3, schema 58, journal 4, expand-only 4; app files-uploads 12/12. db, core, app typecheck 0; Biome clean. DB-01 plan-phase figure 19,960 ms to 22 ms.
- High-risk Astra review (213 s): no real issues. Probes: all 3 migration chains apply, drizzle-kit generates no further diff, both approval lookups and wallet spend use the new indexes, contacts paging correct with ties, nulls, deleted and merged rows, PRAGMA optimize supported by D1. Gap: projection-lag test does not overlap writes with the job.
- Cascade: db package tests 137 pass, migrations:check pass, drizzle-kit check pass, rename SQL tested twice on SQLite; CI skills build test timed out (flake, passes locally), failed jobs re-run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:32:42.9684796+05:00 — Task claimed.
- 2026-12-03T14:41:48.0020651+05:00 — Plan WS6-db.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:31.2007095+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:24:40.1067985+05:00 — Implementation done: 9 commits on perf/db incl. a merge of origin/main 8c5776f3; migrations usage 0003, contacts 0007, core 0085 (PRAGMA optimize core only); Files list uses searchItemPage (API-08). drizzle-kit SQL for the 2 expression indexes fixed by hand. High-risk Astra review started.
- 2026-12-03T19:18:36.7098699+05:00 — PR #578 Astra xhigh review: round 1 one low test gap (overlap test did not race), fixed 57b1301e; round 2 merge-ready, no real issues.
- 2026-12-03T20:44:06.9053339+05:00 — Astra xhigh review, 2 rounds: one low fixed, round 2 clean. Decisions now D881-D885. Pushed, ready.
- 2026-12-04T00:42:54.8039337+05:00 — Task resumed.
- 2026-12-04T00:48:52.9799245+05:00 — Stack cascade: merged part 1 with main; core index migration renumbered 0086 to 0087 since main took 0086; shared Preview tracker rename added to reconcile-preview-core-renames.sql; pushed 66f7dbc1.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 2 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8. This branch includes part 1, so until it merges, its diff shows it too.

## What changed
- **Activity answered approvals.** Usage migration 0003 adds a partial expression index on `call_record` (org, approval token) for rows whose `approval_json` is valid JSON. The old lookup walked the business's whole call log once per waiting row. A malformed value stays out of the index; it never refuses the row.
- **Approvals list.** It joins the asker by primary keys.
- **Contacts list.** Contacts migration 0007 indexes the default list order (last activity) for live contacts.
- **Billing and ledger.** Core migration 0087 adds `ledger_entry (org_id, op, created_at)`, `credit_block (payment_id)` and a partial index for pending `business_usage_event` rows.
- **Migration number.** Main took core 0086 for video elements, so this migration is 0087. `scripts/reconcile-preview-core-renames.sql` renames the shared Preview's tracker entry, so 0087 does not create the indexes twice there.
- **Planner statistics.** Each index migration ends with `PRAGMA optimize`, as D1 advises after a new index.
- **Usage off the read path.** Wallet and Activity reads no longer copy business usage (emails, leads, storage) before they answer. Money totals read the ledger and are right at once. Activity's counts can trail by about a minute.
- **Files page.** One Library query per load (`searchItemPage`), with no matching count, since the page shows no total. `library_search` keeps its total.
- Migrations are expand only. Every index has an EXPLAIN QUERY PLAN test on a freshly migrated database.

## How to test
- `pnpm --filter @cmo/db exec vitest run test/perf-indexes.test.ts test/preview-business-usage.test.ts test/schema.test.ts`
- `pnpm --filter @cmo/core exec vitest run test/usage/answered-index.test.ts test/usage/projection-lag.test.ts test/approvals/list-plan.test.ts test/contacts/page-plan.test.ts test/library-page.test.ts`
- `pnpm --filter @cmo/app exec vitest run test/library/files-uploads.test.ts test/admin/console-money.test.ts`

## Follow-ups
- After the deploy, check the plans on staging with EXPLAIN QUERY PLAN. The tests run without table statistics.

Decisions D881 to D885 in `docs/decisions.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897217&installation_model_id=444514&pr_number=578&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F578&variant=start_proof&signature=fa3e2e947b40754098dd2e13312989ef0b492174909aff36bb5f403454c57f9d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/578?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
