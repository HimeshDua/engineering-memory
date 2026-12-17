<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-273",
  "title": "Make the first business setup flow short and clear",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-273-setup-flow",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/setup-flow",
  "claimId": "3ad811b7-cabc-4423-b189-8b2ec917a403",
  "startedAt": "2026-12-17T14:18:25.3462083+05:00",
  "updatedAt": "2026-12-17T11:57:03Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword and branch-name hits; no open PR or active task changes the getting-started flow, funnel tracking or connect-your-AI step",
  "changeRequest": {
    "provider": "github",
    "id": "781",
    "url": "https://github.com/marzigo/marzigo/pull/781",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-273-setup-flow",
    "title": "THECMO-273: Make the first business setup flow short and clear",
    "updatedAt": "2026-12-17T11:57:03Z",
    "mergedAt": null,
    "closedAt": null
  }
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
## Why

A new business takes too many steps before its first useful result. Connecting the AI is the hardest step and the most likely place to give up. There are no drop-off numbers, the "About 2 minutes" estimate is wrong, and the sign-up card could show a $0.00 wallet while the $5 credit was on its way.

Review artifact (approved): https://claude.ai/artifact/NK4FeMqvyjuEo1A8oe66nS

## What changed

**Sign-up "Your business"**
- Asks for the town or area and one main goal, shown as four goal tiles with "Not sure yet" under them. Both are saved into the business context the AI reads ("Area served", "Main goal right now"), only into empty sections.
- The preview wallet row shows the real sign-up credit state. No more "$0.00" while the credit is on its way.
- "You are in" says "About 3 minutes" for Connect your AI.

**Getting started: two steps, not four**
- Step 1, Connect your AI: one question ("Which AI do you use?"), then one main action. Claude gets "Add to Claude" (Claude's documented install link, Marzigo filled in). ChatGPT and Gemini get "Copy link and open". The page notices the connection within 5 s, then offers the recommended skill step with the reason.
- Step 2, Your first result: the audit line with Copy and "Copy and open <app>". While the audit runs, the accounts, website and credits rows fill the wait. When the audit lands, "Your audit is ready" with "Open your audit", which grows the banner to full screen and opens the audit in the Library.
- "More to ask" is removed.

**After setup**
- Once this person's own AI is connected and the audit is saved, Getting started leaves the sidebar and the command menu, and home opens Activity. The decision is made on entry, so nobody is moved off the page mid-visit. An invited teammate with no AI of their own still gets Getting started.
- Settings, Your profile has "Your AI apps" with the connected apps and "Set up another AI" (`/?setup=ai`), which opens Getting started with "Back to Settings".
- Links that meant Getting started (automations, Activity work, error pages) now go to the right place.

**Drop-off tracking (D1204)**
- Nine PostHog setup events from `trackSetup`. Properties are an allow-list: ids, yes or no, and whole numbers only. No free text and no URLs.

**Small fixes**
- `growIntoApp` starts from the element's own corner radius.
- The welcome line no longer ends with two periods when the business name ends with one.
- Local runs only: the sign-in code toast has "Use code", which fills the code field.

Decisions: D1203 (the flow), D1204 (the funnel). Release note: `changes/feat-thecmo-273-setup-flow.md`.

## How to test

1. `pnpm build && pnpm dev`, open http://localhost:8787/app/sign-in, sign in with an `e2e+` address. Use "Use code" in the toast.
2. Name your business: fill the town, pick a goal tile, continue. Check Context shows "Area served" and "Main goal right now".
3. Connect your AI: pick Claude, check "Add to Claude" opens Claude's add connector dialog with Marzigo filled in.
4. A full run to "Your audit is ready" needs a real AI connection (not possible on localhost). `tests/home/home.e2e.ts` drives it with an API key and a saved audit.

## Checks run

- Web typecheck and tests typecheck: pass. apps/app typecheck: pass.
- Web unit tests: 823 passed. apps/app checklist and sign-up credit tests: 21 passed.
- Local e2e, one area at a time with the local sign-in limit cleared between areas: home 6, onboarding 5, shell 54, account 25, auth 24, all passed.
- Browser: the grow keeps its fill, starts at the banner's 18 px corners, fills the window and lands on the audit. Goal tiles match the artifact at 1280 px and 375 px.
- Two Opus reviews and a browser UX walk; all findings fixed.

Not checked: a real Claude, ChatGPT or Gemini connection, and production.

## Follow-ups

- "Welcome" breaks mid-word in the Getting started banner at about 800 px wide (already on main).
- The banner's example post is a spring facial for every business (already on main).
- "Your setup: Your AI, Not yet" shows when the AI connected only through an API key.
- Staff view shows Getting started for a finished business, because the staff viewer has no AI of their own.
- Copilot steps mix three products; ChatGPT plan and Developer mode wording (D1167); "Sign up for free" lands on a page headed "Sign in"; the 6 digit code does not submit on its own; Context says "0 of 8 sections filled"; Claude skill path wording; server-side grant events.

## Spec questions

- D809 kept Connect your AI as a step card; this PR keeps it first and cuts the other cards. D1203 records the change.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800100623&installation_model_id=444514&pr_number=781&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F781&variant=show_it_working&signature=e758f1012c771b1d34698e9ebccfce7e6c1b90133269a60bcf102108e85a5e53"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/781?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
