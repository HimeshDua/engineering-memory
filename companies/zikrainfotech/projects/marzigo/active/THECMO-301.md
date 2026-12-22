<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-301",
  "title": "AI visibility Agent",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/ai-visibility-agent",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/goal5-ai-visibility-fixes-cc01d0",
  "claimId": "a2bc9cf1-6d42-47c8-a185-d45d47225433",
  "startedAt": "2026-12-21T22:24:27.2086563+05:00",
  "updatedAt": "2026-12-22T14:26:03.3225538+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Goal 5: AI visibility check fixes applied through site tools (new proof for robots.txt and JSON-LD, fix links, saved facts, IndexNow key). SITE-GITHUB-BUDGET-PICTURES works on GitHub rate limits and pictures in the same module; different behaviour, new code kept in its own file. Historical matches are merged work.",
  "changeRequest": {
    "provider": "github",
    "id": "833",
    "url": "https://github.com/marzigo/marzigo/pull/833",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/ai-visibility-agent",
    "title": "THECMO-301: AI visibility fixes the AI can apply on the website",
    "updatedAt": "2026-12-22T09:25:46Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- 2026-12-22T14:26:03.3225538+05:00 — Rebased on main (conflicts with D1323 to D1325 site work resolved, both kept); decisions moved to D1329 to D1331; draft PR 833 opened; after-rebase checks: core 380, app 101 tests pass, contracts no drift, skills 168 of 168
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The AI visibility check used to stop at a to-do list for the owner's web person. Now the AI fixes the website itself: it drafts the fix, gets the owner's one yes, publishes it, and checks the live site again before it reports anything as fixed. A site Marzigo cannot edit keeps the old hand-off.

- **Fix routes.** `seo.ai_site_check` gives each failed check a fix route (Marzigo, another skill, or the web person). It also returns `check_run_id`, `indexnow_fix` and `website_fixes`.
- **Linked drafts.** `site.write` takes `ai_fix`, which names a check run of this same website and the checks that failed in it. Marzigo refuses a check that passed, a missing run, or a check of another website.
- **Proof of hidden files.** Marzigo proves edits to robots.txt, the sitemap, llms.txt and the IndexNow key file at their own address. It proves JSON-LD by the block the edit adds.
  - For every draft, a robots.txt proof needs the training rules and the `*` rules unchanged.
  - For every draft, a JSON-LD proof needs every name, phone, street address and email it states to show on the page, and no rating or review.
  - When one of these guards says no, the page checks cannot prove the edit instead.
- **No unproven fix goes live.** Marzigo refuses to publish an `ai_fix` draft it could not prove, even after the owner's yes. Before and after pictures cannot show these parts.
- **"Fixed" only after a live check.** The next `seo.ai_site_check` of the same site marks each linked check fixed or not fixed on the change. A check marked fixed stays fixed.
- **`seo.ai_files`:**
  - keeps a live robots.txt whole and adds groups only for blocked search bots;
  - uses the saved business name, phone, address and hours;
  - writes the business's stored IndexNow key.
- **Skill.** marzigo-ai-visibility 1.10.0 adds a "Fix the website itself" step and `references/fixes.md`, with new eval cases.

No migration: the link is stored in the change's meta.

## Decisions

- D1329: how AI fixes are proven, refused and marked fixed.
- D1330: the `seo.ai_files` robots merge, saved facts and stored IndexNow key.
- D1331: **owner calls Himesh can change.** Each was taken as recommended:
  1. Unblock only search bots and the fetchers a person's AI app uses. Never unblock training bots.
  2. JSON-LD goes on the home page only.
  3. One draft and one yes cover all fixes.
  4. A sitemap or robots file made by an Astro or Next.js setup stays with the web person, because Marzigo never changes setup files.
  5. A host or firewall that blocks bots stays with the web person, because a host setting needs its own approval.

## How to test

- `packages/core`: `vitest run test/site test/visibility-files.test.ts test/visibility-site.test.ts test/webmaster.test.ts test/visibility.test.ts` (380 passed)
- `apps/app`: `vitest run test/github/site-tools.test.ts test/tools/ai-visibility.test.ts test/tools/first-report.test.ts` (101 passed)
- `pnpm contracts`: no drift, 273 tools. Compatibility against v0.2.104: 0 breaking changes.
- `node skills/build/eval.ts "seo and ai search"`: 168 of 168 cases, routing 67 of 67.
- Typecheck is clean for core, catalog, app and app tests.

There are no screen changes.

## Follow-ups

- The JSON-LD facts guard does not check `openingHours`, `postalCode`, `addressLocality` or `geo` yet.
- Cloudflare's own robots.txt adds training rules on production. Marzigo then refuses the fix, which is the safe result, and the owner sees the hand-off.
- A sitemap or llms file built by code (for example `app/sitemap.ts`) is never proven, so it goes to the owner.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800523545&installation_model_id=444514&pr_number=833&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F833&variant=show_it_working&signature=1cb3e2db15055ca7dc73cd34113c657914e334265e7f79c011e28736fe8dda67"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/833?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
