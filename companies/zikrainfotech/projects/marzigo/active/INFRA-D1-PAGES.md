<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-D1-PAGES",
  "title": "Bounded D1 page queries for Activity, search and invites",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/d1-page-queries",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-d1-pages",
  "claimId": "4f0b4204-d5bc-4eb8-b6bb-c4a1044682a4",
  "startedAt": "2026-12-14T16:59:30.6834042+05:00",
  "updatedAt": "2026-12-14T12:52:12Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "730",
    "url": "https://github.com/marzigo/marzigo/pull/730",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/d1-page-queries",
    "title": "Infra savings: Activity, search edits and invite lookup read only their rows (D1124, D1125)",
    "updatedAt": "2026-12-14T12:52:12Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-D1-PAGES: Bounded D1 page queries for Activity, search and invites

## Summary
<!-- engineering-memory:summary:start -->
The Activity waiting count, Library and lead search edits and the sign-in invite lookup now read only the rows they need instead of scanning every business's rows.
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
- D1124: waiting count reads the last 24 h of calls; partial expression index on lower(email) for pending invites.
- D1125: search rows share the rowid of their item or lead; core 0097 rekeys existing rows; the move script inserts search rows on the moved item's rowid; a standalone rekey file runs once after the 0097 release for rows old code wrote during the deploy.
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
- Waiting count 493 to 13 rows; rename 50 to 1; invite lookup SCAN to SEARCH; Opus high review P1 (move script rowids) fixed, move test fails on the old insert; db 23 and core 3 tests rerun by lead.
- Rebased on 78c489afe; own diff identical.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:59:30.6834042+05:00 — Task claimed.
- 2026-12-14T16:59:31.3046139+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:44:14.6370281+05:00 — Local branch infra/d1-page-queries ready for a draft PR; merge after d1-sweeps (core 0097 last), then regenerate; run scripts/search-rows-rekey.sql once per environment after the 0097 release.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Merge order
Last of the three D1 branches (core 0097). Rebase and regenerate its journal entry and snapshot first (hard rule 11).

## Why
The Activity waiting count, Library and lead search edits, and the sign-in invite lookup scanned rows of every business (infra audit D1-02, D1-03, D1-05).

## What changed
- The Activity waiting count reads the last 24 hours of calls. The longest approval window is 60 minutes.
- Library and lead search rows now share the rowid of their item or lead, so a rename or delete changes one row. Core 0097 rekeys existing rows in place.
- The move script inserts search rows on the moved item's rowid, so a later move keeps the rule.
- Pending invites are found through a `lower(email)` partial index.
- D1124, D1125.

## How to test
- Rows read: waiting count 493 to 13, Library rename 50 to 1; invite lookup moves from a scan to an index search.
- `packages/db` move test checks every search row sits on its item's rowid (it fails on the old insert).

## After release
Run `scripts/search-rows-rekey.sql` once per environment after the release that carries 0097 (Releases in `docs/runbooks/production.md`). It fixes rows the old code wrote during the deploy.

## Follow-ups
- D1-09: a per-business stored byte counter, so saves stop summing every version (next to the storage charge, so a separate change).
- The rekey keeps the highest rowid when one item has two rows, which can keep a stale name for that business's own item until its next save.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844732&installation_model_id=444514&pr_number=730&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F730&variant=prove_it_works&signature=128e2b323b65f85c1bdf2a47d6e0adeb6afedb0c452eadb13e84e28846ebf54d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/730?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
