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
  "updatedAt": "2026-12-22T15:03:52.0057293+05:00",
  "completedAt": null,
  "fixCount": 4,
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
    "updatedAt": "2026-12-22T10:03:35Z",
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
4. 8. PR 833 review round: robots proofs never shut search bots out or open training; JSON-LD guard compares the whole page, reads lists and numbers, refuses review types; sitemaps keep every live page; robots_valid fixes provable; ai_files opens every shut path and keeps private paths; code-built files never fall back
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
- PR 833 review round: core 388 and app 102 tests pass; six old-code probes fail and pass after; contracts no drift, 0 breaking; skills 168 of 168; pushed c9297870c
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
  - For every draft, a robots.txt proof needs a change that opens nothing for training bots or the `*` group and shuts no search bot out of a page.
  - For every draft, any JSON-LD the page gains needs every name, phone, address and email it states to show on the page, and no rating or review.
  - A sitemap proof needs every page the live sitemap lists. A sitemap, robots file or llms.txt built by code is never proven this way.
  - When one of these guards says no, the page checks cannot prove the edit instead.
- **No unproven fix goes live.** Marzigo refuses to publish an `ai_fix` draft it could not prove, even after the owner's yes. Before and after pictures cannot show these parts.
- **"Fixed" only after a live check.** The next `seo.ai_site_check` of the same site marks each linked check fixed or not fixed on the change. A check marked fixed stays fixed.
- **`seo.ai_files`:**
  - keeps a live robots.txt whole, removes lines that are not rules, and adds groups only for search bots it shuts out, keeping private paths closed;
  - uses the saved business name, phone, address and hours;
  - writes the business's stored IndexNow key.
- **Skill.** marzigo-ai-visibility 1.10.1 adds a "Fix the website itself" step and `references/fixes.md`, with new eval cases.

No migration: the link is stored in the change's meta.

## Decisions

- D1329: how AI fixes are proven, refused and marked fixed.
- D1330: the `seo.ai_files` robots merge, saved facts and stored IndexNow key.
- D1331: **owner calls Himesh can change.** Each was taken as recommended:
  1. Unblock only search bots and the fetchers a person's AI app uses. Never unblock training bots (the list now includes anthropic-ai, cohere-ai and Amazonbot). `Content-Signal` lines are kept but not read.
  2. JSON-LD goes on the home page only.
  3. One draft and one yes cover all fixes.
  4. A sitemap, robots file or llms.txt made by an Astro or Next.js setup or by code stays with the web person, because Marzigo never changes setup files and cannot prove a file built by code.
  5. A host or firewall that blocks bots stays with the web person, because a host setting needs its own approval.

## How to test

- `packages/core`: `vitest run test/site test/site-audit test/visibility-files.test.ts test/visibility-site.test.ts test/webmaster.test.ts test/visibility.test.ts` (388 passed)
- `apps/app`: `vitest run test/github/site-tools.test.ts test/tools/ai-visibility.test.ts test/tools/first-report.test.ts` (102 passed)
- `pnpm contracts`: no drift, 273 tools. Compatibility against v0.2.104: 0 breaking changes.
- `node skills/build/eval.ts "seo and ai search"`: 168 of 168 cases, routing 67 of 67.
- Typecheck is clean for core, catalog, app and app tests.

There are no screen changes.

## Review fixes

Fixed, each with a test that fails on the code before the fix:
1. A robots.txt draft without `ai_fix` could shut a search bot out on one generic yes. Every robots proof now refuses a change that shuts a search bot or AI app fetcher out of a page, unless `*` closes that path for every bot. The home page can never be closed.
2. JSON-LD guard gaps:
   - Facts in a list or a number are now checked.
   - `Review` and rating types are refused by type.
   - The guard now compares the whole preview page with the live page, so a block changed in place, a whole file, or a long edit is checked too.
3. A sitemap fix that drops any page the live sitemap lists is not proven. The skill says to add to the existing sitemap, never replace it.
4. `robots_valid` fixes can now be proven:
   - The fingerprint counts lines that are not rules, so removing one is a change.
   - The training guard now forbids only opening a path, so closing a typo path under `*` passes.
   - A site with no robots.txt gets a file that opens nothing.
   - An explicit `allow_training` now keeps the live file and only closes.
5. `seo.ai_files` now finds a bot shut out of any path its own group closes, not only `/`, and allows exactly those paths.
6. Facts are matched the way the readiness check reads them (`normalizedFact`: punctuation ignored, "&" read as "and").
7. A sitemap, robots file or llms.txt built by code never falls back to the page checks. The skill sends a code-built sitemap or llms.txt to the web person.

P3s fixed:
- The added robots group keeps the `*` group's closed paths.
- `anthropic-ai`, `cohere-ai` and `amazonbot` are training bots.
- Two robots.txt edits of one draft each get their own proof value.
- `indexnow_fix` is offered when the business has no key yet.
- The stale `storedIndexNowKey` comment is fixed.
- The skill lists every JSON-LD field and has `site.discard`.
- A failed check is tested to carry a route.
- A handler test covers `seo.ai_files` with the stored key and the saved name.

Skipped, with the reason:
- **Two overlapping rechecks writing `aiFix`:** plausible, not traced. A lost write is repaired by the next live check, and "fixed" already stays fixed when a later check reads it. A compare-and-set on meta needs a store change outside this card.
- **`profileWithSavedFacts` always uses the saved name:** by design (D1330). A saved name the page does not show leaves the JSON-LD unproven, and the owner looks at it. Fixing the saved name or the page is the owner's call.
- **`Content-Signal` lines:** kept, but not read. This is recorded as an owner call in D1331.

## Follow-ups

- The JSON-LD facts guard does not check `openingHours`, `postalCode`, `addressLocality` or `geo` yet.
- Cloudflare's own robots.txt adds training rules on production. Marzigo then refuses the fix, which is the safe result, and the owner sees the hand-off.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800523545&installation_model_id=444514&pr_number=833&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F833&variant=show_it_working&signature=1cb3e2db15055ca7dc73cd34113c657914e334265e7f79c011e28736fe8dda67"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/833?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
