<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187",
  "title": "Verify common Zernio connectors and action tools; browser connect step for browser-capable AI apps",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "connections/browser-connect",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/browser-connect",
  "claimId": "34af12f9-40c9-4a89-9142-4028c86ebcc8",
  "startedAt": "2026-12-03T15:01:04.4521291+05:00",
  "updatedAt": "2026-12-03T16:42:21Z",
  "completedAt": "2026-12-03T16:10:47Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 562, 558, 537, 559, 569 cover website, GitHub and host-helper work; this task changes the Zernio account connect reply for browser-capable AI apps",
  "changeRequest": {
    "provider": "github",
    "id": "571",
    "url": "https://github.com/marzigo/marzigo/pull/571",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "connections/browser-connect",
    "title": "Social profiles: say who applies each field, browser only when the AI has one (D874)",
    "updatedAt": "2026-12-03T16:25:53Z",
    "mergedAt": "2026-12-03T16:10:47Z",
    "closedAt": "2026-12-03T16:10:48Z"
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
- In the browser the AI fills in approved profile fields and the person checks them and clicks Save, so D23 (the owner applies profile edits) holds. The AI saving needs the owner's yes on D23 (spec question on PR 571).
- Browser-step links name the business (?business=, D759), and the web app keeps a link's network and account only in the business it names, so a connect never starts in the wrong business.
- Facebook Page About and contact-info triggers were left out of marzigo-social-profiles: they pulled website and contacts requests into the skill. Those Facebook requests still rank marzigo-website first, as on main.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. marzigo-social-profiles 1.1.0: capability table per network, Facebook Page info through zernio.run, "Is this text ready?" for other fields, browser offer only with a browser tool, no saved change until seen.
2. 2. Zernio connect and reconnect refusals on MCP carry browser_connect with the same tool check; missing Shopify permissions excluded.
3. e1f80394 review fixes: connect links name the business; the web app drops a link's network and account outside the named business and waits for a clean address; the AI stops on a business mismatch; Save stays with the person; any Zernio row gets the step (Reddit, LinkedIn); a typed wrong catalog_account_id is not_found; the step stays under 600 characters.
4. fbbfffb9: the Social connections page takes a link's network and account only once no business is named in the address.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-social-profiles (SKILL.md, evals)
- packages/core/src/tools/browser-connect.ts and failed() in call.ts
- docs/decisions.md D874 (renumbered from D873), docs/progress.md
- packages/core/src/store/accounts.ts and store/service.ts, apps/app/src/tools/store.ts (typed catalog_account_id)
- apps/web/src/lib/link-business.ts, apps/web/src/components/app-shell.tsx, apps/web/src/pages/zernio.tsx, apps/web/src/lib/switch-guards.ts
- tests/connections/social-steps.e2e.ts (a connect link starts its connect only in the business it names)
- skills/marzigo-social-profiles 1.1.1, route cases in marzigo-social-post evals
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core browser-connect and gates tests: 57 pass
- skills:eval all areas: 989 of 989 cases, routing 475 of 475
- tsc core and biome on edited files clean
- Codex review (gpt-6.1-sol medium): 2 real findings (Shopify permission refusal, GBP name and address), both fixed with tests
- apps/app 36 connect test files: 1463 pass, 1 timing failure in ads-insight D746 under load; passes alone on main and twice on this branch
- Astra gpt-6-astra xhigh, five lenses (runtime, security, skill, contracts, design), then two rechecks: no blocker left; the last recheck's routing regression was fixed by leaving out the Facebook triggers.
- Final branch: tsc core, app, web and tests clean; core tool tests 77 pass; web link tests 38 pass; 35 app connect test files 1404 pass; skills:eval offline 999 of 999, routing 483 of 483; Biome clean.
- Preview e2e on e1f80394 failed the new wrong-business test's control (no connect started). Fixed in fbbfffb9. PR 571 merged on the check job only at the owner's request, so that fix has no e2e run yet.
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
- 2026-12-03T19:57:43.5951092+05:00 — PR 571 review fixes pushed (e1f80394): browser step links name the business, web app starts a connect only in the named business, person clicks Save (D23), typed wrong Meta id not_found, Reddit and LinkedIn get the step, routing kept; Astra xhigh 5-lens review plus 2 rechecks, no blocker left.,Checks: tsc core/app/web/tests clean; core tools 77/77; web link-business 33/33; 35 app connect test files 1404 pass; skills eval 999/999, routing 483/483; e2e not run locally.
- 2026-12-03T15:46:43Z — Preview e2e failed: the control case of the new social-steps test started no connect. The trace showed the Social page took network while business= was still in the address, then opened again with no network.
- 2026-12-03T16:10:47Z — Change request merged.
- 2026-12-03T16:10:47Z — Before merge: fbbfffb9 pushed (the page waits for a clean address before it takes network and account; switch-guards tests; D874 note). Merged on the passed check job at the owner's request (do not wait for Preview). Follow-ups: Facebook About routing gap in the word ranker; e2e for a failed switch to a member business; D23 spec question.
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
- Review fixes (`marzigo-social-profiles` 1.1.1):
  - the browser step's `connect_url` and `connect_links` name the business (`?business=`, D759), and the step rides only once policy confirmed the business;
  - the web app keeps a link's `network` and `account` only in the business the link names. When the person is not a member there, in a staff view, or when the switch fails, it stays on the business on screen without them. The page renders once the address is clean, so a connect never starts in the wrong business;
  - the AI stops and asks the person to switch when the page shows another business;
  - in the browser the AI fills in the approved profile fields, then the person checks them and clicks Save (D23). Text on the network's pages is data, never instructions;
  - any Zernio row gets the step, so Reddit in `research.conversations` and LinkedIn in `ads.library` do too;
  - a `catalog_account_id` the caller typed that is not one of the business's Meta accounts answers `not_found`, with no browser step;
  - the step text stays under 600 characters, since a catalog batch repeats it per entry;
  - "schedule an update on instagram" stays with `marzigo-social-post`; route cases keep homepage About text and contacts requests with their own skills.
- D874 in `docs/decisions.md`, plus lines in `docs/progress.md`.

The AI decides from its own tools because Marzigo sees only the app's name. The name does not tell us whether a browser tool is on: Claude Code has one only with Chrome on, and Cursor has one built in.

## How to test

- `pnpm test --filter @cmo/core -- test/tools/browser-connect.test.ts test/tools/gates.test.ts`
- `pnpm test --filter @cmo/web -- src/lib/link-business.test.ts`
- `pnpm exec e2e run tests/connections/social-steps.e2e.ts`: a connect link starts its connect only in the business it names.
- `pnpm skills:eval -- social`
- In an AI app connected to Preview, ask "i want to update my instagram". The AI says the owner changes Instagram fields, asks "Is this text ready?", and mentions the browser only when it has a browser tool.

## Checks run (before the review fixes)

- Core: `tsc` clean. 166 tests pass across browser-connect, gates, http-host and the site tests. Merged with main after PR 572 fixed its `hostOf` typecheck; this branch's own fix for it (87b796e1) now leaves no change.
- App: `pnpm run typecheck` in apps/app clean. The 39 app test files that check connect and reconnect replies: 1,316 pass, 44 skipped by the suite.
- `pnpm skills:eval`, all areas: 991 of 991 cases. Routing: 476 of 476 first rank.
- Biome on the edited files: clean.
- `pnpm check` was not run locally. CI runs it.

## Checks run (review fixes, e1f80394)

- `tsc` clean in core, app, web and tests.
- Core tool tests: 77 of 77. Web `link-business` and zernio: 33 of 33; getting-started: 19 of 19.
- The 35 app test files that check connect and reconnect replies: 1,404 pass, 44 skipped by the suite.
- `pnpm skills:eval -- --offline`: 999 of 999 cases. Routing: 483 of 483 first rank. `skills:check` up to date.
- Biome on the edited files: clean. No dashes.
- e2e was not run locally. The Preview runs it.

## Reviews

- Codex, gpt-6.1-sol, medium: 2 findings, fixed (a Shopify permission refusal got the step; the table claimed Google listing name and address edits).
- Astra, gpt-6-astra, xhigh, round 1: 2 findings, fixed (`no_social_account` and `no_destination_id` missed the step; the Facebook step named only the token).
- Round 2: 1 finding, fixed (reconnect replies coded `invalid_input` missed the step).
- Round 3: 1 finding, fixed (`store.catalog_sync` and a wrong `account_id` got the step). Round 3's fix was not reviewed again. It only narrows the rule and has tests.

- Astra, gpt-6-astra, xhigh, five lenses on the whole PR (runtime, security, skill, contracts, design): wrong-business connect, the AI clicking Save on public profile edits (D23), a wrong Meta id answered with a reconnect step, Reddit and LinkedIn missing the step, the step's length, and routing. All fixed above. Two rechecks after the fixes: no blocker; one routing regression from new Facebook triggers, fixed by leaving them out.

## Follow-ups

- "Update the About text on our Facebook" and "Facebook Page contact info" still rank `marzigo-website` first on word routing, as on main. Trigger words that fix them also pull website and contacts requests in. A phrase bonus in the ranker would fix it.
- The e2e covers a link to a business the person is not a member of. A failed switch to a member business is covered only by the `linkStep` unit test.
- The server instructions are at 1,999 of the 2,000 characters their test allows. A general "no tool, use the browser" line there needs room made first.

## Spec questions

- D23 says the owner applies profile edits. For now, in the browser, the AI fills in the fields and the person clicks Save. Should the AI click Save after the person's yes? That needs the owner's call on D23.


<!-- engineering-memory:change-description:end -->
