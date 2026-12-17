<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-273",
  "title": "Make the first business setup flow short and clear",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-273-setup-flow",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/setup-flow",
  "claimId": "3ad811b7-cabc-4423-b189-8b2ec917a403",
  "startedAt": "2026-12-17T14:18:25.3462083+05:00",
  "updatedAt": "2026-12-17T16:28:09.0296319+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword and branch-name hits; no open PR or active task changes the getting-started flow, funnel tracking or connect-your-AI step",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-273: Make the first business setup flow short and clear

## Summary
<!-- engineering-memory:summary:start -->
New owners get a two-step setup (Connect your AI, Your first result) with a one-click Add to Claude link, their town and goal saved at sign-up, an honest time, the right wallet amount, and drop-off tracking per step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Connect your AI is a 7 to 9 click menu hunt; Your business saves only the website; sign-up promises About 2 minutes against about 8 screens; the sign-up preview and a failed credit read can show $0.00 while the $5 credit is pending; PostHog has no step funnel.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Claude uses its documented prefilled install link (claude.ai/customize/connectors?modal=add-custom-connector); ChatGPT and Gemini get copy-and-open of their connector pages,Getting started becomes two linear steps; accounts, credits and website move to a Next list (revisits D809, owner question),Skill or instruction step shows after the grant as Recommended with a why line (keeps D995),Town and goal asked at sign-up, saved to basics and goals context only when empty,Typed client-side PostHog setup events with an allow-list of id, boolean and number properties,Kept the You are in celebration card; time copy About 5 minutes until funnel gives a median
- Result screen does one job: More to ask removed; accounts, website and credits rows show only while the audit runs; ready state is the line plus the banner,Open your audit grows the ready banner full screen with growIntoApp, which now reads the element corner radius, then opens the audit in the Library,Getting started hides from the sidebar and home goes to Activity only when this person has their own AI connected and the audit is saved; decided once on entry; Settings Your AI apps links back through ?setup=ai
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
- Web unit 816 pass; tsc web, app, app test, tests pass; biome clean on changed files,e2e local serial: home, onboarding, auth, account, add-business, always-on, shell, audit-step, first-report all pass (90 tests over two runs; one 429 rate limit retried),Two Opus high code reviews and one browser walk; 25 findings fixed in fix round 1, 6 left as follow-ups
- Round 2: web vitest 823 pass, app checklist and credit tests 21 pass, web and tests tsc pass,Round 2 local e2e serial with rate_limit cleared per area: home 6, onboarding 5, shell 54, account 25, auth 24 all pass,Browser: grow cover keeps the mint fill, starts at 18px radius, reaches full window, lands on the audit; goal tiles match the artifact,Opus high review found 7 defects (1 P1 invisible grow); all fixed and rechecked
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T14:18:25.3462083+05:00 — Task claimed.
- 2026-12-17T14:18:26.0966125+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T16:28:09.0296319+05:00 — Round 2 built locally on feat/thecmo-273-setup-flow (HEAD ce84ea76e), not pushed; awaiting owner review before draft PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
