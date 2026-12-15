<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215",
  "title": "Zernio API v1 to v2 migration",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2",
  "claimId": "8b79c93e-5b97-49da-8920-4594743018d5",
  "startedAt": "2026-12-15T14:57:36.5083714+05:00",
  "updatedAt": "2026-12-15T19:49:45.1079651+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "All matching branches are merged PRs (594 to 617, 387, 592, 593) from the THECMO-187 audit and other work; none moves Zernio calls from v1 to v2",
  "changeRequest": null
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
Not established yet.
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
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Client review fixes (8de6e6963): v2 missing_required_field is AI input; 402 account_deletion_scheduled and workspace_billing_required read as empty balance; only 412 account_scope_missing asks reconnect; scoped 429 is not posting_limit; hasMore without cursor says more; job read keeps the wait budget; failed job that may have run is status_unknown; /v2 base suffix dropped,Inbox review fixes (merged aeccf2726): encoded composite comment ids; LinkedIn bare ids rebuilt as v1 URN; search window within 31 days plus contact search, cross-page dedupe, skipped-account note; unreplied_only with query refused; query 2 to 200 chars (contract change); since sent as ISO; ad rows skipped in post scan; Google review link and location name restored,Webhook review fixes (merged 623701d3c): twin claims paired by version over 3 days; claim marked done only after the winner finishes, loser waits up to 3 s then 503; stale claim (over 5 min) taken over by the other copy; STOP handle read from the conversation; truncated posts read with metadata; reads added for comments, messages, leads, rule runs; 404 on a read is final; zernio_twin left out of health; runbook cutover order fixed,Posts review fixes in progress on feat/zernio-v2-posts: publish-now billed from the job end, replay recognized on key reuse, retry returns per-network reasons, TikTok cap caught before the yes; takedown, retry body, Slack threads, v1 settle fallback, leftovers, YouTube thumbnail and D1 fault still open
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Plan revision 4 reviewed read-only by Opus (high effort) against code and the v2 spec 2.20261215: 4 P1, 5 P2, 1 P3 findings; the 4 P1s were re-checked in code and spec and all 10 are fixed in the plan. No code changed, no tests run.
- Merged branch targeted checks: typecheck adapters, testing, core, app, jobs pass; biome pass; contracts no drift (272 tools); tests adapters 513, core 278, jobs 31, app 674 all pass,Four Opus-high area reviews: client 0 P1 3 P2 5 P3 (fixed in 8de6e6963); posts 1 P1 (publish-now billed at 202) 4 P2 6 P3; inbox 1 unconfirmed P1 (LinkedIn comment id shape) 4 P2 4 P3; webhooks 1 P1 (twin window drops real repeats) 5 P2 4 P3; fixes in progress by the area builders
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T14:57:36.5083714+05:00 — Task claimed.
- 2026-12-15T14:57:37.1781270+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-15T18:04:41.3634146+05:00 — Task resumed.
- 2026-12-15T18:07:40.5635003+05:00 — Coding started on feat/zernio-v2: client layer and webhooks agents running; posts and inbox start on the client layer
- 2026-12-15T18:26:33.2646422+05:00 — Ticket branches: feat/zernio-v2, feat/zernio-v2-inbox, feat/zernio-v2-posts, feat/zernio-v2-webhooks; worktrees .claude/worktrees/zernio-v2, zv2-inbox, zv2-posts, zv2-webhooks
- 2026-12-15T19:49:45.1079651+05:00 — Four area reviews done; client, inbox and webhook fixes merged into feat/zernio-v2; posts fixes in progress; docs and release note committed (951c53a88); push and draft PR next
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned: one client with a version per call; each adapter group moves to v2 in its own PR; plan revision 4 at .tmp/plans/zernio-v2/2026-12-15-zernio-v2-migration-rev4.md in the Marzigo repo.
<!-- engineering-memory:change-description:end -->
