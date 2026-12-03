<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187",
  "title": "Verify common Zernio connectors and action tools; browser connect step for browser-capable AI apps",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "connections/browser-connect",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/browser-connect",
  "claimId": "34af12f9-40c9-4a89-9142-4028c86ebcc8",
  "startedAt": "2026-12-03T15:01:04.4521291+05:00",
  "updatedAt": "2026-12-03T15:55:41.4488857+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 562, 558, 537, 559, 569 cover website, GitHub and host-helper work; this task changes the Zernio account connect reply for browser-capable AI apps",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-187: Verify common Zernio connectors and action tools; browser connect step for browser-capable AI apps

## Summary
<!-- engineering-memory:summary:start -->
An AI using Marzigo no longer promises to change an Instagram or other social profile it cannot change; it says who applies each field and offers the browser only when it has one.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
In Claude Code, "i want to update my instagram" routed to marzigo-social-profiles, which asked "Apply these changes?"; the person said yes, nothing changed, and the AI saved a false memory that the bio was updated.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The skill ran a preview and yes flow as if Marzigo applied profile changes; Zernio has no operation that edits Instagram, LinkedIn, X, TikTok, YouTube, Pinterest or Threads profiles, only Facebook Page info.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The AI decides browser use from its own tools; app names were dropped as a signal (Claude Code has a browser only with Chrome on, Cursor has one built in).
- Server instructions untouched: they sit at 1,999 of 2,000 characters; the bio ask always routes to marzigo-social-profiles.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. marzigo-social-profiles 1.1.0: capability table per network, Facebook Page info through zernio.run, "Is this text ready?" for other fields, browser offer only with a browser tool, no saved change until seen.
2. 2. Zernio connect and reconnect refusals on MCP carry browser_connect with the same tool check; missing Shopify permissions excluded.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-social-profiles (SKILL.md, evals)
- packages/core/src/tools/browser-connect.ts and failed() in call.ts
- docs/decisions.md D873, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core browser-connect and gates tests: 57 pass
- skills:eval all areas: 989 of 989 cases, routing 475 of 475
- tsc core and biome on edited files clean
- Codex review (gpt-6.1-sol medium): 2 real findings (Shopify permission refusal, GBP name and address), both fixed with tests
- apps/app 36 connect test files: 1463 pass, 1 timing failure in ads-insight D746 under load; passes alone on main and twice on this branch
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T15:01:04.4521291+05:00 — Task claimed.
- 2026-12-03T15:55:41.4488857+05:00 — Committed 37744042 on connections/browser-connect; not pushed, waiting for the owner on push and PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
