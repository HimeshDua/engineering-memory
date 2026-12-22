<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-329",
  "title": "Watch three new owners sign up, on Claude, ChatGPT and Gemini",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-329-new-owner-audit",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-329",
  "claimId": "f8858b9c-b50e-4d0c-9500-376c4ddcb848",
  "startedAt": "2026-12-22T21:30:25.9340447+05:00",
  "updatedAt": "2026-12-22T22:41:30.8477911+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Observation and audit only: first-time owner agents walk sign-up and connect. No product code changes; PR 838, PR 599 and earlier onboarding records changed code.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-329: Watch three new owners sign up, on Claude, ChatGPT and Gemini

## Summary
<!-- engineering-memory:summary:start -->
Three AI agents acted as first-time owners on Claude, ChatGPT and Gemini and showed where sign-up and connecting an AI app lose people: two of three would have quit before connecting. Fixes for the findings are in progress on this ticket and are not committed yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ads bring in new owners, and nobody on the team can see where a first-time owner gets stuck during sign-up and connect.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Himesh asked for simulated owners (three Opus 5.6 agents, high effort) with no real AI app connected; a local stand-in finished the approve step.
- The ticket stays open: its done-when asks for one real person per app, a time for each, and the ChatGPT plan that works.
- Blocks caused by the test copy (no supplier keys, headless clipboard, stand-in app) are listed apart and are not findings.
- Himesh (2026-12-22): fix every audit finding on this ticket, with no separate tickets. This replaces the earlier note that no product code changes.
- Himesh (2026-12-22): the three-agent run counts as the ticket test, so real people are no longer a condition for done.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Findings only, no files changed. Worst first: ChatGPT steps never say a computer is needed (getting-started/ai.tsx shows that note for Claude only); Gemini Stuck? opens with a CLI command and puts the US personal account rule last (lib/clients.ts, ai.tsx).
- Approve page warning Unverified app name does not say what to check; very likely shown to real Gemini owners because Gemini uses dynamic client registration (auth/consent.tsx), not checked live.
- Welcome banner shows a spring facial post under the owner handle on wide screens (getting-started/illustrations.tsx); default 100 USD monthly limit is never shown on the approve page (apps/app/wrangler.jsonc DEFAULT_ORG_CAP_MICRO).
- Getting started pop-up messages have no background: SetupFeedback renders outside .page, where the --gs- tokens are set (getting-started/feedback.tsx, page.module.css).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Walked main d2d5f3dfd locally with three owners: 21, 22 and 24 steps, each with a log and pictures.
- Copy works when the browser allows the clipboard; the pop-up message background computes to transparent in both cases.
- At 390 px wide, the Claude and Gemini steps mention a computer and the ChatGPT steps do not.
- No tests, typecheck or lint were run, because no code changed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T21:30:25.9340447+05:00 — Task claimed.
- 2026-12-22T21:30:26.9710257+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-22T21:35:32.8674686+05:00 — Claimed; test copy of main d2d5f3dfd runs locally with throwaway settings and no supplier keys,Three owner agents briefed (Claude, ChatGPT, Gemini); no real AI app is connected, a local stand-in finishes the approve step
- 2026-12-22T21:56:25.1751524+05:00 — Audit page created, private to Himesh: https://claude.ai/artifact/3pAyQKE3RBzwDhKpjZnX1i
- 2026-12-22T21:56:25.8340527+05:00 — Handoff: 16 proposed tickets are on the page and not created, because the ticket board connector was unavailable; duplicates on the board are not checked. Next: create tickets, then test with three real people.
- 2026-12-22T22:41:30.8477911+05:00 — Fixes started in the worktree (connect steps, approve page, getting started pop-up messages and pictures); nothing committed or pushed yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
