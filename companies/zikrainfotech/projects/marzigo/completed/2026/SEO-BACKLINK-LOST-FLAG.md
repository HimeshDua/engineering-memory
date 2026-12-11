<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SEO-BACKLINK-LOST-FLAG",
  "title": "Show whether each backlink is lost",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "seo/backlink-lost-flag",
  "worktree": "/home/hems/projects/marzigo/.worktrees/seo-backlink-lost-flag",
  "claimId": "2b23f754-2ca7-47ea-83d8-6260f6ad626b",
  "startedAt": "2026-12-11T22:48:52.7166226+05:00",
  "updatedAt": "2026-12-11T18:34:25Z",
  "completedAt": "2026-12-11T18:34:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "710",
    "url": "https://github.com/marzigo/marzigo/pull/710",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "seo/backlink-lost-flag",
    "title": "Show whether each backlink is lost",
    "updatedAt": "2026-12-11T18:34:25Z",
    "mergedAt": "2026-12-11T18:34:25Z",
    "closedAt": "2026-12-11T18:34:25Z"
  }
}
engineering-memory:metadata:end -->

# SEO-BACKLINK-LOST-FLAG: Show whether each backlink is lost

## Summary
<!-- engineering-memory:summary:start -->
Each backlink row now says whether the link is lost and when it was last checked, so lost and live links can be told apart.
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
- app dataforseo 115/115, adapters 207/207, catalog 1904/1904, tsc app and adapters, biome on touched files, pnpm contracts no drift,Codex gpt-6.2-sol medium review: 1 real finding (date_lost undocumented), fixed with last_seen after checking the docs,Staging live checks: feelgoodtx.com and mailchimp.com passed before this change
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T22:48:52.7166226+05:00 — Task claimed.
- 2026-12-11T22:48:53.3407353+05:00 — Serves goal G2: Make SEO results accurate
- 2026-12-11T23:18:19.8971496+05:00 — Renumbered the duplicate THECMO-242 decision from D1071 to D1075 in the same PR, at the owner request,Owner asked to mark ready and merge once the check job is green
- 2026-12-11T18:34:25Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Each link from `seo.backlinks` (mode backlinks) now carries two fields:

- `lost`: true when the link is gone, false while it is live.
- `last_seen`: the day the link was last checked.

Before, a lost filter worked, but a list could not show which links were lost. DataForSEO's docs give no day a link was lost, so the tool says that plainly. A follow-up to PR 706, found while checking feelgoodtx.com on staging.

Also renumbers a duplicate decision ID: SEO ticket 1 and THECMO-242 both logged D1071. The posting limits entry is now D1075, because the SEO entry came first and code cites it.

## How to test

On staging, ask: "show all links to feelgoodtx.com, including lost ones". Each row should show `lost` and `last_seen`.

## Checks run

- App DataForSEO tests 115/115, adapter tests 207/207, catalog tests 1904/1904
- tsc for app and adapters, Biome on the touched files, `pnpm contracts` with no drift
- Codex review (gpt-6.2-sol medium): one finding, an undocumented `date_lost` field. Checked against the DataForSEO docs and fixed with `last_seen`.
- Full `pnpm check` not run locally

## Follow-ups

- A lost-date filter is not possible: DataForSEO gives no lost date.

No release note: no screen changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- engineering-memory:change-description:end -->
