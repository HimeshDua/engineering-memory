<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-ROUND-2",
  "title": "Site audit round 2 staging fixes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-round-2",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "5d7abb46-76ef-468e-afb0-6529ed995588",
  "startedAt": "2026-12-14T20:36:34.8380703+05:00",
  "updatedAt": "2026-12-14T16:03:48Z",
  "completedAt": "2026-12-14T16:03:48Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Overlapping PRs touch no site-audit code (735 changes only the site-audit skill text); this changes packages/core/src/site-audit",
  "changeRequest": {
    "provider": "github",
    "id": "743",
    "url": "https://github.com/marzigo/marzigo/pull/743",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-audit-round-2",
    "title": "Site audit: fix round 2 staging results (D1161)",
    "updatedAt": "2026-12-14T16:03:53Z",
    "mergedAt": "2026-12-14T16:03:48Z",
    "closedAt": "2026-12-14T16:03:48Z"
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-ROUND-2: Site audit round 2 staging fixes

## Summary
<!-- engineering-memory:summary:start -->
Site audit change reports stop calling links fixed that the audit never checked again, stop listing could-not-check rows as changes, and noindex pages no longer get description or H1 warnings.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Round 2 of the 21-site staging loop: all round 1 fixes held; zingermansdeli and amazon listed links as fixed that the link check budget skipped; noindex cart pages got medium warnings; could-not-check rows showed as new and fixed.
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
1. 1. diffAudits: link issues fixed only when in the checked set (pages by url plus link checks),2. 100-address fallback only when every listed address was looked at again,3. link_refused and sitemap_url_refused left out of new and fixed issues,4. search result checks (title length, description, H1) only on indexable pages; noindex is no fix,5. canonical targets first in the internal link check budget
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 6 new tests fail on the code before each fix and pass after,core site-audit + changes 101/101, visibility-site 22/22; app seo-audit, watch, ai-visibility, first-report 98/98; jobs site-audit 10/10; core tsc clean; Biome clean,Reviewer found 3 P2 and 2 P3; all fixed with tests in c25a9c3d9
- CI check job passed on c25a9c3d9; merged PR 743 with a merge commit
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T20:36:34.8380703+05:00 — Task claimed.
- 2026-12-14T20:36:35.3281231+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T20:36:47.3414011+05:00 — Task rebound: Session works in the site-audit-access worktree; the planned path was never created
- 2026-12-14T16:03:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Round 2 of the staging audit loop. 21 real sites plus `www.bbc.com` were audited on staging, and every finding was checked with curl as the crawler and as Chrome. All 9 round 1 fixes (D1159) held. This PR fixes what round 2 found (D1161).

- **No "fixed" for a link the audit did not check again.** The link check has a budget (50 internal, 100 external, 10 a host). A link it skipped was listed as fixed. zingermansdeli.com listed a link that still answers 429, and amazon.com one that still redirects. The crawl now passes the addresses it read to the comparison, and a link issue is fixed only when its address was checked.
- **No false fixed count.** The earlier list stops at 100 addresses. The full count is called fixed only when every listed address was looked at again and is fixed.
- **Could-not-check rows are no change.** `link_refused` and `sitemap_url_refused` stay out of new and fixed issues. They stay in the issue list.
- **Noindex pages get no search result checks.** Title length, a missing or long meta description, and a missing or extra H1 are checked only on pages search engines may show. Thin and duplicate pages already worked this way. A noindex `/cart` (joespizzanyc.com, franklinbbq.com) no longer gets medium warnings, and a page that becomes noindex has not "fixed" them. Every page still needs a title.
- **Canonical targets are checked first.** They go to the front of the internal link check budget, so a page with many links keeps its canonical check.

## How to test

- `pnpm test --filter @cmo/core` (`site-audit`, `site-audit-changes`).
- 6 new tests, each failing on the code before its fix.
- Checks run:
  - core `site-audit` and `site-audit-changes` 101/101, `visibility-site` 22/22
  - app `seo-audit`, `watch`, `ai-visibility`, `first-report` 98/98
  - jobs `site-audit` 10/10
  - core typecheck (source and tests) and Biome on the changed files

No release note: no screen changes. Audit reports lose false results.

## Not changed

- A link to another site that times out twice from Cloudflare is still a medium "may be dead" (leerob.com's archive.org link). It may work elsewhere, but the audit cannot tell from one place.
- "Fixed" entries that came only from a rule change (D1159) show once per site, then stop.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/743?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
