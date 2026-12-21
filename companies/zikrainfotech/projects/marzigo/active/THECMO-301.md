<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-301",
  "title": "AI visibility Agent",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/ai-visibility-agent",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/goal5-ai-visibility-fixes-cc01d0",
  "claimId": "a2bc9cf1-6d42-47c8-a185-d45d47225433",
  "startedAt": "2026-12-21T22:24:27.2086563+05:00",
  "updatedAt": "2026-12-21T23:09:52.3095865+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Goal 5: AI visibility check fixes applied through site tools (new proof for robots.txt and JSON-LD, fix links, saved facts, IndexNow key). SITE-GITHUB-BUDGET-PICTURES works on GitHub rate limits and pictures in the same module; different behaviour, new code kept in its own file. Historical matches are merged work.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-301: AI visibility Agent

## Summary
<!-- engineering-memory:summary:start -->
Owners' AI now fixes what keeps AI search tools from reading their website (robots.txt, business JSON-LD, IndexNow key file), asks once, and confirms each fix on the live site.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The AI visibility check stops at a to-do list for a web person; robots.txt and JSON-LD edits cannot be proven on a draft, seo.ai_files uses a random IndexNow key and caller facts, and nothing links a finding to its fix.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Machine-read parts (robots.txt, JSON-LD) look the same in before and after pictures, so the draft proof could not prove them; the check had no link from a finding to a website change; seo.ai_files wrote a fresh robots.txt, used caller facts and a random IndexNow key.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1326: AI fixes proven by address or JSON-LD block, unproven fixes refused at publish, fixed set by the next live check,D1327: seo.ai_files keeps a blocking live robots.txt whole, prefers saved facts, uses the stored IndexNow key,D1328: owner calls taken as recommended: no training bots, home page JSON-LD, one draft one yes, Astro or Next setup files and host blocks stay a hand-off
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Machine proof for served files and JSON-LD (site/machine.ts, service.ts hooks),2. ai_fix on site.write, guards and ai_fix_unproven refusal at publish and approval,3. Fix routes, check_run_id and website_fixes on seo.ai_site_check (visibility/fixes.ts, site/ai-fix.ts),4. seo.ai_files robots merge, saved facts, stored IndexNow key,5. AI visibility skill 1.10.0 fix step, references/fixes.md, two content evals
2. 6. Review round (Opus high): no page-check fallback for robots and JSON-LD, training and facts guards on every draft, nested JSON-LD facts and no ratings, bot paths checked, JSON-LD tied to the edit block, links only to a check of the same site, IndexNow not linkable, published-only recheck with head guard
3. 7. Recheck round: JSON-LD added beside a wording change now passes the same facts guard; a whole file with JSON-LD is never proven by page checks
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site (machine.ts, ai-fix.ts, service.ts, store.ts),packages/core/src/visibility (files.ts, fixes.ts), webmaster/index.ts,apps/app/src/tools (site.ts, seo-ai.ts), catalog schemas, seo and site yaml, contracts,skills/marzigo-ai-visibility
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc core, catalog, app and app tests: clean,vitest core site, visibility-files, visibility-site, webmaster: 336 pass,vitest app site-tools, ai-visibility, first-report: 98 pass; catalog: 1921 pass,contracts no drift, compat 0 breaking; skills eval 168 of 168, routing 100 percent; docs check pass; neighbour routing probe no moves
- Review fixes: 363 core and 98 app tests pass; two new regression tests fail when the service.ts fixes are reverted; contracts no drift; skills 168 of 168
- Recheck: reviewer confirmed findings 1 to 8 fixed except a JSON-LD-with-wording gap, now fixed (830715fee); core 364 and app 98 tests pass; revert probes fail the new tests; no decision id collisions with open PRs
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T22:24:27.2086563+05:00 — Task claimed.
- 2026-12-21T22:24:28.1728433+05:00 — Serves goal G5: Let people's own AI agents chat with the Marzigo landing page agent
- 2026-12-21T22:24:32.7267236+05:00 — Task rebound: Desktop session worktree is the build worktree; planned path never created
- 2026-12-21T22:24:45.4296197+05:00 — Task resumed.
- 2026-12-21T22:24:58.3831764+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T22:25:03.1925436+05:00 — Goal correction: G5 was passed by mistake; this task is weekly goal 5 on the December goals artifact (AI visibility fixes), which maps to no goals.json goal, so unplanned.
- 2026-12-21T23:09:04.8193202+05:00 — Built and reviewed locally on feat/ai-visibility-agent, 7 commits, not pushed; waiting for Himesh to approve the rebase on main, push and draft PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned draft PR, title THECMO-301 AI visibility agent fixes the website itself. seo.ai_site_check returns a fix route per failed check and a check_run_id; site.write takes ai_fix to link a draft to failed checks of the same site; robots.txt, sitemap, llms.txt, IndexNow key and JSON-LD edits are proven at their address or by their block, with training and facts guards; an unproven ai_fix draft is refused at publish; the next live check marks each check fixed or not fixed; seo.ai_files merges robots.txt, uses saved facts and the stored IndexNow key; skill 1.10.0 adds the fix-the-website step. Decisions Himesh can change (D1328): owner calls Q1 to Q5; Astro or Next sitemaps and hosts that block bots stay a hand-off.
<!-- engineering-memory:change-description:end -->
