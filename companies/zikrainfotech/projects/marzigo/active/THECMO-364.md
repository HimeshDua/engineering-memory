<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-364",
  "title": "Keep AI apps connected while people use them",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-364-keep-connected",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-364",
  "claimId": "2f76c94b-5cfb-4801-b135-64a475276f08",
  "startedAt": "2026-12-29T22:19:13.7803847+05:00",
  "updatedAt": "2026-12-29T23:11:20.6983263+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "No branch, PR or record covers THECMO-364. The possible matches are other tickets: PR 537 site edits, PR 870 failed calls summary, PR 883 terms and privacy, THECMO-354 med spa page.",
  "changeRequest": {
    "provider": "github",
    "id": "922",
    "url": "https://github.com/marzigo/marzigo/pull/922",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-364-keep-connected",
    "title": "THECMO-364: keep AI apps connected while people use them",
    "updatedAt": "2026-12-29T18:09:11Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-364: Keep AI apps connected while people use them

## Summary
<!-- engineering-memory:summary:start -->
An AI app such as Claude or ChatGPT stays connected to Marzigo while it is used; before, everyone had to connect again every 30 days. Disconnect now ends a connection for good.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Every AI app connection ended 30 days after the consent, used or not, so active customers had to connect again each month.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The OAuth provider got one fixed 30 day refresh token life and no idle life, so a renewal never moved the end. Also, a renewal in flight during a disconnect could write the deleted grant back to KV.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1449: a connection ends one year after its last renewal, an app registration lives two years, and ended connections are recorded in D1 (ai_app_ended) and refused at every renewal and call.
- D1451: the limit of 5 connections per app ends the ones renewed longest ago, never the one just made.
- Risk: a stolen sign-in has no last day while someone keeps renewing it. Disconnect ends it, or the person leaving their last business; connecting the app again does not.
- Condition for the release: Himesh and Sami accept that risk. It does not block the merge to staging.
- Email times for part 2, passed on by the watching session: first email after 60 days without a tool call, last email 14 days before the end, none while the same app is in use elsewhere. They are the ticket's suggestions and stay easy to change.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. One year idle life and two year registration on /mcp and /mcp/full.
2. Ended connections stay ended: D1 record, checked in the same round trip as the membership read (migration 0111).
3. A database error during the check answers 503, never a 401.
4. A person with no business left who makes a new one starts with no AI app connections; disconnects are limited to 100 an hour per person.
5. Help article no longer says 30 days.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/connector (servers, grants, mcp, consent, props), apps/app/src/account/routes.ts, apps/app/src/home/routes.ts
- packages/core/src/auth/ai-app-ended.ts, packages/core/src/tools/request-view.ts, packages/db migration 0111
- apps/www help article marzigo-does-not-show
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent security review (Opus, high) in three passes: 2 medium and 3 low findings fixed; final verdict: nothing blocks the merge.
- No tests, typecheck or lint ran locally; they run in GitHub CI on PR 922.
- CI on 526a87918: typecheck, lint, tests and build, Preview, MCP Inspector and e2e all green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:19:13.7803847+05:00 — Task claimed.
- 2026-12-29T22:19:14.9187920+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T22:57:34.0300530+05:00 — PR 922 is open as a draft. Its first check stopped on lint only (a helper name in a new test file), fixed in 526a87918. The tests were still running at this entry.
- 2026-12-29T22:57:40.9768597+05:00 — Himesh allowed the merge once every check is green on the exact head. A release and any production change need a new yes.
- 2026-12-29T22:57:48.1106581+05:00 — Part 1 helps customers only once it is released. Until then a connection still ends 30 days after it was made.
- 2026-12-29T22:57:54.7005676+05:00 — Handoff: part 2 (last used date, emails about unused apps) starts after part 1 merges. This record locks at that merge, so part 2 needs its own record. THECMO-369 reuses the last used date.
- 2026-12-29T23:11:20.6983263+05:00 — Part 1 done in PR 922, merge follows. Next: part 2, the last used date on the AI apps page and the emails about unused AI apps, on its own branch.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

People who use Marzigo in Claude or ChatGPT had to connect it again every 30 days, used or not. Now a connection stays while it is used, and ends one year after its last renewal. This holds on `/mcp` and `/mcp/full`. Connections from before this change get the year at their next renewal, with no new sign-in.

- **Connection life (D1449):** one year for the first life and for each renewal. An app's own registration lives two years, so it never ends before the connection.
- **Disconnect ends it for good:** a renewal running at the same moment could write the deleted connection back to KV. A new table, `ai_app_ended`, records each ended connection. Every renewal and every call checks it. The check on a call rides in the database round trip that already reads the memberships, so it adds no trip.
- **A database error never looks like a disconnect:** a renewal and a call answer 503 with `Retry-After`, never a 401.
- **Limit of 5 connections per app (D1451):** a new connection now ends the one renewed longest ago, where it used to end the oldest one. The connection just made is never ended.
- **Leaving the last business** ends the connections, as before, and the record covers this path too. A person with no business left who makes a new one starts with no AI app connections.
- **Disconnects** are limited to 100 an hour per person, since each one leaves a row.
- The help article no longer says 30 days.

**Migration:** `0111_ai_app_ended.sql` adds one table. Nothing existing changes.

## Risk to accept before the release

A stolen sign-in has no last day while someone keeps renewing it. Before, it stopped within 30 days. Renewing is no protection, because the library also accepts the previous token and does not notice reuse. Two things end it: Disconnect on the AI apps page, or the person leaving their last business. Connecting the app again does not end it.

- [ ] Himesh and Sami accept this. It is a condition for the release and does not block the merge to staging.

## How to test

1. Connect Claude to a staging account and run any tool.
2. Open the AI apps page and disconnect it. The next call in Claude asks to connect again, and the app is gone from the page.
3. The long lives run in tests with a moved clock: `apps/app/test/connector/connection-life.test.ts` (renewed on day 29 works on day 31, an unused one ends after a year, disconnect during a renewal, database errors).

No screen changed, so there are no screenshots.

An independent security review ran on this change and its fixes. Tests, types and lint ran in CI only.

## Follow-ups

- Part 2: the last used date on the AI apps page, and the emails about unused AI apps.

## Spec questions

- `plan/architecture/auth.md` still says 30 days. The plan is not edited during a card, so someone should update it.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801157950&installation_model_id=444514&pr_number=922&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F922&variant=prove_it_works&signature=66a1f5f4327b579d60289b2c5ec6ad0a74b271a3b38a2cd2c870222e2378ce19"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/922?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
