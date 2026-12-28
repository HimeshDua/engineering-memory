<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215",
  "title": "Zernio API v1 to v2 migration",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2",
  "claimId": "8b79c93e-5b97-49da-8920-4594743018d5",
  "startedAt": "2026-12-15T14:57:36.5083714+05:00",
  "updatedAt": "2026-12-28T23:19:18.9025382+05:00",
  "completedAt": "2026-12-15T22:42:53.1071124+05:00",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "All matching branches are merged PRs (594 to 617, 387, 592, 593) from the THECMO-187 audit and other work; none moves Zernio calls from v1 to v2",
  "changeRequest": {
    "provider": "github",
    "id": "764",
    "url": "https://github.com/marzigo/marzigo/pull/764",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "feat/zernio-v2",
    "title": "THECMO-215: Zernio v2, first group (client, posts, inbox, webhooks) (Umbrella)",
    "updatedAt": "2026-12-16T10:33:02Z",
    "mergedAt": null,
    "closedAt": "2026-12-16T10:32:53Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-215: Zernio API v1 to v2 migration

## Summary
<!-- engineering-memory:summary:start -->
Marzigo's Zernio calls move from the deprecated v1 API to v2, so posting, inbox, ads and reports keep working after v1 support ends on 2027-03-07.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Every Zernio call in Marzigo (about 203 paths in packages/adapters/zernio) uses API v1, which Zernio supports only until 2027-03-07; v2 also unlocks account parking.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
No bug: Zernio deprecates API v1 on 2027-03-07, and every Marzigo Zernio call still used v1 paths, ids and webhooks.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Full move to Zernio v2, no lasting v1 exception list (Himesh, 2026-12-15).,Catalog ads reuse product sets already in the checked catalog, whole-catalog set by default; Marzigo stops making a new set per ad, since v2 has no create-product-set call (Himesh, 2026-12-15).,Mapping uses the v2 spec field x-replaces-v1 (spec 2.20261215); the zernio-api skill lags the spec, so the spec wins on conflict.
- Keep the existing idempotency key derivations (posts: business plus approval token; ads: business plus arguments); keys from the call id would let a second call with the same yes post twice.,A v2 job still running takes the deferred path in callTool, never status_unknown, whose hold the reaper returns after 24 hours.,Telegram connect needs no change: v2 POST /connections still answers a 15-minute access code without chatId (the skill note was wrong).
- Plan revision 4 approved by Himesh on 2026-12-15 with the recommended answers to its open questions.,Reddit search and comments are removed in the migration (they answer 503 PLATFORM_DISABLED on v1 today).,Dates: client layer, posts, inbox and webhooks by 2026-12-31; ads, connect and zernio.run by 2027-01-31.,Before the first group merges, a person runs GET /v2/accounts/<stored id> with an ads login that has several ad accounts, plus the pending GET /v2/usage check; Zernio is asked about the catalog permission date and a v2 product set create.
- The API version comes from the path prefix (/v1 old host, /v2 api.zernio.com), not a send() argument: no churn on untouched v1 calls, and the final no-/v1 grep checks the same thing,First PR is an umbrella for the 2026-12-31 group: client layer, posts, inbox (inbox, reviews, mail) and webhooks; built by 4 Opus-high agents in separate worktrees
- Stored comment, review and message ids keep their v1 shape (platformCommentId, review name); composite v2 ids are built only for v2 endpoint calls, so auto-replies (comment_rule_send PK) and inbox done marks keep matching
- The generic deferred settle for running v2 jobs moves to the ads group: in the first group, post create 202 carries the Post and post edit, delete and retry are free ($0 rate card), so a still-running job returns ok with its job id and the webhook reports the end, as v1 does today
- D1191 to D1193 logged in docs/decisions.md: first group in one umbrella PR with version from the path; stored ids keep v1 shape; inbox search and review parity,A losing webhook copy takes over a claim still running after 5 minutes, so a v2-only bug cannot get both webhooks disabled
- Decision ids renumbered to D1192 to D1194: main took D1191 (release soak) while PR 764 was open
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Client review fixes (8de6e6963): v2 missing_required_field is AI input; 402 account_deletion_scheduled and workspace_billing_required read as empty balance; only 412 account_scope_missing asks reconnect; scoped 429 is not posting_limit; hasMore without cursor says more; job read keeps the wait budget; failed job that may have run is status_unknown; /v2 base suffix dropped,Inbox review fixes (merged aeccf2726): encoded composite comment ids; LinkedIn bare ids rebuilt as v1 URN; search window within 31 days plus contact search, cross-page dedupe, skipped-account note; unreplied_only with query refused; query 2 to 200 chars (contract change); since sent as ISO; ad rows skipped in post scan; Google review link and location name restored,Webhook review fixes (merged 623701d3c): twin claims paired by version over 3 days; claim marked done only after the winner finishes, loser waits up to 3 s then 503; stale claim (over 5 min) taken over by the other copy; STOP handle read from the conversation; truncated posts read with metadata; reads added for comments, messages, leads, rule runs; 404 on a read is final; zernio_twin left out of health; runbook cutover order fixed,Posts review fixes in progress on feat/zernio-v2-posts: publish-now billed from the job end, replay recognized on key reuse, retry returns per-network reasons, TikTok cap caught before the yes; takedown, retry body, Slack threads, v1 settle fallback, leftovers, YouTube thumbnail and D1 fault still open
2. Posts review fixes merged (93dfe6085): publish-now billed from the job end, replay recognized on key reuse, retry per-network reasons, TikTok cap and Slack threads refused before the yes, takedowns sent first then followed together, v1 settle fallback only for v1 rows, v2 post option names, YouTube thumbnailUrl
3. Cleanup pass (3 agents) merged: about 130 lines removed net with behavior unchanged; one nextCursorOf client helper for v2 cursors
4. CI fix b6f09bf58: social.inbox query length checked in the adapter so the contract stays compatible with v0.2.96 and v0.2.97
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Adapter: packages/adapters/zernio (client, posts, inbox, reviews, mail, comment-ids, webhook fetcher) and its tests
- App: Zernio v1 and new signed v2 webhook routes with twin claims, social tools and inbox; jobs rule runs; core social services
- Testing: Zernio MSW fakes for v2 (202 jobs, cursors, inbox); contracts: social_inbox query note
- Docs: docs/runbooks/zernio-webhooks.md (new), production and marzigo runbooks, decisions D1192 to D1194, progress, changes/feat-zernio-v2.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Plan revision 4 reviewed read-only by Opus (high effort) against code and the v2 spec 2.20261215: 4 P1, 5 P2, 1 P3 findings; the 4 P1s were re-checked in code and spec and all 10 are fixed in the plan. No code changed, no tests run.
- Merged branch targeted checks: typecheck adapters, testing, core, app, jobs pass; biome pass; contracts no drift (272 tools); tests adapters 513, core 278, jobs 31, app 674 all pass,Four Opus-high area reviews: client 0 P1 3 P2 5 P3 (fixed in 8de6e6963); posts 1 P1 (publish-now billed at 202) 4 P2 6 P3; inbox 1 unconfirmed P1 (LinkedIn comment id shape) 4 P2 4 P3; webhooks 1 P1 (twin window drops real repeats) 5 P2 4 P3; fixes in progress by the area builders
- After the cleanup pass, on PR head: typecheck adapters, testing, core, catalog, app, jobs pass; biome clean (69 files); contracts no drift; tests adapters 539, core 280, jobs 31, app 806 pass; catalog contract test 1688 pass
- b6f09bf58: contract-compat 0 breaks vs v0.2.97 and v0.2.96; pnpm contracts no drift; tsc adapters and catalog pass; biome clean on 4 files; tests adapters zernio-inbox 44, catalog contracts 1688, app inbox 23
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T14:57:36.5083714+05:00 — Task claimed.
- 2026-12-15T14:57:37.1781270+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-15T18:04:41.3634146+05:00 — Task resumed.
- 2026-12-15T18:07:40.5635003+05:00 — Coding started on feat/zernio-v2: client layer and webhooks agents running; posts and inbox start on the client layer
- 2026-12-15T18:26:33.2646422+05:00 — Ticket branches: feat/zernio-v2, feat/zernio-v2-inbox, feat/zernio-v2-posts, feat/zernio-v2-webhooks; worktrees .claude/worktrees/zernio-v2, zv2-inbox, zv2-posts, zv2-webhooks
- 2026-12-15T19:49:45.1079651+05:00 — Four area reviews done; client, inbox and webhook fixes merged into feat/zernio-v2; posts fixes in progress; docs and release note committed (951c53a88); push and draft PR next
- 2026-12-15T20:32:27.6414166+05:00 — Draft PR 764 open; review fixes, main merges and a 3-agent cleanup pass (about 130 lines removed net, behavior unchanged) pushed; live checks for Himesh listed in the PR
- 2026-12-15T21:48:01.3762087+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T21:50:03.1170102+05:00 — CI fix b6f09bf58: contract-compat failed on the social.inbox query 2-200 limit (breaks apps on v0.2.96/97); limit moved from the schema to the adapter (refuse under 2, cut over 200), plan deviation removed, D1194 text updated
- 2026-12-15T22:20:27.9405049+05:00 — Split plan for umbrella #764 drafted (.tmp/plans/zernio-v2/2026-12-15-split-pr-764.md): 4 PRs (client, webhooks, inbox, posts) built by file from the umbrella head; comment-ids.ts moves to the client PR; awaiting owner answers on merge order and agents
- 2026-12-15T22:30:32.8155065+05:00 — Built the four split branches from the umbrella with .tmp/plans/zernio-v2/split/split.py (file owners plus hunk rules); union of the four equals origin/main plus the umbrella; typecheck (6 packages) and Biome pass on each; PR 3 contracts no drift and contract-compat 0 breaks.
- 2026-12-15T22:42:11.3475581+05:00 — Handoff: umbrella PR 764 open and ready for review; split branches feat/zernio-v2-1-client, -2-webhooks, -3-inbox, -4-posts built locally, not pushed; de43b0c72 (progress lines split per PR) not pushed; live Zernio checks listed in PR 764 wait for a person; ads, connect and zernio.run group due 2027-01-31
- 2026-12-15T22:42:53.1071124+05:00 — Task closed as completed: Owner marked complete on 2026-12-15: first group (client, posts, inbox, webhooks) built, reviewed and in PR 764; split branches ready; live checks and the January ads group continue under new tasks
- 2026-12-28T23:19:18.9025382+05:00 — Change request state refreshed: open to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

THECMO-215, first group of the Zernio v1 to v2 move (v1 ends 2027-03-07). This is the umbrella pull request for review. Ads, connect and zernio.run follow in January.

- **Client layer:** a `/v2/` path goes to `https://api.zernio.com`. Each v2 error maps to the same tool error v1 gave. Required Idempotency-Keys are enforced. Cursor pages are read up to the existing caps. A 202 job is followed for 8 s at most. A job that may have run reads as status_unknown (D1192).
- **Posts:** create, validate, media, queue, edit, takedown, retry, reads and settle run on v2.
  - A post due now is billed from its publish job's end, not from the 202 reply.
  - Takedowns are all sent first, then followed together.
  - A second call under the same yes is recognized by its key.
- **Inbox:** comments, messages, reviews and mail run on v2. Stored ids keep their v1 shape, so done marks and auto-reply keys survive (D1193). Search adds contact matches, and message text is searched over 31 days (D1194). Google reviews keep their link and location name.
- **Webhooks:** a signed v2 route, `POST /webhooks/zernio/v2` (Standard Webhooks), runs beside v1.
  - Each event acts once across both routes.
  - A failed first copy never loses the event: the other copy waits, and takes over after 5 minutes.
  - Truncated events are read back. A 404 on a read is final.
- **Docs:** `docs/runbooks/zernio-webhooks.md` covers setup and cutover. The production and staging runbooks point to it.

`calendar.ts`, `files.ts` and the shared `GET /v1/accounts` stay on v1 for later groups.

## How to test

- `pnpm contracts`: no drift. `social_inbox` `query` now takes 2 to 200 characters.
- Adapter tests: `packages/adapters/test/zernio*.test.ts`.
- App tests: `apps/app/test/social/zernio-webhook-v2.test.ts`, `test/tools/social.test.ts`, `social-inbox`, `business-profile`.

## Live checks for a person (Claude does not run live Zernio calls)

1. One LinkedIn comment through `GET /v1/inbox/comments/{postId}` and `GET /v2/comments`: is v2 `platformCommentId` a bare id or the URN, and is the thread part `urn:li:share` or `urn:li:activity`?
2. One publish-now post on staging: what the 202 body holds.
3. One Facebook review reply: does the write id `{accountId}:{v1 id}` work?
4. Set up the v2 webhook on staging per the runbook. Check that one event acts once across both routes.

## Follow-ups

- Cutover blockers before deleting the v1 webhook: `ad_account.status_changed` is unmapped, and truncated `balance.low` and `balance.empty` cannot be read.
- REMOVE notes (v1 settle fallback, v1 webhook readers): 7 days after release.
- The rule-run mapping of the v2 automations run read is assumed from the spec, so live payloads should confirm it.

## Spec questions

- Facebook review links: v2 gives none. They stay empty until one URL shape is checked live.

## Plan updates

- None. The `social.inbox` `query` limit (2 to 200 characters) is checked in the adapter, and the schema is unchanged.

No price changed.

Release note: `changes/feat-zernio-v2.md`.


<!-- engineering-memory:change-description:end -->
