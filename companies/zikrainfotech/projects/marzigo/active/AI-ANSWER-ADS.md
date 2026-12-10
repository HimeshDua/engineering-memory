<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AI-ANSWER-ADS",
  "title": "Ads skills: plan ads in Copilot and Google AI answers",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/ai-answer-ads",
  "worktree": "/home/hems/projects/marzigo/.worktrees/ai-answer-ads",
  "claimId": "646691b8-ad69-4969-966b-d31b44164175",
  "startedAt": "2026-12-10T21:10:45.3085933+05:00",
  "updatedAt": "2026-12-10T21:17:54.1479077+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 675 is Marzigo's own ChatGPT ad tracking and landing pages, no skill files; THECMO-218 merged in PR 682 and covered ChatGPT only; this task adds Copilot and Google AI answer placements to the ads skills",
  "changeRequest": {
    "provider": "github",
    "id": "690",
    "url": "https://github.com/marzigo/marzigo/pull/690",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "skills/ai-answer-ads",
    "title": "AI-ANSWER-ADS: Plan ads in Google AI answers, Copilot and Alexa for Shopping",
    "updatedAt": "2026-12-10T16:17:00Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# AI-ANSWER-ADS: Ads skills: plan ads in Copilot and Google AI answers

## Summary
<!-- engineering-memory:summary:start -->
The AI now knows how ads reach Google AI Overviews and AI Mode, Copilot and Alexa for Shopping, and that Perplexity, Gemini, Meta AI and Claude sell no ads in their answers.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- skills:build, skills:check, offline eval 1077/1077, routing 496/496, skills tests 74/74, core skill tests 56/56, routing probe 29 asks no change,Codex gpt-6.2-sol medium review: 5 real findings, all fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T21:10:45.3085933+05:00 — Task claimed.
- 2026-12-10T21:17:24.3627317+05:00 — Draft PR 690 open; waiting on CI check job and owner review
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`ads-launch` gets a short "Ads in other AI answers" section, next to "Ads in ChatGPT" from PR 682. It tells the AI how ads reach other AI answers, and what Marzigo cannot set yet:

- **Google AI Overviews and AI Mode:** Search, Shopping and Performance Max ads show there from normal campaigns. Exact and phrase match show only on clear buying searches. To reach more AI answers: Performance Max (with its `asset_group`) or broad match keywords added through `ads.edit`. AI Max for Search cannot be set yet.
- **Microsoft Copilot:** ads below the answer come from Microsoft Search campaigns. Microsoft's recommended routes (Performance Max, AI Max) cannot be set yet; a text ad campaign may show there, with no promise.
- **Amazon Alexa for Shopping (once Rufus):** sponsored ads show there with no setup; US Sponsored Products and Brands also show as suggested questions.
- **Perplexity, the Gemini app, Meta AI, Claude:** no ads in their answers. The skill says so and offers `ai-visibility`.

Also: `ads.edit` in the tools line and table, version 1.7.0, a content eval, D1051, a progress line. No routing words change (description is at its 400 character limit; D1036 keeps platform names out of `when_to_use`).

Sources, read 2026-12-10: Google Ads help 16297775 and the AI Mode ads post (2026-10-28); Microsoft Advertising blog (2025-07, 2026-04, 2026-08); Amazon Ads agentic shopping news (2026-06-11) and prompts GA (2026-03-10); Anthropic "Claude is a space to think" (2026-02-04).

## How to test

- `pnpm skills:check`
- `pnpm skills:eval -- --offline`: 1077 of 1077 cases, routing 496 of 496 (100 percent).

Checks run locally: `pnpm skills:build`, `pnpm skills:check`, the full offline skill eval, skills package tests (74 of 74), core skill tests (56 of 56), Biome on the edited files, and a ranking probe of 29 asks on `main` and this branch (no ask changes skill). Full `pnpm check` not run locally.

No screens change.

## Review

One read-only Codex review (gpt-6.2-sol, medium). All five findings were checked against the code or docs and fixed: Performance Max needs `network_options.asset_group`; the visibility offer promised an outcome and implied Meta AI tracking; broad match wording; Microsoft's two recommendations and Spanish markets; Amazon prompts are Sponsored Products and Brands only.

## Follow-ups

- Connector card: AI Max for Search on Google and Microsoft, and Performance Max on Microsoft, so owners can use the routes the networks recommend for AI answers.
- Routing on `main` and here: "show our ads in google ai overviews", "advertise on perplexity" and "advertise in gemini" rank `ai-visibility` first; "how do we show up in copilot" ranks `follow-up`. Not changed here, because the fix needs routing words, which D1036 limits.

## Spec questions

- `plan/research/` covers only organic AI visibility, nothing on paid ads in AI answers, and still says "Rufus" (Amazon now calls it "Alexa for Shopping"). Should the plan get a short research note?

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799511420&installation_model_id=444514&pr_number=690&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F690&variant=show_it_working&signature=fc5eda07a359450be3d714dfa9c6447326c5f9c8259659b6ccccb3795fc7cd46"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/690?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
