<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-STAGING-FIXES",
  "title": "Site audit: fix false findings from the 14 Dec staging run",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-staging-findings",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "9f768591-a122-4ad7-a4d6-2fcae3b50b12",
  "startedAt": "2026-12-14T16:51:50.7237494+05:00",
  "updatedAt": "2026-12-14T18:09:08.4061437+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 714 (THECMO-244) from the staging rerun; open PRs 715, 716, 718, 719 are launch security, connect, alerts and wallet work, not the crawler",
  "changeRequest": {
    "provider": "github",
    "id": "732",
    "url": "https://github.com/marzigo/marzigo/pull/732",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/site-audit-staging-findings",
    "title": "Site audit: skip hidden email links, ask a busy link twice, follow a start page across sites (D1099)",
    "updatedAt": "2026-12-14T12:53:26Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-STAGING-FIXES: Site audit: fix false findings from the 14 Dec staging run

## Summary
<!-- engineering-memory:summary:start -->
Site audits no longer flag Cloudflare hidden email links or a momentary 503 as broken, and sites that redirect through several addresses, like craigslist.org, are read.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A 21-site rerun of the issue 712 audit on staging after PR 714 found three false findings: Cloudflare hidden email links (/cdn-cgi/l/email-protection) reported as high broken links on zingermansdeli.com and kababjees.com; a working GitHub link reported broken after a passing 503; craigslist.org read as 0 pages with robots.txt wrongly blamed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Email links were skipped only by scheme (mailto), not Cloudflare obfuscation paths; link checks had no retry for passing 5xx; the start-page loop allowed only 3 origins in total, so a chain that revisits www (craigslist.org, www, geo, www) hit the limit and was labeled a robots block of the start URL.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1098 logged. Kept the plain crawler name: on staging it fixed feelgoodtx.com and zingermansdeli.com, while 2 of 3 Shopify stores (allbirds, deathwishcoffee) now get a 429 bot check on the start page (gymshark passes); no UA rotation after a refusal; Web Bot Auth plus Cloudflare Verified Bots is the proposed fix.
- Decision renumbered D1098 to D1099 (commit 7905a4a59): D1098 was already taken on origin/fix/activity-refused-calm.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. isHiddenEmailLink skips /cdn-cgi/l/email-protection links in page link extraction.
2. 2. checkTwice asks a link once more after LINK_RETRY_MS when it answers 502, 503, 504 or 52x (link checks and compare mode); plain 500 is not retried.
3. 3. Start loop counts distinct origins (4) and hops (6); a same-origin refused hop is a robots block naming that address; over the limit stops with a customer reason.
4. 4. Review fixes (Sonnet reviewer, no P1): the start link stays on the blocked list with the refused address, so change tracking sees blocked, not gone; hop limit allows 6 hops; a two-site loop has its own reason. Skipped: the 4-request worst case on a busy link (pacer gaps hold).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Core audit tests 107 passed (4 new: hidden email skip, passing 5xx retry, craigslist-style chain, too many sites and robots row address); jobs 8, app 16; core tsc and biome clean.
- Staging rerun of 21 sites after PR 714 (deployed 11:34:50 UTC): feelgoodtx.com and zingermansdeli.com now read 5 of 5; amazon reads 4; cloudflare and wikipedia false rows gone; nytimes honest turned-away reason; every failing row checked by curl with crawler and Chrome names. Ledger in .tmp/scratch/live-audit/staging-ledger.md.
- After merging main: core site-audit 67/67, jobs site-audit 8/8, app seo-audit 16/16, core tsc clean, Biome clean,PR 732 check job (Typecheck, lint, test and build) passed on c4be41d82
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:51:50.7237494+05:00 — Task claimed.
- 2026-12-14T16:51:51.4192782+05:00 — Serves goal G2: Make SEO results accurate
- 2026-12-14T16:52:04.1095500+05:00 — Task rebound: Work happens in the existing site-audit-access session worktree, on a new branch from origin/main
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Three false findings from the 21-site staging rerun after #714 are fixed (D1099).

- **Cloudflare's hidden email links are skipped.** Cloudflare rewrites email addresses to `/cdn-cgi/l/email-protection` links. The audit reported them as broken links (zingermansdeli.com, kababjees.com). They are now skipped like any email link.
- **A busy link is asked twice.** A link that answers 502, 503, 504 or 52x is asked once more after at least 2 s before it is reported. A GitHub link that gave a passing 503 was reported as broken. Compare mode uses the same rule. A plain 500 is still reported on the first answer.
- **A start page that redirects across sites is followed.** craigslist.org redirects through four addresses (bare, www, geo, the city page). The audit stopped at three, read 0 pages and blamed robots.txt. It now follows up to 4 sites and 6 hops. A longer chain, or one that loops between two sites, stops with a plain reason that names the last address. robots.txt is blamed only for an address it really refused, and that address stays on the blocked list for change tracking.

## Why

The staging rerun on 14 Dec showed these three cases as findings the site owner would act on, though nothing was wrong with the sites.

## How to test

- `pnpm test --filter @cmo/core` (site-audit), `@cmo/jobs` (site-audit), `@cmo/app` (seo-audit).
- New tests: hidden email links; a 503 that clears versus 502, 504 and 522 that persist and a plain 500; a start page that hops between sites (craigslist pattern, fictional hosts); the blocked-address detail and saved state; a 6-site chain and a two-site loop.
- Run locally after merging main: Biome clean, core typecheck clean (source and tests), core site-audit 67/67, jobs site-audit 8/8, app seo-audit 16/16. Full `pnpm check` is left to CI.
- After deploy to staging: rerun craigslist.org, zingermansdeli.com, kababjees.com and github.com.

## Review

Sonnet review: no P1. Fixed: keep the start link on the blocked list, let the hop limit mean six hops, give a two-site loop its own wording. Not changed: a busy link can take up to 4 requests in the worst case (HEAD and GET, each asked twice).

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844805&installation_model_id=444514&pr_number=732&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F732&variant=prove_it_works&signature=11c0ed7b86eba1f473a0b677a979abd37de109bf21497ae27bd8a7ff343a913f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/732?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
