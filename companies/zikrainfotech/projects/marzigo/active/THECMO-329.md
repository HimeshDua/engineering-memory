<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-329",
  "title": "Watch three new owners sign up, on Claude, ChatGPT and Gemini",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-329-new-owner-audit",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-329",
  "claimId": "f8858b9c-b50e-4d0c-9500-376c4ddcb848",
  "startedAt": "2026-12-22T21:30:25.9340447+05:00",
  "updatedAt": "2026-12-23T18:26:18.2910030+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Observation and audit only: first-time owner agents walk sign-up and connect. No product code changes; PR 838, PR 599 and earlier onboarding records changed code.",
  "changeRequest": {
    "provider": "github",
    "id": "852",
    "url": "https://github.com/marzigo/marzigo/pull/852",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "docs/thecmo-329-new-owner-audit",
    "title": "THECMO-329: Fix where new owners got stuck in setup",
    "updatedAt": "2026-12-23T13:21:17Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-329: Watch three new owners sign up, on Claude, ChatGPT and Gemini

## Summary
<!-- engineering-memory:summary:start -->
New owners get clearer setup steps for ChatGPT, Gemini and Claude, an approve page that shows the monthly limit, a choice of four first jobs, and a useful next step when they skip the AI. Based on an audit where three AI agents played first-time owners. Committed locally, not pushed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ads bring in new owners, and nobody on the team can see where a first-time owner gets stuck during sign-up and connect.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The setup screens were written by people who already know the product: rules that stop an owner (computer only, account type) came last or were missing, one link had two names, and the approve page warned without saying what to do.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Himesh asked for simulated owners (three Opus 5.6 agents, high effort) with no real AI app connected; a local stand-in finished the approve step.
- The ticket stays open: its done-when asks for one real person per app, a time for each, and the ChatGPT plan that works.
- Blocks caused by the test copy (no supplier keys, headless clipboard, stand-in app) are listed apart and are not findings.
- Himesh (2026-12-22): fix every audit finding on this ticket, with no separate tickets. This replaces the earlier note that no product code changes.
- Himesh (2026-12-22): the three-agent run counts as the ticket test, so real people are no longer a condition for done.
- D1352 records the choices and revises D1210. It was first numbered D1347, which belongs to the THECMO-333 branch.
- Kept for Himesh to decide: the default monthly limit of 100 USD, and landing page examples that lean on med spas.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. ChatGPT, Gemini and Claude steps say first on a phone that a computer is needed, with an email-me-the-link button.
2. 2. Gemini account rules come before step 1; Stuck? opens with plain help and the developer command comes last; ChatGPT and Gemini steps show small drawings.
3. 3. Approve page shows the monthly limit in dollars and one warning that says when to approve and when to cancel, without repeating the name an app gave itself.
4. 4. First result offers four jobs with the audit picked; skipping the AI leads to connecting accounts and business details.
5. 5. Setup pop-up messages have a background again; the welcome picture is labelled as a made-up candle shop; owners read one name, your Marzigo link.
6. 6. Sign-in page says it is also for sign-up; the guessed business name is split into words and says it is a guess; Context counts the name and website as a start; Google Business Profile is third among accounts.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Findings only, no files changed. Worst first: ChatGPT steps never say a computer is needed (getting-started/ai.tsx shows that note for Claude only); Gemini Stuck? opens with a CLI command and puts the US personal account rule last (lib/clients.ts, ai.tsx).
- Approve page warning Unverified app name does not say what to check; very likely shown to real Gemini owners because Gemini uses dynamic client registration (auth/consent.tsx), not checked live.
- Welcome banner shows a spring facial post under the owner handle on wide screens (getting-started/illustrations.tsx); default 100 USD monthly limit is never shown on the approve page (apps/app/wrangler.jsonc DEFAULT_ORG_CAP_MICRO).
- Getting started pop-up messages have no background: SetupFeedback renders outside .page, where the --gs- tokens are set (getting-started/feedback.tsx, page.module.css).
- Changed after the audit: getting started screens, connect steps shared with the public guides, approve page and its data, sign-in, Context, Connections order, landing words. No database change and no new library.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Walked main d2d5f3dfd locally with three owners: 21, 22 and 24 steps, each with a log and pictures.
- Copy works when the browser allows the clipboard; the pop-up message background computes to transparent in both cases.
- At 390 px wide, the Claude and Gemini steps mention a computer and the ChatGPT steps do not.
- No tests, typecheck or lint were run, because no code changed.
- Typecheck of web, core, app tests and e2e tests passed on the final code; Biome has no errors on the edited files.
- About ten unit test files ran locally before the no-local-tests rule was re-read; they passed after one setup fix and one timeout rerun. They were not rerun on the final commit, so CI must confirm.
- One independent Opus review found 14 items (5 must fix); all 14 are fixed. The fixes themselves had no second review.
- Not checked: the new screens in a browser (width, dark theme, axe), the e2e tests, and the steps inside the real ChatGPT, Gemini and Claude.
- Redesign: web and e2e type checks, lint on changed files, accessibility scan in light and dark at 1340 and 375 px, and button presses in the preview passed. Unit and e2e tests not run; CI runs them after a push.
- Approve page redesign: web and e2e typechecks and lint passed; accessibility scan clean for one, several and known-app states in light and dark at 1340 and 375 px; unit and e2e tests not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T21:30:25.9340447+05:00 — Task claimed.
- 2026-12-22T21:30:26.9710257+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-22T21:35:32.8674686+05:00 — Claimed; test copy of main d2d5f3dfd runs locally with throwaway settings and no supplier keys,Three owner agents briefed (Claude, ChatGPT, Gemini); no real AI app is connected, a local stand-in finishes the approve step
- 2026-12-22T21:56:25.1751524+05:00 — Audit page created, private to Himesh: https://claude.ai/artifact/3pAyQKE3RBzwDhKpjZnX1i
- 2026-12-22T21:56:25.8340527+05:00 — Handoff: 16 proposed tickets are on the page and not created, because the ticket board connector was unavailable; duplicates on the board are not checked. Next: create tickets, then test with three real people.
- 2026-12-22T22:41:30.8477911+05:00 — Fixes started in the worktree (connect steps, approve page, getting started pop-up messages and pictures); nothing committed or pushed yet.
- 2026-12-22T22:54:06.9072669+05:00 — Fixes committed locally in 69252ff62 and da4670f3e; not pushed, no pull request. Next: push and open a draft pull request when Himesh says so, then check the screens on its Preview.
- 2026-12-23T14:51:09.7059370+05:00 — Built a private before and after preview of every setup fix on the real screens (artifact 6xFQVV3GVp7nuEPSmfmFuu); branch still local, waiting for the owner's look
- 2026-12-23T15:33:49.5503650+05:00 — Redesigned the approve page and both first result screens after owner feedback on the preview; commit 6eb9ccaa4 is local, not pushed.,Preview artifact now shows the front page, the guides page, the monthly limit and the front page examples as live screens instead of text.
- 2026-12-23T15:40:22.7575687+05:00 — Approve page rebuilt in the sign-in and invite card look with far less text: one business row, three lines, one warning, two buttons. Owner preference: an animated accordion is the fallback.
- 2026-12-23T16:51:10.2792328+05:00 — Built an accordion version of the approve page as a preview-only trial next to the short version; product code unchanged until the owner picks one.
- 2026-12-23T16:54:28.4060712+05:00 — Parked by the owner: polish the first job card (four job tiles plus the copy message card) further; better now but could be nicer. Start only when the owner says so.
- 2026-12-23T17:28:15.5862065+05:00 — Accordion trial (preview only): known AI app addresses get a calm row, unknown ones a short warning. Real build needs the exact redirect address of each AI app confirmed first.
- 2026-12-23T17:43:33.6809000+05:00 — Polished the first job step: soft tiles, one chat-style message box with both buttons, shorter job lines. Lint, web typecheck and accessibility scan passed; unit and e2e tests not run.
- 2026-12-23T18:03:59.0417343+05:00 — Shortened the front page intro to one sentence that sits on two even lines from 768 px up and three on a phone. Lint passed and line counts checked at six widths; e2e not run.
- 2026-12-23T18:08:43.8798699+05:00 — Reworked the ChatGPT and Gemini connect steps: one action with a small reason, borderless drawings on one edge, questions above answers under Stuck. Lint, web typecheck and accessibility scan passed; unit and e2e tests not run.
- 2026-12-23T18:16:10.0142322+05:00 — Connect steps for ChatGPT and Gemini are a short list; the side panel draws the picked step in the app look, from official labels only (no public screenshot found). Lint, web typecheck and accessibility scan passed; unit and e2e tests not run.
- 2026-12-23T18:26:18.2910030+05:00 — Independent review of the newest commits: no blocker, three important, five minor. Fixed: long app names and addresses can no longer hide where access goes, neutral icon beside the address, outlined Cancel with the warning, truthful access lines, side drawing starts at 1024 px, two outdated unit tests. Lint, web typecheck and accessibility scan passed; unit and e2e tests left to CI.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

Setting up Marzigo is easier for a first-time owner.

- **On a phone:** ChatGPT, Gemini and Claude take a new link only on a computer. The step now says so first and offers "Email me the link".
- **Connect steps:** a short list with one step open, and a drawing of that step's screen beside it. "Stuck?" starts with plain help.
- **One name:** "your Marzigo link" everywhere. "Connector link" is gone.
- **First result:** four jobs to pick from, with the site audit picked.
- **Skipping the AI step:** one "Connect your AI" card leads the page.
- **Approve page:** short and calm, with one clear warning for an app Marzigo could not check. It shows the monthly limit in dollars.
- **Front page:** the intro is two lines on a computer.

## Why

Three AI agents played first-time owners (ChatGPT, Gemini and Claude). These are the places where they got stuck. No real people were watched. Decision: D1352, which revises D1210 and D1295.

## How to test

1. Sign up with a new account on the Preview and pick ChatGPT, Gemini and Claude in turn.
2. Open the same step at 375 px. The computer line comes first.
3. Pick each of the four first jobs and copy the message.
4. Skip the AI step and check the page that follows.
5. Open the approve page from an app and check the warning and the monthly limit.
6. Repeat in dark mode.

## Checks

- Typecheck and lint passed after merging `main`.
- Unit and e2e tests run in CI. They were not run locally.

## Screenshots

To come from the Preview: light and dark, phone and computer.

## Good to know

- The step pictures are drawings, and a line under each says so. No public page shows the real screens.
- Nobody has walked these words in the real ChatGPT or Gemini yet.
- The approve page has the short version. An accordion version exists only in the design preview.

## Follow-ups

- The $100.00 default monthly limit is an owner call.
- Landing examples lean on med spas.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800623941&installation_model_id=444514&pr_number=852&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F852&variant=prove_it_works&signature=3a4ed9b37ad2d6b55016548b40dede160039439ef1e2fbd594a45df4037165c6"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/852?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
