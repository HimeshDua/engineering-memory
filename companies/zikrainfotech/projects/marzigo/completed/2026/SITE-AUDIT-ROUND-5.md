<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-ROUND-5",
  "title": "Site audit: fix round 5 staging results",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-round-5",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "186e82c7-3eb3-40e0-9a26-869803875bf8",
  "startedAt": "2026-12-15T00:22:59.4209796+05:00",
  "updatedAt": "2026-12-14T20:04:41Z",
  "completedAt": "2026-12-14T20:04:41Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Round 5 of the staging audit loop; rounds 1 to 4 (741, 743, 745, 747) are merged, and 537 and 739 are other areas",
  "changeRequest": {
    "provider": "github",
    "id": "749",
    "url": "https://github.com/marzigo/marzigo/pull/749",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-audit-round-5",
    "title": "Site audit: fix round 5 staging results (D1166)",
    "updatedAt": "2026-12-14T20:04:45Z",
    "mergedAt": "2026-12-14T20:04:41Z",
    "closedAt": "2026-12-14T20:04:41Z"
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-ROUND-5: Site audit: fix round 5 staging results

## Summary
<!-- engineering-memory:summary:start -->
Site audit reports stop calling a link broken when a slow server's gateway gave no answer (504), and stop flipping such links between new and fixed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Round 5 of the 21-site staging loop (24 audits at 01a1cde8a) found 1 false result: github.com /solutions/industry/government answered 504 on both tries to staging and 200 to a browser, and was a new high broken_link plus a new sitemap_broken_url. Carried noise: a slow archive.org link and katz /faq-s flip between new and fixed; refused rows say 'The other site'; noindex cart pages get missing_canonical.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
checks.ts gaveNoAnswer counted only timeouts, network errors and 52x, so a 502 or 504 that stayed after the retry was isBroken; NOT_CHECKED_ISSUES held only refused rows, so no-answer rows entered the new and fixed lists.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1166: 502 and 504 count as no answer; links report link_unreachable and sitemap pages the new sitemap_url_unreachable (medium); no-answer canonical targets are not bad_canonical,D1166: no-answer rows join NOT_CHECKED_ISSUES; refused rows name the site; noindex pages get no missing_canonical,Kept D276 wording 'Nothing was found wrong with the site' and robots.txt 5xx rule; kept may_need_javascript on noindex pages
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. gaveNoAnswer counts 502 and 504; link branch reports link_unreachable, sitemap branch the new sitemap_url_unreachable; checkCanonical skips no-answer targets (checks.ts),2. NOT_CHECKED_ISSUES adds link_unreachable and sitemap_url_unreachable; SEARCH_RESULT_ISSUES adds missing_canonical (changes.ts),3. refuser() names the refusing site in link_refused rows; missing_canonical skipped on noindex pages (checks.ts)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core site-audit.test.ts plus site-audit-changes.test.ts 117/117; visibility-site 22/22; app seo-audit, watch, ai-visibility, first-report 119/119; jobs site-audit 10/10; core tsc src and test clean; Biome clean,6 new or changed tests fail on origin/main site-audit source and pass on the branch
- Review (Opus reviewer): P2 bad_canonical flip and P3 short-link naming fixed in 16676f162; 3 tests fail on 9d86253ab and pass after; core 118/118, app 119/119, jobs 10/10, visibility 22/22
- CI check job passed on 916101180 (19m); merged with a merge commit
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T00:22:59.4209796+05:00 — Task claimed.
- 2026-12-15T00:23:00.0052020+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T00:23:05.6322698+05:00 — Task rebound: Session worktree is the working tree; planned path was never created
- 2026-12-14T20:04:41Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Round 5 of the staging audit loop. 21 real sites were audited on staging at 01a1cde8a, plus a second pass on cloudflare.com, amazon.com and craigslist.org. Every finding was checked with curl as the crawler and as Chrome. All round 4 fixes held, and the three second passes showed no change at all. This PR fixes the one false result round 5 found, and three noisy rows carried since round 2 (D1166).

- **A 504 that stays after the retry counts as no answer.** github.com `/solutions/industry/government` answered 504 on both tries to staging and 200 to a browser. It was a new high broken link and a new broken sitemap page. A 502 or 504 is a gateway saying the server behind it did not answer, like a 52x. Such a link is now `link_unreachable` (medium), a sitemap page is the new `sitemap_url_unreachable` (medium), and a canonical page that gave no answer is not called bad. A 503 that stays is the server's own answer and is still broken. robots.txt keeps D276's rule.
- **No-answer rows are never new or fixed.** Like "could not check" rows (D1161), a link or sitemap page that gave no answer says nothing about the address. This ends the slow archive.org link (leerob.com) and katzsdelicatessen.com `/faq-s` flipping between new and fixed every audit. An address that gave no answer last time and fails now is not new. It stays in the issue list.
- **A refused link names the site.** franklinbbq.com `/ship` redirects to goldbelly.com, and the row said only "The other site turned the audit away". It now says "The link redirects to goldbelly.com, and that site turned the audit away (HTTP 403)".
- **No missing canonical on a noindex page.** A canonical tells search engines which copy to show, so a page kept out of search needs none (joespizzanyc.com and franklinbbq.com `/cart`). A page that now says noindex has not fixed one.

## Review fixes

- **No flip for a bad canonical.** A canonical page that answers 404, then 504, then 404 was "fixed", then "new". A bad canonical is now fixed only when this audit got an answer from the canonical page, and new only when the last audit got one from the same page. The print keeps links that gave no answer or turned the audit away with the skipped ones, so the next audit can tell.
- **A short link on another site names where it went.** "The link redirects to partsdepot.example, and that site turned the audit away".

## Rule change

A D1099 test expected a 502, 504 or 522 that stays after the retry to be a broken link. It now expects `link_unreachable`, and a 503 that stays is still broken.

## Kept as is

- "Nothing was found wrong with the site" in a refused audit's reason, which D276 chose.
- `may_need_javascript` on noindex pages, since it is about AI crawlers.

## How to test

- `pnpm test --filter @cmo/core` (`site-audit`, `site-audit-changes`).
- 5 new tests and 2 updated tests, each failing on the code before this PR.
- Checks run:
  - core `site-audit` and `site-audit-changes` 118/118
  - core `visibility-site` 22/22
  - app `seo-audit`, `watch`, `ai-visibility`, `first-report` 119/119
  - jobs `site-audit` 10/10
  - core typecheck (source and tests) and Biome on the changed files

Release note: extends the unreleased `changes/site-audit-fewer-false-alarms.md` and `changes/site-audit-compare-accurate.md`, so the release post does not repeat itself.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/749?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
