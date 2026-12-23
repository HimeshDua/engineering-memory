<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-336-CATALOG",
  "title": "Fix the wrong Google card and the bare audit card on the Catalog",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-336-catalog-logos",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-336",
  "claimId": "e67cd3a6-084f-4665-8482-551a0f6ffa90",
  "startedAt": "2026-12-23T21:01:03.1243695+05:00",
  "updatedAt": "2026-12-23T21:08:02.9556032+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 851. It changes only how the Catalog page groups, names and draws two cards. No open PR touches catalog-view.ts or catalog.tsx; PR 850 and THECMO-299 change ads and blog tools.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-336-CATALOG: Fix the wrong Google card and the bare audit card on the Catalog

## Summary
<!-- engineering-memory:summary:start -->
On the Catalog, Google Merchant Center and Tag Manager tools sit on their own cards with their own logos, the marketing audit card has a real name and icon, and cards with nothing released say Coming soon.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Himesh found on staging that the Catalog card Google Analytics and Search Console has no logo. The same section showed a card named audit.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Two unreleased Google tools have no platform, so they fell into a family card named Google Analytics and Search Console with a plain icon. PR 851 audited the Connections directory and missed the family cards. The audit family had no name and no icon.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1389 moves a tool that nothing connects yet to the card of its own product. A card with no released tool says Coming soon.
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
- Typecheck of apps/web and tests, Biome and docs check pass. One independent review found four points and all are fixed. No unit or e2e test was run locally.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T21:01:03.1243695+05:00 — Task claimed.
- 2026-12-23T21:01:04.6945791+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T21:05:55.5840006+05:00 — Task rebound: The work runs in the existing thecmo-336 session worktree
- 2026-12-23T21:06:51.1162310+05:00 — Committed 59d644f41 locally. Waiting for the independent review, then for Himesh's yes to push and open a draft PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
