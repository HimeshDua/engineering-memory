<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-314",
  "title": "Decide if we should build an AI agent that lives on a business's website",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-314-website-agent-decision",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-314",
  "claimId": "9877152f-4acb-408f-ac26-825499224d22",
  "startedAt": "2026-12-23T18:11:50.9586269+05:00",
  "updatedAt": "2026-12-23T19:57:02.8678174+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Research and one decision file only, no product code. PR 537 is website edits, THECMO-319 is a spend decision, THECMO-329 is a new-owner audit, PR 850 is ads status: none decides on an AI agent for a business website. THECMO-301 (merged) is the AI visibility check this builds on.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-314: Decide if we should build an AI agent that lives on a business's website

## Summary
<!-- engineering-memory:summary:start -->
Decided not to build an AI agent for customer websites now; it removes the risk of spending weeks on a feature with no proof that it raises AI mentions.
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
