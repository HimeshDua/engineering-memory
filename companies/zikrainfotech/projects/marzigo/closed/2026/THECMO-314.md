<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-314",
  "title": "Decide if we should build an AI agent that lives on a business's website",
  "status": "superseded",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-314-website-agent-decision",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-314",
  "claimId": "9877152f-4acb-408f-ac26-825499224d22",
  "startedAt": "2026-12-23T18:11:50.9586269+05:00",
  "updatedAt": "2026-12-24T18:17:04.6070695+05:00",
  "completedAt": "2026-12-24T18:17:04.6070695+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Research and one decision file only, no product code. PR 537 is website edits, THECMO-319 is a spend decision, THECMO-329 is a new-owner audit, PR 850 is ads status: none decides on an AI agent for a business website. THECMO-301 (merged) is the AI visibility check this builds on.",
  "changeRequest": {
    "provider": "github",
    "id": "855",
    "url": "https://github.com/marzigo/marzigo/pull/855",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "docs/thecmo-314-website-agent-decision",
    "title": "THECMO-314: Decide not to build a website AI agent now",
    "updatedAt": "2026-12-23T15:59:03Z",
    "mergedAt": null,
    "closedAt": "2026-12-23T15:59:01Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-314: Decide if we should build an AI agent that lives on a business's website

## Summary
<!-- engineering-memory:summary:start -->
Decided not to put an AI agent on Marzigo's own landing page for now; it avoids building something with no proof that it gets Marzigo named more often in AI answers.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Roadmap item 17 asks if Marzigo should build an AI agent that lives on a business's own website and answers visiting AI bots, so the business shows up more in AI answers.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1379 (2026-12-23, decided by Himesh): do not build the website AI agent now. The direction in its place is one public page of owner-approved facts; that build is not approved yet.
- 2026-12-23, Himesh clarified: no AI agent on customers' websites; the agent is for Marzigo's own landing page (goal G5, not built, no plan yet). D1379 stays true and unchanged. The proposal page says both.
- 2026-12-23, Himesh corrected the scope: the question is whether Marzigo needs an AI agent on its own landing page, never customers' websites. The earlier note that he wants one on Marzigo's landing page was a misreading. Recommendation: not now. He has not decided yet. D1379 and PR 855 still answer the customer-website question and need new wording after he decides.
- 2026-12-23, Himesh decided: no AI agent on the Marzigo landing page for now. He closed PR 855 himself, not merged. Its D1379 text is about customer websites and is out of date.
- 2026-12-24, scope corrected from the original chat of 2026-12-11: Ansar asked for a Marzigo feature that answers AI agents visiting a customer's website and helps them recommend that business, like AgentDesk by Unusual. The landing page reading of 2026-12-23 was wrong, so the not now decision needs a new look. Himesh has not confirmed the new reading yet.
- Proposed on 2026-12-24, waiting for the team: build the feature for customer websites, starting with about ten ready-made answer pages that the owner approves. A live question address comes later, when ChatGPT can open one.
- 2026-12-24: Himesh confirmed the feature is for customers' websites and asked for the build. The not now decision no longer stands. Built as answer pages in THECMO-314-BUILD, PR 871, merged 2026-12-24 (merge commit dfba4dd01), not released yet.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- docs/decisions/D1379.md,docs/progress/2026-12-23-docs-thecmo-314-website-agent-decision.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm docs:check passed. No product code changed and no tests were run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T18:11:50.9586269+05:00 — Task claimed.
- 2026-12-23T18:11:54.5838374+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T18:24:32.1899067+05:00 — Recommendation: do not build the agent now; build one owner-approved public facts page, and count Muse requests for /.well-known/poppy.json on 10 sites. Rough agent cost: 0.63 USD per 1,000 questions per site on Haiku 5.5 (estimate).,Look again at a median of 50 Muse requests a month per site for two months, or when OpenAI or Anthropic documents Poppy support. Steering a visitor's AI is prompt injection and is out of scope.,Page: .tmp/explainers/thecmo-314-website-agent.html, uploaded to the Z360 Library folder Reports. D1379 is reserved; write it only after Himesh decides.
- 2026-12-23T19:57:02.8678174+05:00 — Commit fa58ebf4f is on the local branch only, not pushed and no PR: Himesh has not been asked about that. Record stays open until the decision file is on main.
- 2026-12-23T20:24:54.3468261+05:00 — Draft PR 855 opened on Himesh's word (share the PR, do not merge). Himesh shared the study page by link, and the link is in the PR body.
- 2026-12-23T20:34:37.3514864+05:00 — Proposal page for the team made as a private Claude artifact: https://claude.ai/artifact/4ALNdTqesJEdBhZQvA3FkL (source in .tmp/explainers/thecmo-314-proposal).
- 2026-12-23T15:59:01Z — Change request closed without merge.
- 2026-12-23T21:06:36.9234024+05:00 — Audited 24 famous home pages (20 could be checked): 4 show a chat or ask box, 3 load a chat tool with nothing visible, 13 have none, and 9 point visitors to their own AI app. The one software homepage test found had 1.9 percent of visitors reach the chat and fewer demo requests. The decision stays not now.
- 2026-12-23T21:14:08.8944688+05:00 — Corrected the home page audit after a recheck: 2 of 20 show a chat (HubSpot, Intercom), 4 have chat code that was not shown, 14 have none (Ahrefs is a help link), and 10 tell visitors to use their own AI app. The public proposal page now shows these counts.
- 2026-12-23T21:47:22.5799689+05:00 — Himesh pointed out that Marzigo is a Z360 product. Z360 already sells a website chat and runs it on z360.biz, so the proposal page now says do not build one, ask for the z360.biz chat numbers first, then decide on a trial. A second recheck of the famous home pages gives 3 shown, 4 in code only and 13 none.
- 2026-12-24T16:00:29.2619902+05:00 — Tested the AgentDesk idea with real ChatGPT answers: live questions 0 of 4, ready-made pages opened 2 of 2, Vooks answer pages cited 2 of 2. Gemini live questions 0 of 2. Proposal page republished at the same link as the new plan.
- 2026-12-24T16:22:03.2623620+05:00 — Made a clickable mock-up of the finished feature: before and after, the owner chat, the answers page, ChatGPT, and the four week report. Source is .tmp/explainers/thecmo-314-look. No product code.
- 2026-12-24T17:13:49.5554040+05:00 — Checked how answer pages reach a website: normal HTML pages plus a footer link, not a .md file alone. GitHub sites have the draft, preview and publish path in code (not run); Shopify and WordPress page creation is untested; Wix, Webflow and closed builders need new work or the owner.
- 2026-12-24T18:17:04.6070695+05:00 — Task closed as superseded: Replaced by THECMO-314-BUILD: answer pages on customers' websites, merged in PR 871
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Logs the answer to THECMO-314: Marzigo does not build an AI agent for customer websites now.

**Study page:** https://marzigo.com/s/fwrmfutmuftpzacjvroojkkc74

## What changed
- `docs/decisions/D1379.md`: the decision, why, the estimated cost, and when to look again.
- `docs/progress/2026-12-23-docs-thecmo-314-website-agent-decision.md`: the progress note.

No product code changed.

## Why
- AI apps find a business through web search. We found no proof that an agent on a business's site gets it named more often.
- The estimated running cost is low: about $0.63 a month per website at 1,000 questions. Building it and keeping it working is the bigger cost.
- Text that steers a visitor's AI is prompt injection, so the idea was judged on giving correct facts only.

## How to test
Read the two files. `pnpm docs:check` passes. A pull request that changes only `docs/` starts no CI.

## Follow-ups (not started)
- A simple public page of owner-approved facts for each business. It needs the owner's yes and its own ticket.
- Count requests from Meta's Muse for `/.well-known/poppy.json` on about 10 sites whose logs we can read.

## Spec questions
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/855?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
