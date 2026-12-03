<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187",
  "title": "Verify common Zernio connectors and action tools; browser connect step for browser-capable AI apps",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "connections/browser-connect",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/browser-connect",
  "claimId": "34af12f9-40c9-4a89-9142-4028c86ebcc8",
  "startedAt": "2026-12-03T15:01:04.4521291+05:00",
  "updatedAt": "2026-12-03T18:31:03.0303344+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 562, 558, 537, 559, 569 cover website, GitHub and host-helper work; this task changes the Zernio account connect reply for browser-capable AI apps",
  "changeRequest": {
    "provider": "github",
    "id": "571",
    "url": "https://github.com/marzigo/marzigo/pull/571",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "connections/browser-connect",
    "title": "Social profiles: say who applies each field, browser only when the AI has one (D874)",
    "updatedAt": "2026-12-03T12:48:07Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- 2026-12-03T16:01:02.5454382+05:00 — Draft PR 571 opened; decision renumbered D873 to D874 because PR 570 holds D873
- 2026-12-03T17:30:32.1435783+05:00 — Astra gpt-6-astra xhigh, 3 rounds: 4 real findings (two missed connect replies, approval outcomes, invalid_input reconnects, over-wide match on catalog_sync and wrong account_id), all fixed with tests
- 2026-12-03T17:30:40.2012118+05:00 — Merged main twice; main hostOf typecheck failure fixed by PR 572, branch fix now no net change; local lint, typecheck, contracts and tests for PRs 562 and 569 files pass
- 2026-12-03T17:30:46.2827234+05:00 — PR 571 marked ready; nothing merged to main; CI monitor needs owner approval
- 2026-12-03T18:31:03.0303344+05:00 — Task resumed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-187.

## What was wrong

In a staging run in Claude Code, "i want to update my instagram" routed to `marzigo-social-profiles`. The skill asked "Apply these changes?" as if Marzigo could apply them. The person said yes and nothing changed. Then the AI saved "bio and link were updated" with `context.remember`.

Zernio's OpenAPI (checked 2026-12-03) has no operation that changes an Instagram, LinkedIn, X, TikTok, YouTube, Pinterest or Threads name, handle, bio, link, category or image. `PATCH /v1/accounts/{accountId}/facebook-page-info` changes a Facebook Page's about, description, website, phone, emails and hours, and `zernio.run` already allows it behind the yes. `PUT /v1/accounts/{accountId}` sets only Zernio's own label and stays off limits.

## What changed

- `marzigo-social-profiles` 1.1.0:
  - says first who applies each field, in a table per network (Google Business Profile name and address stay with the owner);
  - changes Facebook Page fields through `zernio.run`, following whichever approval the call returns: a token, a `confirm_url` or the app's own prompt;
  - asks "Is this text ready?" for every other field, never "Apply these changes?";
  - offers to apply a field in the person's browser only when the AI's own tools can click and type there, asks once for a missing permission or site grant, and never mentions the browser without such a tool;
  - never types a password, a code or card details;
  - saves a field as changed only after a read or a screenshot shows it;
  - routes "i want to update my instagram" and "update the about text and hours on our facebook page" here.
- A Zernio tool's refusal on the MCP surface gets `browser_connect` (the same tool check, for opening connect_url) and one hint line when both of these hold:
  - connecting fixes it: every `authorization_required`, or an `invalid_input` with reason `needs_reconnect` or `none` (zernio.run, the inbox);
  - its `connect_url` opens Marzigo's Connections pages.

  A Shopify permission on Shopify's own page, `store.catalog_sync` on a store connected as an app, a wrong `account_id`, a paused account, /v1, the web app and timed jobs get no step.
- D874 in `docs/decisions.md`, plus a line in `docs/progress.md`.

The AI decides from its own tools because Marzigo sees only the app's name. The name does not tell us whether a browser tool is on: Claude Code has one only with Chrome on, and Cursor has one built in.

## How to test

- `pnpm test --filter @cmo/core -- test/tools/browser-connect.test.ts test/tools/gates.test.ts`
- `pnpm skills:eval -- social`
- In an AI app connected to Preview, ask "i want to update my instagram". The AI says the owner changes Instagram fields, asks "Is this text ready?", and mentions the browser only when it has a browser tool.

## Checks run (final head)

- Core: `tsc` clean. 166 tests pass across browser-connect, gates, http-host and the site tests. Merged with main after PR 572 fixed its `hostOf` typecheck; this branch's own fix for it (87b796e1) now leaves no change.
- App: `pnpm run typecheck` in apps/app clean. The 39 app test files that check connect and reconnect replies: 1,316 pass, 44 skipped by the suite.
- `pnpm skills:eval`, all areas: 991 of 991 cases. Routing: 476 of 476 first rank.
- Biome on the edited files: clean.
- `pnpm check` was not run locally. CI runs it.

## Reviews

- Codex, gpt-6.1-sol, medium: 2 findings, fixed (a Shopify permission refusal got the step; the table claimed Google listing name and address edits).
- Astra, gpt-6-astra, xhigh, round 1: 2 findings, fixed (`no_social_account` and `no_destination_id` missed the step; the Facebook step named only the token).
- Round 2: 1 finding, fixed (reconnect replies coded `invalid_input` missed the step).
- Round 3: 1 finding, fixed (`store.catalog_sync` and a wrong `account_id` got the step). Round 3's fix was not reviewed again. It only narrows the rule and has tests.

## Follow-ups

- The server instructions are at 1,999 of the 2,000 characters their test allows. A general "no tool, use the browser" line there needs room made first.

## Spec questions

- None.

<!-- engineering-memory:change-description:end -->
