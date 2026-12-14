<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-ROUND-4",
  "title": "Site audit round 4 staging fixes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-round-4",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "9beaf2fa-ceeb-421e-b81f-bc3dcad11760",
  "startedAt": "2026-12-14T22:20:55.8731950+05:00",
  "updatedAt": "2026-12-14T18:57:50Z",
  "completedAt": "2026-12-14T18:57:50Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs touch no site-audit code; this changes packages/core/src/site-audit only",
  "changeRequest": {
    "provider": "github",
    "id": "747",
    "url": "https://github.com/marzigo/marzigo/pull/747",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-audit-round-4",
    "title": "Site audit: fix round 4 staging results (D1164)",
    "updatedAt": "2026-12-14T18:57:53Z",
    "mergedAt": "2026-12-14T18:57:50Z",
    "closedAt": "2026-12-14T18:57:50Z"
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-ROUND-4: Site audit round 4 staging fixes

## Summary
<!-- engineering-memory:summary:start -->
Site audit change reports stop calling a link newly broken when the last audit could not check it, stop listing pages read through a redirect as new or gone, and stop calling sitemap or redirect issues fixed when the audit could not tell.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Round 4 of the 21-site staging loop: all round 3 fixes held; brittanychiang's refused-then-404 link showed as new; craigslist /about/sites showed gone then new though read both times; two code gaps found by reading (sitemap past the kept list, redirect link with no answer).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Refused before then failing is not new (symmetry with D279 and D1162); replaces an issue 712 test that called it new
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. refused pair addresses are not new broken issues; a cut refused list suppresses new for that type,2. new and gone pages use the read sets (u and f),3. sitemap fixes need the address still listed or a complete sitemap,4. checked set keeps only answered outcomes
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 3 new tests and 1 updated test fail on origin/main code and pass after,core site-audit + changes 110/110, visibility-site 22/22; app 98/98; jobs 10/10; core tsc clean; Biome clean
- Reviewer found 1 P2 and 2 P3; all fixed with tests in 29f59120f (sitemap complete only when every file read and none left; refused set across pairs; loop or blocked hop is no landing),After review: core site-audit + changes 113/113, visibility-site 22/22; app 98/98; jobs 10/10; core tsc clean
- CI check job passed on a5c30953a after merging main three times (append-only conflicts in decisions.md and progress.md); release note extended in changes/site-audit-compare-accurate.md
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T22:20:55.8731950+05:00 — Task claimed.
- 2026-12-14T22:20:56.4113585+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T22:21:12.4205785+05:00 — Task rebound: Session works in the site-audit-access worktree; the planned path was never created
- 2026-12-14T18:57:50Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Round 4 of the staging audit loop. 21 real sites were audited on staging, plus a second pass on cloudflare.com, amazon.com and craigslist.org to test the D1162 link record. Every finding was checked with curl as the crawler and as Chrome. All round 3 fixes held. This PR fixes what round 4 found (D1164).

- **No "new" for a link the last audit could not check.** brittanychiang.com's app store link answered 429 one audit and 404 the next, and was listed as a new broken link. The earlier audit never saw it work. A refused link that answers now is not fixed (D279), and a skipped link tells nothing (D1162). By the same rule, a refused link that fails now is not new. It stays in the issue list as broken.
- **No "gone" then "new" for a page read through a redirect.** craigslist.org's `/about/sites` was where the start link landed in one audit, and was read as its own page in the next. It was listed as gone, then new. New and gone pages now use what each audit read, by the address asked and where it landed.
- **No "fixed" for a sitemap address that may only have moved.** The audit keeps the first 1,000 sitemap addresses. A sitemap issue is fixed only when the address is still in that list, or the whole sitemap was read (cloudflare.com `/plans`).
- **"Sitemap read in full" means every file.** The print called the sitemap complete when any one file was read. Now every file must answer a whole sitemap (not cut, not refused) and no index child may be left at the 5-file limit. `left_sitemap` and sitemap fixes rely on it.
- **A redirect loop's next hop is not a landing.** The audit never fetched it, so it does not count as read or as where the page landed.
- **No "fixed" for a link that gave no answer.** Only links and pages that answered count as checked. A redirecting link that times out this time has not fixed its redirect.

## Rule change

An issue 712 test called a refused sitemap page that now fails "new". It now expects neither new nor fixed, to match D279 and D1162. The page still shows in the issue list.

## How to test

- `pnpm test --filter @cmo/core` (`site-audit`, `site-audit-changes`).
- 6 new tests and 1 updated test, each failing on the code before its fix.
- Checks run:
  - core `site-audit` and `site-audit-changes` 113/113
  - core `visibility-site` 22/22
  - app `seo-audit`, `watch`, `ai-visibility`, `first-report` 98/98
  - jobs `site-audit` 10/10
  - core typecheck (source and tests) and Biome on the changed files

Release note: extends the unreleased `changes/site-audit-compare-accurate.md` to cover links the last audit could not check, so the release post does not repeat itself.

<!-- engineering-memory:change-description:end -->
