<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CHATGPT-ANY-PLAN",
  "title": "Stop saying ChatGPT needs a Business, Enterprise or Edu plan",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/chatgpt-any-plan",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-first-run",
  "claimId": "1c41e66c-4622-4fb9-ba9e-fc8c0ae88481",
  "startedAt": "2026-12-15T00:47:32.6101777+05:00",
  "updatedAt": "2026-12-14T20:43:45Z",
  "completedAt": "2026-12-14T20:43:45Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged LAUNCH-FIRST-RUN-CHATGPT (D1139): removes the ChatGPT plan line it added; other historical tasks are done",
  "changeRequest": {
    "provider": "github",
    "id": "750",
    "url": "https://github.com/marzigo/marzigo/pull/750",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/chatgpt-any-plan",
    "title": "ChatGPT: stop listing the plans that can add Marzigo",
    "updatedAt": "2026-12-14T20:43:47Z",
    "mergedAt": "2026-12-14T20:43:45Z",
    "closedAt": "2026-12-14T20:43:45Z"
  }
}
engineering-memory:metadata:end -->

# CHATGPT-ANY-PLAN: Stop saying ChatGPT needs a Business, Enterprise or Edu plan

## Summary
<!-- engineering-memory:summary:start -->
The site and Getting started no longer say only ChatGPT Business, Enterprise and Edu can add Marzigo, so founders on other plans are not turned away.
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
1. Removed CHATGPT_PLAN_LINE and CHATGPT_PLANS from clients.ts and the home hero, FAQ, home steps, med spa jobs and home description,ChatGPT note and Getting started limit keep only the workspace admin rule; tests and two landing e2e checks updated; release note added
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome clean on 7 files; apps/web vitest connect-guides and getting-started 40 passed; web tsc 0 errors; tests tsc 0 errors; astro check 0 errors; not run: e2e, pnpm check
- PR 750 all checks passed on cd9b653d4 (check job, Preview, MCP Inspector, e2e incl. landing); merged main again for PR 751 (docs only, disjoint files) at bc1768032
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T00:47:32.6101777+05:00 — Task claimed.
- 2026-12-15T00:47:33.2221646+05:00 — Serves goal G1: Improve the landing page
- 2026-12-15T00:47:48.8927595+05:00 — Task rebound: Reused the merged launch-first-run worktree, which already has packages, instead of a new one
- 2026-12-15T01:03:34.0746157+05:00 — Draft PR 750 check job passed on d6ba4fffc; marked ready, so Preview, MCP Inspector and the landing e2e run next; not merged
- 2026-12-15T01:06:43.3527663+05:00 — Auto-fix conflict: merged main (PR 749, docs only) at cd9b653d4 and pushed
- 2026-12-15T01:31:29.6229441+05:00 — Himesh asked to merge PR 750; merged with a merge commit after the check job passed on bc1768032
- 2026-12-14T20:43:45Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **The site stops saying which ChatGPT plans can add Marzigo.** The home hero, the FAQ, the home "how it works" step, the med spa jobs header and the home page description no longer carry the plan line from D1139 ("ChatGPT can add Marzigo on its Business, Enterprise and Edu plans. On another plan, start with Claude..."). The description now reads "Meet Zeke, the marketing buddy for Claude and ChatGPT." (D1167)
- **ChatGPT's connect note keeps only the workspace rule.** The public ChatGPT guide and Getting started say: in a work or school workspace, an admin or owner adds Marzigo first. Claude's note that its Free plan allows one custom connector is unchanged.

Why: accounts on other ChatGPT plans add Marzigo, so the line turned away founders who can use ChatGPT. OpenAI's help page (read 2026-12-14) still lists only Business, Enterprise and Edu; D1167 records why the site no longer follows it.

No price change. No migration. Release note: `changes/fix-chatgpt-any-plan.md`.

## How to test

1. Open the home page: the hero line ends at "from the AI you already use." with no plan sentence.
2. Open the FAQ "Which AI apps work with Marzigo?": no ChatGPT plan sentence.
3. Open `/guides/chatgpt` and Getting started with ChatGPT picked: the note names only the work or school workspace rule.

## Checks run

- apps/web vitest `connect-guides.test.ts` and `getting-started.test.tsx`: 40 passed (the D1139 tests now check the line is gone).
- `tsc` for apps/web and tests: 0 errors. `astro check` for apps/www: 0 errors. Biome clean on the changed files.
- Not run: e2e (`tests/landing/landing.e2e.ts` and `guides.e2e.ts` now expect no plan line), `pnpm check`.

## Follow-ups

- If OpenAI's help page later names more plans, the guide's help link already points there.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/750?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
