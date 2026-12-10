<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-218",
  "title": "Address tools and skills of Marzigo so each connector is used with its full capability",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/thecmo-218-chatgpt-ads",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-218-chatgpt-ads",
  "claimId": "2029119f-2e17-4e53-84c1-ad1f6e096969",
  "startedAt": "2026-12-10T15:50:43.4667396+05:00",
  "updatedAt": "2026-12-10T12:24:12Z",
  "completedAt": "2026-12-10T12:24:12Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Skill text and evals for ChatGPT ads routing. THECMO-205 is Zernio billing research, THECMO-219 is activity log accuracy; no shared files.",
  "changeRequest": {
    "provider": "github",
    "id": "682",
    "url": "https://github.com/marzigo/marzigo/pull/682",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "skills/thecmo-218-chatgpt-ads",
    "title": "THECMO-218: Route ChatGPT ads asks to the ads skills",
    "updatedAt": "2026-12-10T12:24:13Z",
    "mergedAt": "2026-12-10T12:24:12Z",
    "closedAt": "2026-12-10T12:24:12Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-218: Address tools and skills of Marzigo so each connector is used with its full capability

## Summary
<!-- engineering-memory:summary:start -->
Owners asking for ChatGPT ads now reach the existing ads skills, which plan them from the questions people ask AI.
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
- ChatGPT ads fold into existing ads skills (option A); no separate skill, not under ai-visibility.,Two tickets: skill layer here; connector layer (context hints, audiences, new bid types before 2027-01-01) is a separate card.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review (2x gpt-6-astra xhigh): when_to_use "chatgpt"/"openai" moved 5 owner asks to wrong skills (word-level ranking); routing text restored to main plus "advertise", evals pin the asks.,Content: OpenAI job/home listing ban, attribution defaults, ads.draft covers OpenAI, OpenAI rename and bid edits, max bid end 2027-01-01.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-ads-launch, marzigo-ad-creative, marzigo-ads-review (SKILL.md, evals); generated skill index and map; docs/decisions.md D1036; docs/progress.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm skills:build and skills:check pass; skills vitest 74/74; core skill tests 68/68.,pnpm skills:eval --offline: 1070/1070 cases, routing 490/490.
- After fixes: skills:eval --offline 1076/1076, routing 496/496; skills vitest 74/74; core skill tests 68/68; 23-ask probe main vs branch, only advertise asks changed (to ads-launch).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T15:50:43.4667396+05:00 — Task claimed.
- 2026-12-10T15:57:03.3197744+05:00 — Skill layer for ChatGPT ads committed locally on skills/thecmo-218-chatgpt-ads (a09b42ab0, 93630cdb3, D1036). Codex gpt-6.1-sol medium review: no findings. Not pushed; wider tool coverage and new skills still open.
- 2026-12-10T17:11:39.8171505+05:00 — Merging PR 682 on a green check job per Himesh. Remaining THECMO-218 scope (52 unused vendor tools, new skills) goes in a new task when it starts.
- 2026-12-10T12:24:12Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Owners who want ads in ChatGPT reach `ads-launch`, and it plans ChatGPT ads the way OpenAI matches them: by the question in the chat. No existing owner ask changes skill.

- `ads-launch`: a new "Ads in ChatGPT" section. Take the questions from the AI visibility prompts and report (`seo.ai_prompts`, `seo.ai_report`, both free reads), write one ad per question type, use a landing page that answers the same question, follow OpenAI's ad rules (including no ads for one job or home listing), and say plainly what Marzigo cannot set yet (context hints, customer lists, target cost bidding). The OpenAI row lists those as not through Marzigo and notes that max bids end on 2027-01-01. Routing: "advertise" in `when_to_use`, "OpenAI (ChatGPT)" in the description.
- `ad-creative`: the ChatGPT limits row notes the reader is mid-question; `ads.draft` covers OpenAI too.
- `ads-review`: ChatGPT attribution windows are defaults the owner can change, and the last two days of sales are unfinished. OpenAI edits listed correctly (pause, budget, ad group rename, max bid with the confirm tap).
- Evals: route cases pin the ChatGPT and OpenAI ad asks to their skills, and two AI visibility asks ("check our chatgpt presence", "why is chatgpt not recommending us") to `ai-visibility`. A content case covers the new section.
- D1036 logs the choice: no separate ChatGPT ads skill, and platform names stay out of the ads skills' `when_to_use`.

Source for the ChatGPT facts: OpenAI's ads help, developer docs and ad policies, read 2026-12-10 (help.openai.com/en/articles/20001207-ads-in-chatgpt-the-basics, developers.openai.com/ads, openai.com/policies/ad-policies).

## How to test

- `pnpm skills:check`
- `pnpm skills:eval -- --offline`: 1076 of 1076 cases, routing 496 of 496 (100 percent, bar 90).

Checks run locally after the review fixes: `pnpm skills:build`, `pnpm skills:check`, Biome on the edited skills, the full offline skill eval, skills package tests (74 of 74), core skill tests (`skills`, `skill-parts`, `skills-launcher`: 68 of 68), and a ranking probe of 23 owner asks on `main` and this branch. Full `pnpm check` not run locally.

No screens change.

## Review fixes

Two read-only review passes (Codex gpt-6-astra, xhigh: routing and eval score; content and product rules). Every finding was reproduced before fixing.

- P1: "check our chatgpt presence" and "why is chatgpt not recommending us" moved from `ai-visibility` to `ads-audit`. Cause: skills rank word by word, so "chatgpt" in the ads skills' `when_to_use` scored on any ask with that word. Fix: routing text back to `main`'s, plus "advertise" on `ads-launch`; evals pin both asks.
- P2: "launch an openai ad" and "run an openai ad" moved to `ad-creative`, "audit my openai ads results" to `ads-review`. Same cause and fix; evals pin all three.
- P2: OpenAI bans ads for one specific job or home listing; the brief's special ad category line now points to the ChatGPT rules.
- P2: attribution text said 30 days as fixed and one day of delay; now defaults the owner can change, two days unfinished.
- P3 (already on `main`): `ads.draft` covers OpenAI in `ads-launch` and `ad-creative`; `ads-review` listed OpenAI edits as pause and budget only.
- P3: removed an unproven line about home pages matching fewer chats; added the 2027-01-01 max bid end.

Probe after the fixes: of 23 asks, the only ones that change skill are "advertise on chatgpt", "advertise our bakery on chatgpt", "advertise on google" and "advertise our sale on facebook", which now reach `ads-launch` (before: `ai-visibility`, `reviews` or `store-digest`).

## Follow-ups

- Connector card (separate ticket): let `ads.create`, `ads.edit` and `ads.draft` take OpenAI context hints, the new bid strategies and customer lists. OpenAI deprecates `max_bid_micros` on 2027-01-01, which the ChatGPT bid edit (D836) uses.
- THECMO-218 continues: 52 of 174 vendor-backed catalog tools are in no skill's `tools` line (Plunk sending and domain, Composio apps, Workspace and Slack, `leads.*`, several site tools).
- Routing: "get chatgpt to recommend Larkspur Wellness Clinic" ranks `marzigo-hc-playbook` first on `main` and here. A gap for clinic owners asking about AI recommendations; not changed here.

## Spec questions

- D74, ADS-11 and `plan/research/12-zernio/` say ChatGPT ads are US only with country targeting only. OpenAI's docs now list 89 countries plus context hints and customer-list audiences. Should the plan be updated?

<!-- engineering-memory:change-description:end -->
