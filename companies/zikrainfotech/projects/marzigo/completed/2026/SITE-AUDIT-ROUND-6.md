<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-ROUND-6",
  "title": "Site audit: fix round 6 staging result",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-round-6",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "eca166b4-5cca-4cf8-b0ab-8b1bdc8e9b32",
  "startedAt": "2026-12-15T01:27:42.4767042+05:00",
  "updatedAt": "2026-12-14T21:05:01Z",
  "completedAt": "2026-12-14T21:05:01Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Round 6 of the staging audit loop; rounds 1 to 5 (741, 743, 745, 747, 749) are merged; other overlaps are other areas",
  "changeRequest": {
    "provider": "github",
    "id": "752",
    "url": "https://github.com/marzigo/marzigo/pull/752",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-audit-round-6",
    "title": "Site audit: ask a start page that gave no answer once more (D1169)",
    "updatedAt": "2026-12-14T21:05:04Z",
    "mergedAt": "2026-12-14T21:05:01Z",
    "closedAt": "2026-12-14T21:05:01Z"
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-ROUND-6: Site audit: fix round 6 staging result

## Summary
<!-- engineering-memory:summary:start -->
A site audit whose start page timed out once now asks again, and if the site still gives no answer it says Marzigo could not reach the site instead of telling the owner to check a link that works.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Round 6 of the 21-site staging loop (25 audits at fa6de37ce) found 1 false result: kababjees.com failed with 'The start page did not answer. Check the link and try again.' and whose_error customer; the page answered 200 from Pakistan and a staging rerun 5 minutes later read it. All D1166 checks held.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
crawl.ts startCrawl threw a customer AuditStop on a start-page timeout or network error whenever robots.txt had answered, with no retry; the couldNotReachReason cmo path ran only when robots.txt was unread too (card 25 code, never reached in rounds 1 to 5).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1169: a start page that gives no answer is asked once more after LINK_RETRY_MS; if still none, couldNotReachReason with cmo,Kept: link_unreachable stays medium (a gone host also gives no answer); craigslist geo note and nested-index sitemap summary left as wording items
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. startCrawl asks the start page twice when the first answer looksLikeOurs, and stops with couldNotReachReason(probeAnswer) and cmo (crawl.ts)
2. 2. Review: no extra start page try when robots.txt gave no answer too (keeps D276's path fast; a jobs test caught it),3. Review P3: both tries go to couldNotReachReason, so a first-try 52x keeps its status and time (D1072)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core site-audit plus site-audit-changes 120/120; core tsc src and test clean; Biome clean; 2 new tests fail on origin/main source and pass on the branch
- After review fixes: core site-audit plus changes 121/121, visibility-site 22/22, app 119/119, jobs site-audit 10/10; new 52x test fails on 47867856b and passes after
- CI check job passed on c7b3c5c4d (18m, after merging main: append-only docs conflict only); merged with a merge commit
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T01:27:42.4767042+05:00 — Task claimed.
- 2026-12-15T01:27:43.4516075+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T01:27:51.2678488+05:00 — Task rebound: Session worktree is the working tree; planned path was never created
- 2026-12-14T21:05:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Round 6, the last round of the staging audit loop. 21 real sites were audited on staging at fa6de37ce, plus second passes on cloudflare.com, amazon.com and github.com, and one rerun. Every finding was checked with curl as the crawler and as Chrome. All round 5 checks (D1166) held, and the three second passes showed no change at all. This PR fixes the one false result round 6 found (D1169).

- **A start page that gives no answer is asked once more.** kababjees.com's start page gave no answer once to staging. The audit failed with "The start page did not answer. Check the link and try again." and blamed the owner. The page answered 200 from Pakistan, and a staging rerun 5 minutes later read it. A start page that times out, gives no connection or answers a 52x is now asked again after a short wait.
- **Still no answer: Marzigo could not reach the site.** If the second try also gets nothing, the audit stops with the words a site that gave no answer at all gets: "Marzigo's audit could not reach this site (no answer in time). The site may be down for visitors too ...", as Marzigo's error. robots.txt had answered, so the host exists and the link is fine.

## Review fixes

- No extra try when robots.txt gave no answer too. That path (D276) stays as fast as before, and a jobs test caught the slower run.
- A 52x on the first try is kept in the reason ("HTTP 522 at 14:25 UTC"), even when the second try gives no answer (D1072).

## Left as is

- `link_unreachable` stays medium: a link whose host is gone also gives no answer.
- Wording items from the loop: the craigslist.org geo note, and an empty sitemap summary when the 5-file limit is spent on nested indexes.

## How to test

- `pnpm test --filter @cmo/core` (`site-audit`).
- 3 new tests, each failing on the code before its fix.
- Checks run:
  - core `site-audit` and `site-audit-changes` 121/121, core `visibility-site` 22/22
  - app `seo-audit`, `watch`, `ai-visibility`, `first-report` 119/119, jobs `site-audit` 10/10
  - core typecheck (source and tests) and Biome on the changed files

Release note: extends the unreleased `changes/site-audit-reads-more-sites.md`.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/752?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
