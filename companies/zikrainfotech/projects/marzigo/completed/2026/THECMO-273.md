<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-273",
  "title": "Make the first business setup flow short and clear",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-273-setup-flow",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/setup-flow",
  "claimId": "3ad811b7-cabc-4423-b189-8b2ec917a403",
  "startedAt": "2026-12-17T14:18:25.3462083+05:00",
  "updatedAt": "2026-12-17T17:31:56Z",
  "completedAt": "2026-12-17T17:31:56Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword and branch-name hits; no open PR or active task changes the getting-started flow, funnel tracking or connect-your-AI step",
  "changeRequest": {
    "provider": "github",
    "id": "781",
    "url": "https://github.com/marzigo/marzigo/pull/781",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-273-setup-flow",
    "title": "THECMO-273: Make the first business setup flow short and clear",
    "updatedAt": "2026-12-17T17:31:58Z",
    "mergedAt": "2026-12-17T17:31:56Z",
    "closedAt": "2026-12-17T17:31:56Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-273: Make the first business setup flow short and clear

## Summary
<!-- engineering-memory:summary:start -->
New owners sign up with just their email and code, name the business on the You are in card, and reach their first audit in two Getting started steps.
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
- D1211: sign-up asks nothing after the code; optional business name on the You are in card, filled only from a real work-domain guess; website, town and goal move to the first audit chat,D1210 (was D1203, main took that id): two setup steps; ready card shows the audit findings count, fixes count and top fix from new nullable business_audit columns (migration 0099_audit_findings)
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
- Round 2: tsc web/core/app/db/tests pass; vitest web 825, core auth 33, core audit 149, checklist 9, db 140; local e2e auth 23, add-business 8, home 6, onboarding 4, always-on 3, meta-ad-source 2, shell 55 (switcher invite test passes alone; 429 when last in area),Round 2 Opus high review: no P1, 3 P2 and 5 P3, all fixed; browser walk of local sign-up to Getting started
- Connected AIs polish and main merge 8e7b95d44: tsc core, app, web ok; web tests 94 passed; local e2e home 6, account 26 passed; browser check light 1280 and dark 375
- PR 781 CI on ce5aba06e all green: check 14m24s, Preview, MCP Inspector, e2e 11m23s; Deploy to staging and Proof skipped by design
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T14:18:25.3462083+05:00 — Task claimed.
- 2026-12-17T14:18:26.0966125+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T16:28:09.0296319+05:00 — Round 2 built locally on feat/thecmo-273-setup-flow (HEAD ce84ea76e), not pushed; awaiting owner review before draft PR
- 2026-12-17T22:32:16.5909993+05:00 — PR 781 merged into main by Himesh as merge commit 906233ad9 after all checks green
- 2026-12-17T17:31:56Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

A new business takes too many steps before its first useful result. Connecting the AI is the hardest step and the most likely place to give up. Not every business has a website, so sign-up should not ask for one. There are no drop-off numbers, the "About 2 minutes" estimate is wrong, and the sign-up card could show a $0.00 wallet while the $5 credit was on its way.

Review artifact (approved): https://claude.ai/artifact/NK4FeMqvyjuEo1A8oe66nS

## What changed

**Sign-up asks nothing after the code (D1211)**
- The "Your business" screen is gone. The code leads straight to "You are in".
- Row 2 of that card is an optional business name field. It is filled in only when the email domain gives a real guess; a placeholder such as "My business" leaves it empty, with "Optional. Your AI asks for it if you skip this."
- "Connect your AI" (or Enter) saves the name and ends the pending setup in one request. Clearing a suggested name saves "My business", so the AI asks for the real one. A refused name shows under the field and focus returns to it.
- Website, town and goal are no longer asked at sign-up. The first audit asks what the owner wants more of, where people find them and who they compete with.
- Add a business asks only for the name. Someone with no business keeps `?next=` through it, so an AI app's sign-in is not lost.
- One rule tells a placeholder name from a real guess, shared by the server and the web app (`packages/core/src/auth/business-name.ts`).

**Getting started: two steps (D1210)**
- Step 1, Connect your AI: one question ("Which AI do you use?"), then one main action. Claude gets "Add to Claude" (Claude's documented install link, Marzigo filled in). ChatGPT and Gemini get "Copy link and open". The page notices the connection within 5 s.
- Then "Let <app> use Marzigo by itself": no icon, two numbered steps. Claude: download the skill, upload it in Plugins, Add, Upload plugin, with the older Customize menu and the "Create and edit files" setting under "Stuck?". ChatGPT and Gemini: copy the Marzigo brief, paste it in. Every copy shows a toast that says what to do next.
- Step 2, Run your first audit: the audit line with Copy and "Copy and open <app>", and "It asks you 3 quick questions first." While it runs, a calm "Your audit is running". When it is saved, only the ready card is left, with the audit's own findings count, fixes count and top fix, and "Open your audit", which grows the card to full screen into the Library.
- The accounts, website and credits rows are gone from this step. Connections stays in the sidebar, the wallet shows in "Your setup", and tools already return a connect link or top-up link when a task needs one.

**Data**
- Migration `0099_audit_findings`: `business_audit` gains nullable `findings` and `top_fix`, filled by `saveAudit` and returned by the checklist. An older audit shows no number.

**After setup**
- Once this person's own AI is connected and the audit is saved, Getting started leaves the sidebar and the command menu, and home opens Activity. The decision is made on entry, so nobody is moved off the page mid-visit.
- Settings, Your profile has "Your AI apps" with "Set up another AI".
- "Your connected AIs" on Getting started and "Your AI apps" in Settings say "These work in every business you belong to." Connections are per person (D800), so owners saw the same list in every business with no hint why. The list is one ringed card with dividers, a "Connected <date>" line per row and Disconnect on Getting started. An app connected twice gets a note to disconnect the one no longer used (`apps/web/src/lib/ai-apps.ts`). "Main tools" is gone; "Every tool" shows only for a full connection.

**Drop-off tracking (D1204)**
- PostHog setup events from `trackSetup`, now starting with `setup_business_named`. Properties are an allow-list: ids, yes or no, and whole numbers only.

**Small fixes**
- `llms.txt` and the Claude steps name Claude's current Plugins menu.
- Local runs only: the sign-in code toast has "Use code", which fills the code field.

Release note: `changes/feat-thecmo-273-setup-flow.md`.

## How to test

1. `pnpm db:migrate:local && pnpm build && pnpm dev`, open http://localhost:8787/app/sign-in, sign in with an `e2e+` address and use "Use code" in the toast.
2. "You are in" shows the name guessed from the email domain. Change it, press Enter, and check the business switcher shows the new name.
3. Connect your AI: pick Claude, check "Add to Claude" opens Claude's add connector dialog with Marzigo filled in.
4. A full run to the ready card needs a real AI connection (not possible on localhost). `tests/home/home.e2e.ts` drives it with an API key and a saved audit.

## Checks run

- Typecheck: web, core, app, db and tests pass.
- Unit tests: web 825, core auth 33, core audit 149, checklist 9, db 140, all passed.
- Biome: no errors on the changed files.
- Local e2e, one area at a time with the local sign-in limit cleared between areas: auth 23, add-business 8, home 6, onboarding 4, connector always-on 3, landing meta-ad-source 2, shell 55, all passed.
- Browser: signed up locally, the code went straight to "You are in" with the domain guess, a typed name was saved and shown in the switcher, and the grow landed on Getting started.
- Opus review of this round: no blockers; all 8 findings fixed.
- After the connected AIs change and the merge of main: typecheck core, app and web pass; web tests for getting started, auth and settings 94 passed; local e2e home 6 and account 26 passed; browser check of both lists with three sample connections at 1280 px light and 375 px dark, no sideways scroll.

Not checked: a real Claude, ChatGPT or Gemini connection, and production.

## Follow-ups

- The audit skill's questions: add "where do people find you today" and the area served, since sign-up no longer asks.
- The banner art shows Claude even when ChatGPT or Gemini is picked.
- The banner's example post is a spring facial for every business (already on main).
- "Welcome" breaks mid-word at about 800 px wide (already on main).
- "Your setup: Your AI, Not yet" shows when the AI connected only through an API key.
- A "last used" date per AI connection, so an owner can tell two rows of the same app apart. Needs server work.

## Spec questions

- D809 kept Connect your AI as a step card; this PR keeps it first and cuts the other cards. D1210 records the change.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/781?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
