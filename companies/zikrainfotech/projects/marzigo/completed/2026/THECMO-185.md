<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-185",
  "title": "CloudFlare Integration in Marzigo connectors",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "cloudflare/connect",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/cloudflare-connect",
  "claimId": "9891f9e3-1bf4-40b3-b152-0756b8e0fdb1",
  "startedAt": "2026-12-03T15:23:16.9591335+05:00",
  "updatedAt": "2026-12-28T23:19:44.2625280+05:00",
  "completedAt": "2026-12-04T23:06:12.5371570+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 558, 559, 562, 570 and THECMO-187 touch GitHub, website states, Files and Zernio connect; none touch a Cloudflare connection, token storage or cloudflare tools",
  "changeRequest": {
    "provider": "github",
    "id": "574",
    "url": "https://github.com/marzigo/marzigo/pull/574",
    "state": "closed",
    "isDraft": true,
    "sourceBranch": "cloudflare/connect",
    "title": "(Umbrella) Cloudflare: own connection by sign-in or API token, cloudflare.accounts and cloudflare.run (D919, THECMO-185) (Umbrella)",
    "updatedAt": "2026-12-04T09:35:18Z",
    "mergedAt": null,
    "closedAt": "2026-12-04T09:35:16Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-185: CloudFlare Integration in Marzigo connectors

## Summary
<!-- engineering-memory:summary:start -->
A business can connect its own Cloudflare account (Cloudflare sign-in or a pasted API token) so its AI can read accounts and zones and call the Cloudflare API, with every write behind the confirm link.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo had no Cloudflare connection; site.connect_cloudflare was coming soon and the Composio Cloudflare app was off the offered list (D832).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Own Cloudflare connection over Composio: Composio cloudflare is API key only with fixed actions, no generic call and no Workers rollback, and would hold the owner token.
- OAuth (Z360 pattern) plus pasted API token fallback (DataForSEO own-key pattern) in one connection row per business; the token path ships before the Cloudflare OAuth client (K39) exists.
- external_account_id stays NULL so agencies can share one Cloudflare account across businesses.
- Every cloudflare.run write needs the confirm link (infrastructure_change); credential and membership paths are refused.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Codex findings fixed: credential and Access paths refused, new row per save, refresh write retried, honest reply when a renewed sign-in cannot be saved.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex gpt-6-astra high review found 5 real issues: upload-token and turn_keys credential reads, Access policy writes, same-kind reconnect kept old approvals, disconnect could clear a replacement row, a failed refresh write lost the rotated token.
- Codex Sol recheck: findings 1 to 4 fixed; finding 5 reduced to a double DB failure, now answered as a reconnect with a test.
- Targeted checks run: core 89 tests, app Worker cloudflare 26 tests, web app-targets 7 tests, pnpm contracts no drift, typechecks and Biome on changed files. Not run: e2e, MCP Inspector, live Cloudflare.
- PR 615 and 618: check job green on the exact head; apps/app/test/cloudflare 46 tests passed locally; wrangler.jsonc parsed with the right id per environment; CF_OAUTH_CLIENT_SECRET present by name on marzigo-app-staging and marzigo-app-production.
- Production v0.2.77: wrangler versions view shows CF_OAUTH_CLIENT_ID (production client) and the CF_OAUTH_CLIENT_SECRET secret; ads.schedule and the three Cloudflare tools are in /v1/openapi.json.,Production, no connection (Z360): site.connect_cloudflare said not connected with the link; cloudflare.accounts and cloudflare.run GET refused with authorization_required and no charge.,Production, Summit EHR connected: site.connect_cloudflare connected; cloudflare.accounts listed 2 accounts and 33 zones; cloudflare.run GET /zones ran free.,Production write gate: cloudflare.run POST dns_records through catalog_write returned needs_confirmation with a confirm link (not approved); the same call through catalog_read was refused; a GET confirmed no record was created.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T15:23:16.9591335+05:00 — Task claimed.
- 2026-12-03T17:27:21.0523603+05:00 — Handoff: 11 local commits on cloudflare/connect, not pushed, no PR; waiting for owner approval to push and open the umbrella PR.
- 2026-12-03T17:57:02.5133267+05:00 — Rebased on origin/main 684a1e2b, rechecked (contracts, typechecks, core 103, app 38, catalog 1834 tests), pushed, umbrella draft PR 574 opened.
- 2026-12-03T18:49:27.8905265+05:00 — Token refresh moved onto the shared seam (link.ts -108 lines, Outlook and Google gain one save retry); umbrella PR 574 split into draft PRs 585 (connection), 586 (screen, base 585) and 587 (tools, base 585); union of the splits equals the umbrella exactly.
- 2026-12-03T20:50:29.6411509+05:00 — Review round 2 (Codex Astra xhigh) on 585, 586 and 587: all findings fixed with tests; 587 r2 added refusals for Stream live inputs, Calls apps and receipts, status_unknown for lost writes, raw text replies, account paging.
- 2026-12-03T20:50:34.4243081+05:00 — CI fixes: 585 staff view route classification for /api/cloudflare; 586 alert link test once the screen is built.
- 2026-12-03T20:50:39.1514426+05:00 — Main merged into all splits; umbrella 574 synced to the exact union of 586 and 587; 585, 586, 587 marked ready, CI running.
- 2026-12-03T20:50:43.5354926+05:00 — Review found real issues: yes, each round (credential paths, save after removal, uncertain writes).
- 2026-12-04T02:00:46.1450330+05:00 — Merged main into 585 and 574; carried the real OAuth scope ids and refusal log into 585 and the sign-in copy into 586; pushed 585, 586, 587 and 574.,The Cloudflare tools decision is now D931 (D877, D921 and D929 were taken on main or other branches).,D933: the cloudflare.run confirm page says the change in plain words, names the site and lists method, path and body once each.,587 brand-kit e2e failure is a test race on main (logo checked once after it is visible); flagged as a separate task.,Revoke risk: Cloudflare OAuth runs on Ory Hydra; fosite revokes only the presented grant chain, so a newer sign-in should survive. Inferred from source, not documented; live check pending.
- 2026-12-04T02:13:27.6062477+05:00 — Codex review of D933 found one real issue: a preview over the size limit hid the method and path; fixed by keeping them top level, with a regression test.,Checks 2026-12-04: contracts no drift; core, app and web typecheck; core cloudflare 28, adapters 34, app cloudflare 46, connector/catalog 91, core approvals 153; e2e cloudflare-connect 18 of 18 on the rebuilt 8797 stack.,Still to verify live with the owner: Disconnect ends the grant at Cloudflare, a fresh sign-in after it works, and a refresh of the expired access token.
- 2026-12-04T02:34:45.0513411+05:00 — Live check on the 8797 stack: Disconnect revoked the sign-in and dropped its tokens; a fresh Cloudflare sign-in after it saved and read accounts with the new grant.,Disconnect now logs cloudflare_disconnected with revoked_at_cloudflare (never the token); 20 of 20 connect tests pass; pushed to 585 and merged into 586, 587 and 574.
- 2026-12-04T14:22:18.0878573+05:00 — Merged to main by squash: 585 (78b6d50f), 586 (8566a4c1), 587 (09015873); 604 (b2f6fcc0) too. 585, 586, 604 merged on a passing build check; 587 merged on the owners call after its check passed on the previous head, the new head only adding main (#613) and the docs logs.,Umbrella 574 stays open, now identical to 587s tree on latest main.,Production still needs its own Cloudflare OAuth client (redirect https://marzigo.com/connect/cloudflare/callback) with CF_OAUTH_CLIENT_ID committed and CF_OAUTH_CLIENT_SECRET set by the owner; stagings CF_OAUTH_CLIENT_ID is empty in wrangler.jsonc too.
- 2026-12-04T15:50:41.6610399+05:00 — PR 615 merged (3544a3a7): CF_OAUTH_CLIENT_ID set for local and staging; CF_OAUTH_CLIENT_SECRET synced to marzigo-app-staging from the vault /workers/app reference.,Production: owner is registering a separate client (11 scopes, redirect https://marzigo.com/connect/cloudflare/callback); the id PR for env.production and the production.md line 86 fix wait on its client id.
- 2026-12-04T16:34:50.7027309+05:00 — PR 618 merged (18da2c20): production CF_OAUTH_CLIENT_ID set (own client, marzigo.com callback only, 11 scopes); CF_OAUTH_CLIENT_SECRET already on marzigo-app-production; production.md updated. Live at the next release tag.
- 2026-12-04T17:06:18.5907466+05:00 — Staging Cloudflare sign-in confirmed working by the owner after PR 615 deployed.,Production still offers only the API token: it runs v0.2.76, cut before PR 618 merged. Sign-in turns on with the next release tag (v0.2.77 would also ship #616 and #617, owned by others).,Production client registered with the 11 CLOUDFLARE_SCOPES (picker Edit equals Write); secret synced to marzigo-app-production from /workers/app.
- 2026-12-04T17:07:28.8023027+05:00 — Handoff: code complete and merged (585, 586, 587, 604, 615, 618); umbrella PR 574 and origin/cloudflare/connect stay open. Local Cloudflare worktrees and branches removed (all were pushed). Next: the next production release turns on sign-in at marzigo.com, then sign in once there. Open owner decisions: per-site allowlist and read-only by default.
- 2026-12-04T22:53:36.7814961+05:00 — Released v0.2.77 to production (release run 47379254672, 100 percent at 17:08 UTC) with release notes on the tag and a GitHub release; it carries the production Cloudflare client id plus PRs 616, 617, 619, 620 and 621.,Owner connected Cloudflare on production for Summit EHR through the sign-in (all 11 scopes); it reaches the whole Z360 Cloudflare account, 33 zones, so the per-site allowlist decision stays open.
- 2026-12-04T23:06:12.5371570+05:00 — Task closed as completed: Split PRs 585, 586, 587 merged plus client id PRs 615, 618; released to production in v0.2.77 on 2026-12-04.
- 2026-12-28T23:19:44.2625280+05:00 — Change request state refreshed: draft to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-185. Umbrella pull request: it holds the whole change for review. It will be split into smaller pull requests, and only those merge.

## What changed
A business can connect its own Cloudflare account under Connections (`/app/connections/cloudflare`), in one of two ways:
- **Sign in with Cloudflare.** Cloudflare OAuth: authorization code with PKCE and the client secret, on the Z360 pattern. The button shows only when `CF_OAUTH_CLIENT_ID` and `CF_OAUTH_CLIENT_SECRET` are set.
- **Use an API token.** The owner pastes a token made in Cloudflare. Marzigo checks it with `GET /accounts` before it saves it, on the DataForSEO own login pattern. This works today, without the OAuth client.

The AI can then use two new tools:
- `cloudflare.accounts` (free, read): the accounts and zones the connection reaches.
- `cloudflare.run` (free, pass-through like `github.run`): GET runs at once. Every other method needs the owner's tap on the confirm link (`infrastructure_change`). Some paths are refused for every method: any path part with `token`, `secret` or `credential`, TURN and signing keys, the Zero Trust Access tree, members, roles, IAM, memberships, user writes and billing.

`site.connect_cloudflare` is released and returns the screen link. Composio's Cloudflare app is hidden, so the directory offers one Cloudflare.

## How it works
- Credentials are stored in `connection` (vendor `cloudflare`), encrypted with the key ring and bound to the row id. A sign-in refreshes with the version guard; a pasted token never expires on our side.
- Every save makes a new row and revokes the business's older Cloudflare rows in one `db.batch`. A pending approval pins `{connection_id, kind}`, so it breaks on any reconnect, and a slow disconnect never clears a newer connection.
- `external_account_id` stays empty, so several businesses can share one Cloudflare account.
- A sign-in that is replaced or disconnected is revoked at Cloudflare, best effort. A pasted token is not: the dialog tells the owner to delete it in Cloudflare.
- New packages: `@cmo/adapters/cloudflare-account` (OAuth and REST client) and `@cmo/core/cloudflare` (`withCloudflare`). The existing `@cmo/adapters/cloudflare` (Workers AI, Browser, Images) is unchanged.
- No migration: `vendor` is plain text with no CHECK, and `db:generate:core` reports no schema change.

Decision D919 in `docs/decisions.md`.

## How to test
- `pnpm --filter @cmo/core exec vitest run test/cloudflare.test.ts test/approvals/pass-through.test.ts`
- `pnpm --filter @cmo/app exec vitest run test/cloudflare`
- `pnpm contracts`
- E2E: `pnpm exec e2e run tests/cloudflare-connect` against `pnpm dev`. Seeds a connection through `POST /api/test/cloudflare/connection` (dev and Preview only).
- By hand on the Preview: open Connections, find Cloudflare under the site group, paste a test token with Account read and Zone read, then ask the AI to list zones and to add a DNS record (it must ask for the tap).

## Review
- Codex (gpt-6-astra, high) reviewed the whole branch and found five issues: an upload-token read, Access policy writes, approvals surviving a same-kind reconnect, a disconnect racing a new save, and a lost rotated refresh token. All are fixed with tests. A focused recheck confirmed four fixed; the fifth now answers a double database failure as a reconnect, with a test.

## Checks run locally
Core tests, Worker tests for the Cloudflare routes and tools, catalog tests, web `app-targets` tests, typechecks for core, catalog, web and app, Biome on changed files, and `pnpm contracts` with no drift. Not run locally: the full suite, the e2e file (no dev server here), MCP Inspector and a live Cloudflare account.

## Screenshots
None yet. The screen needs a running app; screenshots come from the Preview.

## Follow-ups
- Register Marzigo's Cloudflare OAuth client (K39) and set `CF_OAUTH_CLIENT_ID` and `CF_OAUTH_CLIENT_SECRET` per environment (`docs/runbooks/rotate-secrets.md` lists the secret).
- Add the DNS, Workers and analytics scope ids once known. Until then a sign-in can read but not write.
- `apps/app/src/connector/instructions.ts` is at 1,999 of its 2,000 characters, so it does not name `cloudflare.run`. The AI finds it through `catalog_search`.
- Websites extras on top of `withCloudflare`: instant rollback, build logs, DNS for email, Web Analytics.

## Plan updates
- `plan/product/rate-card.csv`: add `cloudflare.accounts` and `cloudflare.run` (free); drop "(coming soon)" from `site.connect_cloudflare`.
- Tool contracts: new `cloudflare` family; `site.connect_cloudflare` is `release: launch`, `site_id` optional, output gains `account`, `needs_reconnect` and `note`.

## Spec questions
- Cloudflare's docs do not give the OAuth token lifetime, whether refresh tokens rotate, the exact scope ids for DNS, Workers and analytics, or whether the Builds API accepts OAuth tokens (`plan/research/18-website/website-architecture.md` lists the same gaps).
- `plan/research/13-composio/composio-capabilities.md` says Composio's Cloudflare app has 37 tools and cannot deploy Workers. Composio's docs now list 171 tools, with Worker deploy and build actions.
- Does revoking a replaced sign-in at Cloudflare end only that grant, or every grant of the same person for this client? The fake ends only that chain.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/574?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

## Split into
Only these merge. This umbrella stays open for the whole-diff review.
1. https://github.com/marzigo/marzigo/pull/585 connection by sign-in or API token (base main)
2. https://github.com/marzigo/marzigo/pull/586 the connect screen (base 1)
3. https://github.com/marzigo/marzigo/pull/587 the tools and the site link (base 1)

The token refresh now runs through the shared seam in `packages/core/src/mailbox/microsoft-tokens.ts`, which also gives Outlook and Google one retry when saving a renewed sign-in fails.


<!-- engineering-memory:change-description:end -->
