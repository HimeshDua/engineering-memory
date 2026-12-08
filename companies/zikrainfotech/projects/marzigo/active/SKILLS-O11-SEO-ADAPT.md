<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SKILLS-O11-SEO-ADAPT",
  "title": "Adapt o11 SEO kit ideas into five Marzigo skills with hard-call examples",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/o11-seo-adapt",
  "worktree": "/home/hems/projects/marzigo/.worktrees/o11-seo",
  "claimId": "9c6c1222-fcf9-456f-8580-8bdd693aa4f2",
  "startedAt": "2026-12-08T18:51:46.9331162+05:00",
  "updatedAt": "2026-12-08T21:34:27.7193120+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Only file overlap is feat/onboarding-audit (PR 636 closed); its site-audit changes are identical to origin/main. No open PR touches these five skills.",
  "changeRequest": {
    "provider": "github",
    "id": "655",
    "url": "https://github.com/marzigo/marzigo/pull/655",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "skills/o11-seo-adapt",
    "title": "THECMO-209: Teach five SEO skills to judge before they write from o11.ai",
    "updatedAt": "2026-12-08T16:28:10Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SKILLS-O11-SEO-ADAPT: Adapt o11 SEO kit ideas into five Marzigo skills with hard-call examples

## Summary
<!-- engineering-memory:summary:start -->
THECMO-209: five SEO skills now check whether a piece can win before they write it (intent lock, sale-first order, swap test, money-first audit fixes with three new checks, stable AI-visibility question ids), each with Hard calls examples, adapted from o11's MIT SEO kit.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo's SEO skills told the AI to always produce something and taught with one success story per skill; o11's MIT SEO kit had sharper gates (intent lock, money-first audit order, stable question ids) that our skills lacked.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D996: adapt o11 MIT SEO kit ideas (commit f9f1b0d) in own words; NOTICE with MIT text; humanize and ai-visibility stay write,Hard calls contrast pairs over single success stories, because a wrong move beside the right one teaches judgement
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Alignment pass: lock and comparison rules softened to guides per D231, D254, D864; blog-article gains comparison, vs and alternatives triggers (they ranked competitor-profile first); pushed 546410fb6
2. Review fixes b547688be: site-audit marks single prices not checked; blog-article swap test keeps needed and approved text and asks with confirm; Copperline hard call uses a memory fact; ai-visibility matches manual checks by question text and takes AI volume from seo.ai_mentions; o11 in attribution
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-{blog-article,content-plan,humanize,site-audit,ai-visibility}/ (SKILL.md, NOTICE, evals, references),packages/core/src/skills/generated/{index,skill-map}.json, skills/NOTICE.md,docs/decisions.md D996, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- skills:eval --offline: 1061 of 1061 cases, routing 485 of 485 (100 percent),@cmo/skills vitest 62 of 62; core skills tests 68 of 68; skills typecheck; biome on eval JSON,Codex gpt-6.2-sol medium review: 9 real issues found, all fixed; fixes not re-reviewed by Codex
- Three Astra xhigh passes on 546410fb6 (tools, rules, behaviour): 5 new issues and 1 pre-existing P1, all verified in code and fixed in b547688be
- CI check job failed on b547688be (Biome format in blog-article evals.json from a sed edit); fixed in f4a451efb; check job passed
- f4a451efb: check, Preview, MCP Inspector and e2e all passed,df9f99c51 (ticket tag) pushed; check job passed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T18:51:46.9331162+05:00 — Task claimed.
- 2026-12-08T19:18:25.2789937+05:00 — Committed bf7550705 on skills/o11-seo-adapt; not pushed, no PR yet (waiting for Himesh)
- 2026-12-08T21:27:45.8145554+05:00 — Ticket THECMO-209 created by Himesh; PR 655 retitled "THECMO-209: Teach five SEO skills to judge before they write from o11.ai"; D996 and progress tagged (local commit, pushed after the running CI ends)
- 2026-12-08T21:28:40.4725394+05:00 — Handoff 2026-12-08: PR 655 ready for review; check and Preview passed on f4a451efb; e2e and MCP Inspector running; local commit df9f99c51 (ticket tag in D996 and progress) to push after they finish; not merged, merge only on Himesh go
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-209

## What changed

Five SEO skills now decide whether a piece can win before writing it. Each gains a short "Hard calls" section of contrast pairs: the situation, the wrong move, the right move and why. The rules are adapted from o11's MIT SEO kit (o11-ai/o11-wallet-sdk, `src/ostack/content/playbooks/seo` at f9f1b0d), rewritten in Marzigo's own words (D996).

| Skill | Change |
|---|---|
| `marzigo-blog-article` 1.7.0 | Intent lock saved before any draft (format, length, results page features, must and must not include). It skips the draft when the business cannot beat what ranks. Swap test before scoring. New `references/comparison-pages.md`. |
| `marzigo-content-plan` 1.4.0 | Order by closeness to a sale. Rival names are kept for "vs" and "alternative" searches. |
| `marzigo-humanize` 1.0.6 | Swap test limited to filler and facts already in the draft. A line that would need a new fact is flagged for the owner. |
| `marzigo-site-audit` 1.4.0 | Fixes sorted by money lost, with shared templates first within a tier. New checks: booking wall, facts that disagree, AI crawler access (it says firewall settings are not checked). |
| `marzigo-ai-visibility` 1.8.0 | `seo.ai_prompts` ids stay stable, and a reworded question gets a new id. Added and retired dates are logged after the approved edit. Weeks are compared only on shared prompt ids per `run_id`. Cited pages turn into actions by page type. |

Left out on purpose: o11's option to publish with no approval, supplier names, and its social kit's automated likes and comments.

Attribution: blog-article, content-plan and site-audit list o11 in `also_based_on` and NOTICE. ai-visibility and humanize stay `write`; ai-visibility credits o11 in its NOTICE.

## How to test

- `pnpm skills:build`
- `pnpm skills:eval -- marzigo-blog-article marzigo-content-plan marzigo-humanize marzigo-site-audit marzigo-ai-visibility --offline`

Run locally:
- `pnpm skills:eval -- --offline`: 1061 of 1061 cases pass, and routing is 485 of 485 (100 percent).
- `@cmo/skills` tests: 62 of 62. Core skills tests: 68 of 68.
- Skills typecheck and Biome on the eval files are clean.
- Not run locally: full `pnpm check` and the live model evals.

Review: a Codex (gpt-6.2-sol, medium) read-only review found nine issues, and all are fixed:
- prompt ids;
- `last_four` mixing question sets;
- `research.prices` covering Google Shopping only;
- the crawler check's limits;
- the swap test against the no-new-facts rule;
- tier order;
- rival names;
- the missing humanize Hard calls;
- the full MIT text.

## Review fixes

Three read-only Astra (gpt-6-astra, xhigh) passes covered tool truth, rules and decisions, and behaviour and routing. They found six issues. Each one was checked in the code and fixed in b547688be:

1. P1, site-audit: the step to confirm each price in the first HTML is gone. The JavaScript audit keeps counts and metadata, never page text (`packages/core/src/site-audit/render.ts`). The audit now names the pages at risk and marks single prices "not checked".
2. P1, blog-article: the Copperline hard call made up a response time. It now uses a fact from the business memory, or marks `[confirm: response time]` and asks.
3. P2, blog-article: the swap test now keeps instructions the reader needs, sourced explanations, approved wording and quotes. It matches humanize and the served preamble.
4. P2, ai-visibility: a manual `seo.ai_visibility` check gets new prompt ids on every run. Manual answers now match by exact question text and count once.
5. P3: the blog-article and content-plan `attribution` fields now name o11.
6. P1, already on main: gap ranking asked `seo.keywords` for AI search volume, which it ignores since D297. It now uses `seo.ai_mentions` with `mode: "ai_search_volume"`.

Earlier passes (in this PR before these):
- A Sol review: nine fixes.
- An alignment pass against D231, D254 and D864: the lock and comparison counts are now guides, and blog-article gained comparison triggers.

Checks after the fixes:
- `pnpm skills:eval -- --offline`: 1062 of 1062 cases, routing 485 of 485.
- `@cmo/skills` tests: 62 of 62. Core skills tests: 68 of 68.

## Follow-ups

- Add behaviour evals for the new rules (for example: never invent a response time, keep needed instructions, leave single prices not checked), and run the live skill evals (`pnpm skills:eval -- live`) on these five skills to measure the effect of the Hard calls.
- The weekly report and the growth skills could read a saved "next moves" note (from the same o11 review).
- Other o11 kits (GTM, growth teardown, video research) were not reviewed.

## Spec questions

- o11 MIT text is copied from the upstream LICENSE ("Copyright (c) 2026 o11"). Confirm that the Z360 skills license policy (D155) allows a third MIT source beside the existing two on site-audit.

No release note: nothing visible changed in the app, only skill guidance.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799335623&installation_model_id=444514&pr_number=655&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F655&variant=test_this_pr&signature=161ba5f0e30ba3ea90cda55d3c143e4d71d02bf59238102f5997df86187cf8f9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-light.svg"><img alt="Test this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark-3x.png" width="114" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/655?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
