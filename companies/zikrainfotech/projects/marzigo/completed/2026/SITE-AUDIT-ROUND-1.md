<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-ROUND-1",
  "title": "Site audit: fix false findings from 21-site staging round 1",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-round-1",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "cbb3d7c6-cf4e-4281-b823-06eafd1b20d0",
  "startedAt": "2026-12-14T19:35:47.2127040+05:00",
  "updatedAt": "2026-12-14T15:11:19Z",
  "completedAt": "2026-12-14T15:11:19Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up round to merged audit PRs 714, 732, 740; open PRs 738 and 739 touch no site-audit files",
  "changeRequest": {
    "provider": "github",
    "id": "741",
    "url": "https://github.com/marzigo/marzigo/pull/741",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-audit-round-1",
    "title": "Site audit: fix seven false results from staging round 1 (D1159)",
    "updatedAt": "2026-12-14T15:11:23Z",
    "mergedAt": "2026-12-14T15:11:19Z",
    "closedAt": "2026-12-14T15:11:19Z"
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-ROUND-1: Site audit: fix false findings from 21-site staging round 1

## Summary
<!-- engineering-memory:summary:start -->
Site audit reports drop seven kinds of false results seen on real sites: copies judged as duplicates, menu PDFs using the page budget, pages shown as new and gone when only www changed, a web page called an invalid sitemap, down sites called fine, inflated page counts, and AWS bot checks called broken pages.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Round 1 of the 21-site staging loop (owner asked to fix and rerun until clean) found seven groups of false results, each checked with curl for the crawler name and Chrome.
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
1. 1. originalsOf filter for duplicate title/description/H1 and hreflang return checks,2. isFileUrl keeps file links out of the page queue; link check covers them,3. diffAudits matches by landing address, counts requested pages, skips start_redirect churn,4. sitemapFileRead: guessed sitemap answering a page is no sitemap,5. no-answer wording in couldNotReachReason and site-check unreadReason,6. AWS WAF x-amzn-waf-action counts as a bot check
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 7 new tests fail on origin/main source and pass on the fix,core site-audit + changes + visibility-site 115/115; adapters crawl 16/16; app seo-audit, watch, ai-visibility, first-report 98/98; jobs site-audit 10/10,tsc clean for core and adapters (src and test); Biome clean on changed files
- Reviewer (repo reviewer agent) found 1 P2 and 5 P3; all fixed in ce7a76c45 with tests except the file-extension limit, recorded in D1159,After review: core 117/117, adapters 16/16, app seo-audit + watch + ai-visibility 80/80, core tsc clean
- CI check job passed on ce7a76c45; merged PR 741 with a merge commit
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T19:35:47.2127040+05:00 — Task claimed.
- 2026-12-14T19:35:48.0166294+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T19:36:04.6965573+05:00 — Task rebound: Session worktree site-audit-access is the working worktree; the planned path was never created
- 2026-12-14T15:11:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Round 1 of the staging audit loop: 21 real sites audited on staging, every high or medium finding checked with curl for the crawler's name and Chrome. Seven kinds of false result are fixed (D1159).

- **Copies are not judged as pages.** A page whose canonical names another page (a `?sort=` or `ref=` address) is left out of the duplicate title, description and H1 checks and the hreflang return checks, as duplicate content already did. amazon.com, craigslist.org and github.com showed duplicates and hreflang errors that were only tracking or filter copies.
- **File links use no page.** Links to PDFs, images, documents, audio, video and archives (by extension) go to the link check, not the page queue. kababjees.com spent 4 of 5 pages on menu PDFs. A broken file is still reported as a broken link.
- **The comparison matches a page by where it lands.** An audit started at `bbc.com` after one at `www.bbc.com` showed one new and one gone page. A page asked for under a new address is matched to the earlier page it lands on. Whether the start link redirects is left out of new and fixed issues, since it depends on what the person typed.
- **A guessed sitemap that answers a page is "no sitemap".** robots.txt named no sitemap, and reddit.com's `/sitemap.xml` answers its normal web page, which the audit called a sitemap that is not valid. A sitemap robots.txt names is checked as before.
- **No answer is not "nothing wrong".** savourfoods.com does not answer over https for anyone. The audit and the AI site check now say the site may be down for visitors too, in place of "Nothing was found wrong with the site".
- **Change counts leave out robots-blocked addresses.** `pages_now` showed 8 for 5 pages crawled.
- **AWS WAF puzzles count as bot checks.** `x-amzn-waf-action: captcha` (HTTP 405) or `challenge` is a bot check, never a broken page. A bot check on a sitemap address is a sitemap the audit could not read.
- "1 link in the sitemap point" now reads "points".

## How to test

- `pnpm test --filter @cmo/core` (`site-audit`, `site-audit-changes`, `visibility-site`), `@cmo/adapters` (`crawl`).
- The 7 new tests fail on main's code and pass here. A review pass added tests for a redirect matched by where it lands, two redirects to one page, a bot check on the sitemap, and robots.txt with no answer while pages answer.
- Checks run: core 117/117, adapters 16/16, app `seo-audit`, `watch`, `ai-visibility` 80/80 and `first-report` (earlier run), jobs `site-audit` 10/10, typecheck for core and adapters (source and tests), Biome on the changed files.

No release note: no change to a screen. Audit reports lose false results.

## Known limit

A web page whose address ends in a file extension (a code host's `/blob/main/guide.pdf`, a wiki's `File:Logo.png`) is only link-checked, so its title and canonical are not audited. Recorded in D1159.

## Follow-ups

- Bot checks on allbirds.com and nytimes.com stay until the crawler signing key is set and registered with Cloudflare (`docs/runbooks/crawler-signing.md`).

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/741?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
