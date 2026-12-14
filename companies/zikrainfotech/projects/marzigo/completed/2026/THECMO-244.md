<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-244",
  "title": "Improve the SEO audits and crawlings",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-244-seo-audits",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "5a47400e-ba9e-46f8-8297-aad18113e1b7",
  "startedAt": "2026-12-14T15:14:05.3590563+05:00",
  "updatedAt": "2026-12-14T11:32:59Z",
  "completedAt": "2026-12-14T11:32:59Z",
  "fixCount": 8,
  "relatedTaskIds": [],
  "overlapDecision": "Same work as superseded MARZIGO-712-SITE-AUDIT (renamed at owner's ask); builds on merged PR 707; PRs 537, 599 and THECMO-229 are unrelated",
  "changeRequest": {
    "provider": "github",
    "id": "714",
    "url": "https://github.com/marzigo/marzigo/pull/714",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-244-seo-audits",
    "title": "Site audit: read more sites and stop reporting refusals as site problems (issue 712)",
    "updatedAt": "2026-12-14T11:33:02Z",
    "mergedAt": "2026-12-14T11:32:59Z",
    "closedAt": "2026-12-14T11:32:59Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-244: Improve the SEO audits and crawlings

## Summary
<!-- engineering-memory:summary:start -->
Site audits read more sites, and report a refusal or bot check as "could not check", never as a broken link, a missing sitemap or an empty "done".
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue marzigo/marzigo#712 (opened 2026-12-12): a 21-site staging test showed 8 of 21 audits blocked or wrong. Hosts cut the crawler name (SiteGround cuts a fake Mozilla/5.0 prefix, some Cloudflare rules cut a link in the name); a refused start page says "check the link" and blames the customer; an audit with pages_ok 0 ends as done (amazon.com); same-host 429, 403 and bot checks become broken_link, sitemap_broken_url or sitemap_missing (allbirds.com 131 false rows, cloudflare.com, Wikipedia); a 52x always blames the crawler even when the site is down for everyone (kababjees.com).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Read in code: the crawler sends a browser-like name with a link (adapters/cloudflare/crawl.ts); refusals are softened only for other hosts (refusedByOtherSite in checks.ts); the start-page check sends any 4xx to "check the link" (core site-audit/crawl.ts); finishCrawl marks done with no check on pages read.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- One refusal rule on every host: 401, 403, 429, 999 or cf-mitigated: challenge means the site turned the audit away, reported as could-not-check rows.
- New Marzigo-side reasons keep the COULD_NOT_REACH prefix, because whose_error is read from the reason text (whoseFailure).
- pages_ok 0 fails the audit only when pages were tried; a robots.txt block that crawls nothing (reddit.com) stays done.
- The report step must catch AuditStop so an empty audit fails with its reason, not the generic error.
- Owner chose task id THECMO-244, title "Improve the SEO audits and crawlings"; MARZIGO-712-SITE-AUDIT closed as superseded.
- Crawler name becomes plain Marzigo-SiteAudit/1.0; the robots.txt token is unchanged; no browser name is faked; the /crawler link leaves the name.
- Review P2s left as on main and listed as PR follow-ups: robots.txt 429 after a host redirect, sitemap_missing when robots.txt is unread, robots_missing to robots_unread change noise, PagePrint has no challenge flag.
- Real fix for strong bot checks (DataDome, Cloudflare challenges) is Web Bot Auth signing plus Cloudflare Verified Bots, and Google Search Console data for the owner own site; paid fallback stays deferred (D95). Proposed as follow-up, not built.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Crawler user agent is the plain Marzigo-SiteAudit/1.0; fetchPage and checkLink report a cf-mitigated challenge flag.
2. 2. One refusal rule on every host (isTurnedAway): refusals and bot checks become link_refused, sitemap_url_refused or sitemap_refused; canonical targets that refuse are not called bad.
3. 3. Start page: refusal or bot check stops with a cmo reason; 52x reason says the site may be down for everyone; 404 and 410 say the page does not exist.
4. 4. finishCrawl fails an audit that requested pages and read none (nothingReadReason); the Workflow report step catches the stop. Robots-blocked audits still end done.
5. 5. Change tracking treats broken and refused pairs as neither new nor fixed (D270, D279 extended); decision D1077; crawler page and landing e2e show the new name.
6. 6. Review fixes: the broken and refused pair counts as neither new nor fixed in both directions and when refused rows already existed; a page that now refuses the audit raises no became_error.
7. 7. Opus medium review fixes (f4ba74d66): compare mode refusals are not_checked; robots.txt 401, 403, 999 or bot check is unread; robots.txt 429 on both tries stops as turned away; 52x reason with no known time asks for none; off-site and 5xx start pages get their own reason; older sitemap_broken_url baselines keep their status.
8. 8. Opus high review fixes (9247a0906): a sitemap with no answer, a 52x or a refusal is sitemap_unread (low), never sitemap_missing; a 52x answer is reported before a robots.txt refusal.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/cloudflare/crawl.ts
- packages/core/src/site-audit/crawl.ts, checks.ts, changes.ts, types.ts
- packages/core/src/visibility/site-check.ts
- packages/workflows/src/site-audit.ts
- apps/www/src/content/legal/crawler.md, tests/landing/crawler.e2e.ts, docs/decisions.md, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- adapters test/crawl.test.ts: 17 passed.
- core site-audit, site-audit-changes and visibility-site tests: 95 passed.
- apps/jobs test/site-audit.test.ts: 8 passed; apps/app test/tools/seo-audit.test.ts: 16 passed.
- tsc clean for core, adapters, workflows, tests; apps/app and apps/jobs typecheck scripts exit 0; biome check on changed files clean; pnpm contracts no drift (272 tools).
- Not run: full pnpm check, landing e2e (needs a dev server), Preview reruns of the 21 sites.
- Correction: the adapters crawl test count is 16 passed, not 17.
- Independent review: Codex is not logged in on this machine, so the repo reviewer agent on Sonnet reviewed 102c40027: no P1, four P2. Three fixed in f9bf1f7d8; skipped the sitemap row address P2 (rare two-file case, fix would blur the row text). After fixes: core audit tests 97 passed, jobs 8 passed, core tsc and biome clean.
- After all review fixes: core audit tests 103 passed, jobs 8, app 16, adapters 16; core tsc and biome clean. Opus high reviewer: MERGE yes, no P1.
- Live audits (home network, this branch): feelgoodtx.com 5 of 5 read (old and Chrome names cut, new name 200), allbirds.com 0 false rows, amazon.com 3 of 4 read (old name empty 202); a checker agent found all findings truthful. 17 of the planned 20 audits did not run before merge (session restart, then owner asked to merge). No Preview or Cloudflare-network rerun.
- Not run before merge: Preview, e2e, MCP Inspector (draft PR; merge on the check job per owner pattern).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T15:14:05.3590563+05:00 — Task claimed.
- 2026-12-14T15:14:05.8828368+05:00 — Serves goal G2: Make SEO results accurate
- 2026-12-14T15:14:20.8872209+05:00 — Task rebound: Planned path never created; work lives in the existing worktree
- 2026-12-14T15:15:22.2425119+05:00 — Owner asked why we need a crawler, how SEO audits are used, whether they are good, and which standards they follow. Answer: own crawler for cost (D95); seo.audit feeds the site-audit, seo-baseline, onpage-fix, seo-plan, site-launch and monthly-review skills; it follows RFC 9309, sitemaps.org, schema.org and Google Search Central guidance; it is a health check whose value depends on accuracy.
- 2026-12-14T15:15:24.5010003+05:00 — The poteto-mode skill link is dead after the Linux move (~/.agents/skills/poteto-mode is missing); work follows the normal repo flow.
- 2026-12-14T15:15:26.7754631+05:00 — Adapter done: plain crawler name and a challenge flag on fetchPage and checkLink; adapter crawl tests pass 16 of 16.
- 2026-12-14T15:22:54.5249242+05:00 — Commit 102c40027 on fix/thecmo-244-seo-audits (local, not pushed). Codex Sol medium read-only review running.
- 2026-12-14T15:40:25.6503790+05:00 — Commits 102c40027 and f9bf1f7d8 on fix/thecmo-244-seo-audits, local only. Next: full pnpm check, then a draft PR after the owner says go; Preview reruns of the issue sites need the PR marked ready.
- 2026-12-14T15:56:07.2825035+05:00 — Draft PR 714 open; merged main (0db056b28) and pushed. Opus medium review: no P1, 4 P2 and 3 nits; fixed all but the PagePrint challenge nit in f4ba74d66. Live audit pair 1 (feelgoodtx.com, allbirds.com): both truthful per a checker agent; feelgoodtx now reads 5 pages with the new name (old name and Chrome name are cut); allbirds 0 false rows.
- 2026-12-14T16:17:54.3444563+05:00 — Owner asked to review with a subagent and merge if good. Opus high review said merge; two P2s fixed in 9247a0906 and pushed; waiting for the check job on that head, then gh pr ready and merge with a merge commit.
- 2026-12-14T16:33:09.3446210+05:00 — Check job passed on 9247a0906 (14m51s). Marked ready and merged PR 714 with a merge commit (09cfb00f5) at 11:32 UTC. Preview, e2e and MCP Inspector did not run before merge. Staging rerun of the 21-site test follows as its own work.
- 2026-12-14T11:32:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Closes #712.

## What changed for users
- The audit crawler uses the plain name `Marzigo-SiteAudit/1.0`, with no browser prefix and no link, so fewer hosts turn it away.
- One refusal rule applies on every host: 401, 403, 429, 999 and `cf-mitigated: challenge`. These give low "could not check" rows (`link_refused`, `sitemap_url_refused`, `sitemap_unread`) in place of broken-link or missing-sitemap rows.
- A start page that cannot be read fails the audit with a clear reason: refusal or bot check, a 52x error, a 404 or 410, or an empty 2xx.
- An audit that read no page fails with a reason. It no longer ends as done.
- A robots.txt block that lets the crawler read nothing still ends as done.
- robots.txt that refuses the audit (401, 403, 999 or a bot check) is read as "unread": the crawl goes on with no rules and a low row says so. A 429 on both tries stops the audit as turned away.
- A sitemap that times out, cannot be reached, answers 52x or is refused is a low "could not read" row, never "No sitemap".
- Compare mode marks a refused old address as not checked, never as an error. A start page that answers 5xx says the site may be down.
- Change tracking treats a move between broken and refused as neither new nor fixed, and a refused page raises no error.
- The /crawler page shows the new name.

## How to test
- `cd packages/core && npx vitest run test/site-audit.test.ts test/site-audit-changes.test.ts`
- `cd packages/adapters && npx vitest run test/crawl.test.ts`
- `cd apps/jobs && npx vitest run test/site-audit.test.ts`
- `cd apps/app && npx vitest run test/tools/seo-audit.test.ts`

On the PR Preview (Cloudflare's network), rerun these audits with `max_pages` 5:
- feelgoodtx.com and zingermansdeli.com read pages (both fail today). If either still fails from Cloudflare, say so here and keep the rest.
- allbirds.com shows 0 `broken_link` or `sitemap_broken_url` rows caused by 429.
- amazon.com either reads pages or fails with a reason. It never ends as done with `pages_ok: 0`.
- nytimes.com fails with the "turned the audit away" reason.
- brittanychiang.com, franklinbbq.com and github.com give the same results as on 12 Dec 2026.

## Checks run locally
- Core audit tests: 103 passed.
- Adapters crawl tests: 16 passed.
- Jobs site audit tests: 8 passed.
- App seo audit tests: 16 passed.
- Typecheck clean for core, adapters, workflows, app, jobs and tests.
- Biome clean on changed files.
- `pnpm contracts`: no drift (272 tools).
- Full `pnpm check` not run locally. CI runs it.

## Live audits (this branch, home network, max_pages 5)
| Site | Last week (staging, old code) | This branch |
|---|---|---|
| feelgoodtx.com | failed, 520 | done, 5 of 5 pages read; the old name and a Chrome name get the connection cut, the new name gets 200 |
| allbirds.com | done, 131 false rows from 429 | done, 5 of 5 read, 0 false rows |
| amazon.com | done, 0 pages read | done, 3 of 4 read with the new name (the old name gets an empty 202) |

A checker agent compared each finding with what the sites answer: all truthful. The other 17 planned audits did not run before merge.

## Review
- Sonnet reviewer: no P1, four P2. Three fixed; the sitemap row address P2 was skipped.
- Opus (medium) reviewer: no P1, four P2 and three nits. Fixed: compare mode refusals, refused robots.txt, robots.txt 429 stop, 52x time, off-site and 5xx start page, older sitemap baselines.
- Opus (high) reviewer: "MERGE: yes", no P1. Fixed before merge: a slow sitemap said "No sitemap" (seen live on amazon.com), and a robots.txt 403 hid a 52x explanation.

## Follow-ups
- Preview or staging reruns from Cloudflare's network are still needed to prove the name change (zingermansdeli.com, nytimes.com and the rest of the issue's list).
- Review P2s left as they are on main: a robots.txt 429 after a host redirect still ends done with 0 pages; a missing sitemap is reported when robots.txt is unread and names a sitemap elsewhere; robots_missing to robots_unread shows as one fixed and one new on the next audit; a 503 bot check on a page that worked last time can raise became_error.
- Sign crawler requests (Web Bot Auth) and apply to Cloudflare's Verified Bots program, for sites behind strong bot checks.

## Spec questions
Answers taken for the issue's two open questions:
1. The /crawler link leaves the crawler name.
2. A refused audit stays free.

## Decisions
D1077.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/714?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
