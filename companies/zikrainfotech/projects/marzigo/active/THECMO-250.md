<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-250",
  "title": "Take DataForSEO AI skill ideas into Marzigo skills and tools",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-250-dataforseo-skill-ideas",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa/.tmp/wt-dfs-skills",
  "claimId": "0a1bc274-1426-4b83-9844-de717bd9c512",
  "startedAt": "2026-12-18T21:37:25.6813221+05:00",
  "updatedAt": "2026-12-18T22:12:30.7225729+05:00",
  "completedAt": null,
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: PR 813 adds an image model (image-studio skill), PR 537 is website edits; this task changes SEO, keyword, link, AI visibility and agency skills plus seo.competitors, seo.backlink_gap and seo.ai_report",
  "changeRequest": {
    "provider": "github",
    "id": "815",
    "url": "https://github.com/marzigo/marzigo/pull/815",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-250-dataforseo-skill-ideas",
    "title": "Card THECMO-250: DataForSEO skill ideas in 8 skills and 3 SEO tools",
    "updatedAt": "2026-12-18T17:04:53Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-250: Take DataForSEO AI skill ideas into Marzigo skills and tools

## Summary
<!-- engineering-memory:summary:start -->
The AI now gives sharper keyword, link and AI search advice: it sorts paid keywords by what the business sells, finds searches that show a Google AI Overview, spots sites likely to add a link, and stops suggesting merges for pages that work well together.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo SEO skills lacked proven rules from DataForSEO's AI skill templates, and two gave wrong advice: ai-visibility said seo.keywords gives AI search volume, and the content audit always said merge and 301.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The skills predate the data the tools already read; gap rows, backlink gap targets and the AI report dropped fields the new rules need.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1300 ideas only in own words, no new skill, pattern credit,D1301 three tools return the fields the rules need,D1302 cannibalization splits by page type, no merge by default,D1303 portfolio check is chat-only across clients
- D1300: ideas from the 9 DataForSEO AI skill templates go into 8 existing skills, no new skill, own words, credited as pattern (packages have no license)
- D1301: seo.competitors gap rows gain cpc, competition, intent and bid range plus sort cpc or competition; seo.backlink_gap joins subdomains (platforms apart) and adds first_seen, backlinks, dofollow_pct, hosts and by_rival; seo.ai_report adds cited
- D1302: cannibalization is decided by page type; a money page and an article both stay
- D1303: the agency portfolio check stays in chat across clients and is never saved to a client Library
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Restored the deleted keywords route case; the AI Overview route case lives in ai-visibility evals
2. Added keywords routing words; probe against main moved only the intended ask
3. Moved AI Overview call details to references/ai-overview.md with the exact filter syntax, keeping SKILL.md under 150 lines
4. Anchored 7 content evals on SKILL.md text, since evals read only SKILL.md
5. Adapter reads a missing referring_links_attributes.nofollow key as 0 (DataForSEO lists only attributes that occur), with a test
6. Review round (two Opus medium reviewers, 14 findings, all fixed): site joiner keeps ac.jp, gov.sg and k12.ma.us apart; more hosting platforms; business and rival hosts dropped; per-host note; cpc and competition sorts filter empty rows
7. Review round skills: past Google results for split evidence; Backlink gap by page with rivals as targets; one gap call up to 100 rows; per-client estimate and yes in the portfolio check; block share from ai_overview and local_pack flags only; scores.cited and score_notes.cited named
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- 8 skills: keywords, ads-launch, content-plan, ai-visibility, link-building, monthly-review, seo-baseline, pack-agency
- Tool outputs: seo.competitors gap rows and sort, seo.backlink_gap targets and by_rival, seo.ai_report cited score
- Files: packages/adapters/dataforseo/labs.ts and backlinks.ts, apps/app/src/tools/seo-dataforseo.ts, new apps/app/src/dataforseo/site-root.ts, packages/core/src/visibility/report.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- contracts no drift (272 tools); tsc clean for adapters, catalog, core and app; biome clean on changed files; dash grep clean
- vitest: adapters dataforseo 64/64; app dataforseo, site-root and ai-visibility 158/158; core visibility 32/32; core skills 68/68; skills build 82/82; catalog 1914/1914 (tool agent run)
- skills build 117 skills; offline evals 1115/1115; routing 498/498
- After review fixes: app dataforseo and site-root 123/123; adapters 64/64; tsc clean for adapters, app, app tests, testing; skills build --check up to date; evals 1115/1115; routing 498/498; contracts no drift; docs check ok
- Not run: pnpm check (full suite, CI runs it); catalog 1914/1914 is from the tool agent before the review fixes; no test yet for the followed share when a row has no link count
- Field names checked against docs.dataforseo.com domain_intersection page: referring_links_attributes lists only attributes that occur; Labs cpc order path matches DataForSEO's own notes
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T21:37:25.6813221+05:00 — Task claimed.
- 2026-12-18T21:37:28.2557863+05:00 — Serves goal G2: Make SEO results accurate
- 2026-12-18T22:05:54.8541817+05:00 — Draft PR 815 opened with both commits; plan updates and 3 spec questions in the body; merge not asked
- 2026-12-18T22:12:20.6197768+05:00 — Handoff: PR 815 is a draft on 2 commits (56d781664, 8cf463ad6); check job pending, mergeable; Auto-fix off and offered; not merged and merge not asked
- 2026-12-18T22:12:23.6510869+05:00 — Open owner calls in the PR: AI volume price gap (seo.ai_mentions vs seo.data_run), 6 percent click share at position 5, a status word for a 3+ place rise outside the top 20
- 2026-12-18T22:12:27.0167999+05:00 — Next: when the draft check is green, mark ready (Preview, MCP Inspector, e2e); follow-ups: one live domain_intersection reply, one live Labs gap with cpc > 0, a test for the followed-share guard
- 2026-12-18T22:12:30.7225729+05:00 — Record note: the first Decisions item is a garbled duplicate of D1300 to D1303 from a failed multi-value call; the CLI cannot remove items
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Ideas from DataForSEO's nine AI skill templates, written in our own words and credited as a `pattern` (their packages carry no license, D1300). They go into 8 existing skills. No new skill.

**Skills**
- `marzigo-keywords` 1.10.0:
  - An "AI Overview keywords" job (one `seo.data_run` keyword ideas call with the `ai_overview` filter).
  - Offer fit labels and four paid tiers: Ready to bid, Bigger bet, Needs a page, Later.
  - An "AI demand (modelled)" column, and a cheapest-first gap sample.
- `marzigo-ads-launch` 1.8.0: keywords come from "Ready to bid", with match type rules.
- `marzigo-content-plan` 1.5.0: Consolidate is decided by page type (D1302), with evidence for a split, order by clicks at risk, and no invented links.
- `marzigo-ai-visibility` 1.9.0:
  - Uses the server's cited score, mention share of voice and open questions.
  - Adds low confidence, model change and redirect rules.
  - Fixes the wrong claim that `seo.keywords` gives AI search volume.
- `marzigo-link-building` 1.4.0: "Add me" pages, the Start here, Quick wins, Long game and Skip groups, and broken-page offers.
- `marzigo-monthly-review` 1.5.0:
  - Estimated history when no earlier snapshot exists.
  - Status words, a junk keyword filter and the size of each chance.
  - Follow-up offers and a saved reader setting.
- `marzigo-seo-baseline` 1.6.0: a prospect domain case.
- `marzigo-pack-agency` 1.1.0: a portfolio check across clients. It stays in chat, and each client is priced and approved on its own (D1303).

**Tools (D1301)**, all as added optional fields:
- `seo.competitors` gap rows:
  - Rows carry `cpc_micro`, `competition`, `intent`, `bid_low_micro` and `bid_high_micro`.
  - `sort` accepts `cpc` or `competition` on gap, and a sort that does not fit the mode is refused.
- `seo.backlink_gap`:
  - Hosts of one site join into it. Hosting platforms and second-level country labels (ac.jp, gov.sg) never join.
  - Hosts of the business and its rivals are dropped.
  - Each target carries `first_seen`, `backlinks`, `dofollow_pct` and `hosts`, and the reply gains `by_rival`.
- `seo.ai_report`: a `cited` score, the share of discovery answers that cite the business's own site.

## How to test

```bash
node packages/catalog/scripts/generate.ts
node skills/build/cli.ts --check
node skills/build/eval.ts --offline
```

Then run these with `npx vitest run`:
- `apps/app`: `test/tools/dataforseo.test.ts`, `test/dataforseo-site-root.test.ts` and `test/tools/ai-visibility.test.ts`
- `packages/adapters`: `test/dataforseo.test.ts`
- `packages/core`: `test/visibility-scores.test.ts` and `test/visibility.test.ts`

Results on this branch:
- Contracts: no drift (272 tools).
- Skills: 117 built, eval cases 1,115 of 1,115, routing 498 of 498.
- Tests: app 158 passed, adapters 64, core visibility 32, core skills 68, skills build 82.
- Typecheck is clean for adapters, catalog, core, testing and app.

Two independent reviews ran before this pull request: one on the tool code and one on the skill text. All 14 findings are fixed in the second commit.

## Plan updates

- The plan contracts for `seo.competitors` and `seo.backlink_gap` carry none of the new output fields yet. They are listed as plan deviations in `packages/catalog/test/contracts.test.ts`.
- The `seo.ai_report` description now names the Cited score.
- No price changed.

## Follow-ups

- Check one live `backlinks/domain_intersection` reply for `referring_links_attributes`. The docs confirm the field, and a missing `nofollow` key is read as 0.
- Check one live Labs gap call with `sort: "cpc"` and the `cpc > 0` filter.
- A server tool for cannibalization, so the page type split does not rely on the AI reading results pages.
- A test for the followed share when a row has no link count. The guard is in, but no fixture covers it yet.

## Spec questions

1. **AI search volume price.**
   - `seo.ai_mentions` mode `ai_search_volume` costs more per keyword than the same data through `seo.data_run`, and it takes at most 10 keywords.
   - The skills now send more than 10 keywords to `seo.data_run`.
   - Is the price gap intended?
2. **Click share.** The monthly review sizes a chance with a 6 percent click share at position 5, unless Search Console gives the site's own rate. Is 6 percent the number we want?
3. **Status words.** A keyword that rises 3 or more places but stays outside the top 20 gets no status word, only its move. Should it get one, such as "Climbing"?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800205493&installation_model_id=444514&pr_number=815&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F815&variant=show_it_working&signature=9545ba59599542683d70ba4bc727448680931798def92032b57dca44d14c2bb1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/815?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
