<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-FIRST-RUN-CHATGPT",
  "title": "First run routing, ChatGPT plans and honest landing copy",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/first-run-chatgpt",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-first-run",
  "claimId": "0f708d1c-3327-4927-9a8b-0dd78d7f1b2d",
  "startedAt": "2026-12-14T18:07:48.3331561+05:00",
  "updatedAt": "2026-12-14T18:10:54Z",
  "completedAt": "2026-12-14T18:10:54Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix for one area; files kept apart from open PRs 720 to 725 and the other launch branches",
  "changeRequest": {
    "provider": "github",
    "id": "735",
    "url": "https://github.com/marzigo/marzigo/pull/735",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "launch/first-run-chatgpt",
    "title": "Launch first run: honest ChatGPT plans, broad asks start setup, one first line",
    "updatedAt": "2026-12-14T18:10:56Z",
    "mergedAt": "2026-12-14T18:10:54Z",
    "closedAt": "2026-12-14T18:10:54Z"
  }
}
engineering-memory:metadata:end -->

# LAUNCH-FIRST-RUN-CHATGPT: First run routing, ChatGPT plans and honest landing copy

## Summary
<!-- engineering-memory:summary:start -->
A new founder sees which ChatGPT plans can add Marzigo and is pointed to Claude Free otherwise, a broad first ask starts setup instead of ads, and a business with no website is no longer told to connect one.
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
- D1136: goals naming 3+ marketing jobs route to setup (empty business) or the router; platform names and the verb review name no job,D1137: no website_connection when no website on record and GitHub not started,D1138: one first line, Run my Marzigo marketing audit, with the @ step for ChatGPT and Gemini,D1139: ChatGPT plan line from clients.ts on landing, meta and FAQ; skills never tell users to switch apps
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Account e2e expected the old Gemini limit line; matched it to the text that names Gemini history (stale on main since f1ea0a851)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Worker: core start 23, start-brief 25, web getting-started 29, connect-guides 10, skills 74, astro check 0 errors, tsc and biome clean,Lead review: fixed two routing false positives (platform names, verb review), start.test 24 of 24; e2e landing pins edited but not run
- Opus high rereview: P1 broad-ask rule ran before ranking (campaign and repurpose asks lost), P2 website hint hid with a saved platform, P3 Gemini CLI got @ step; all fixed; start 26, start-brief 26, getting-started 30, skills 80, evals 17 and 28
- Merged main (docs only) at b59b0d4e0; skills index unchanged, contracts no drift; check job passed on b59b0d4e0,Onboarding save-a-website e2e fails on main too (PR 719); left as a follow-up
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T18:07:48.3331561+05:00 — Task claimed.
- 2026-12-14T18:07:49.0629616+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-14T18:23:44.7461244+05:00 — Commits c1cfefd3a, 282f2d2e9, 34465a436, 1b5bfde63 on launch/first-run-chatgpt; not pushed
- 2026-12-14T23:10:49.4367024+05:00 — Himesh asked to merge all six launch PRs one by one; 735 merged second with a merge commit
- 2026-12-14T18:10:54Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **ChatGPT is named honestly.** The landing hero, setup steps, FAQ and meta description name the ChatGPT plans OpenAI lists for custom connectors (Business, Enterprise and Edu) and send anyone else to Claude, whose Free plan allows one custom connector. One line in `apps/web/src/lib/clients.ts` feeds the app and the site. (D1139)
- **The website promise is plain.** The landing says Marzigo changes pages on a website already on GitHub. A new FAQ, "Do I need a website?", says the rest works without one. (D1139)
- **A broad first ask starts the setup.** A goal that names 3 or more marketing jobs (website, posts, ads, listing, email, reviews) opens `marzigo-setup` for a new business, or the router for a known one. A plain ads ask still opens ads, and a campaign, repurpose, content calendar or marketing plan ask stays on that skill, since it spans channels by design. Platform names and the verb "review" count as no extra job. (D1136)
- **No website, no "connect your website".** A business with no website on record, no saved website platform and nothing started on GitHub is not told to connect one. (D1137)
- **One first sentence.** Every app's last step and the done screen say "Run my Marzigo marketing audit." ChatGPT and Gemini say to type @ and pick Marzigo first; a Gemini CLI grant does not. (D1138)
- **No "switch to Claude".** When a save is blocked, the site audit and setup skills show the audit in chat and never tell the owner to change apps. (D1139)

No price change. No migration.

## How to test

1. Landing on the Preview: the hero lead, setup step 2, the FAQ "Which AI apps work?" and "What if I do not use an AI app yet?".
2. `marzigo_start` for an empty business with the goal "Get our website, Instagram posts, Meta ads and Google listing going": `next_step` is `marzigo-setup`. With "launch a Meta ad" it is `marzigo-ads-launch`.
3. Getting started with ChatGPT chosen: the audit line says to type @ and pick Marzigo, then paste.

## Screens changed

- Landing: hero lead, setup steps 2 and 3, FAQ, meta description; the med spa jobs header.
- Getting started: client steps and the done screen's audit line.

Screenshots: to add from the Preview.

## Checks run

- core `start.test.ts` 26 (broad ask, campaign and repurpose asks, two false positives), `start-brief.test.ts` 26.
- web `getting-started.test.tsx` 30, `connect-guides.test.ts` 10; skills 80 after merging main; website evals 17, setup evals 28; `astro check` 0 errors; `tsc` and Biome clean.
- Not run: e2e (`tests/landing/landing.e2e.ts` pins updated; CI runs them), `pnpm check`.

## Review

Opus 5.5 high reviewed the branch. Fixed: the broad-ask rule ran before ranking, so a campaign or repurpose ask lost its skill (P1); the website hint hid for an owner who saved a platform with no address (P2); a Gemini CLI grant got the @ step (P3). Then merged main.

## Follow-ups and questions

- The broad-ask bar is 3 jobs. "Set up my website and ads" (2 jobs) still follows the ranking.
- The "Your business" details prompt still starts "Let's onboard." It hands over answers and is not the first ask.
- The med spa FAQ names ChatGPT without the plans; its jobs header on the same page states them.

<!-- engineering-memory:change-description:end -->
