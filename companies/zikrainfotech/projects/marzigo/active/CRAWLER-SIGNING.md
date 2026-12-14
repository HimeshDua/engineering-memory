<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CRAWLER-SIGNING",
  "title": "Sign site audit crawler requests with Web Bot Auth",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/site-audit-web-bot-auth",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "ae7fbf68-8d2d-4ff0-af28-329a5437c6cb",
  "startedAt": "2026-12-14T17:07:11.6208441+05:00",
  "updatedAt": "2026-12-14T17:49:06.3133437+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "New feature: Ed25519 request signing and a public key directory for the crawler, planned and approved 14 Dec; SITE-AUDIT-STAGING-FIXES is a separate unpushed fix branch; launch PRs 715-719 do not touch the crawler",
  "changeRequest": {
    "provider": "github",
    "id": "721",
    "url": "https://github.com/marzigo/marzigo/pull/721",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/site-audit-web-bot-auth",
    "title": "Site audit: sign crawler requests with Web Bot Auth (D1100)",
    "updatedAt": "2026-12-14T12:33:30Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CRAWLER-SIGNING: Sign site audit crawler requests with Web Bot Auth

## Summary
<!-- engineering-memory:summary:start -->
Sites that check Web Bot Auth signatures can now verify that a site audit request really comes from Marzigo, once the owner sets the signing key and registers it with Cloudflare.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sites behind strong bot checks (2 of 3 Shopify stores, nytimes.com) answer the audit crawler from Cloudflare's network with a bot check, so those audits read nothing; a plain user agent cannot prove it is Marzigo.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The crawler sent only User-Agent and Accept, which anyone can copy; no signature and no public key existed, so Cloudflare and sites had no way to verify the crawler.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1100: plain quoted Signature-Agent (Cloudflare form) set to APP_ORIGIN; 60 s expiry, fresh 64-byte nonce,Own Web Crypto code, not the web-bot-auth npm package (outside the stack list),No key, mismatched key or non-https origin leaves requests plain with a warning; never fails a read,Task id CRAWLER-SIGNING because SITE-AUDIT-WEB-BOT-AUTH matched the branch name as exact overlap
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Ed25519 signer and signing fetch in packages/adapters/cloudflare/web-bot-auth.ts: Signature-Agent, Signature-Input, Signature per redirect hop, only under the crawler user agent,Wired into auditNet (Workflow, compare mode, nightly smoke), AI site check, AI files, first report and setup form website reads,Public key directory route on cmo-app at /.well-known/http-message-signatures-directory, signed with @authority;req,CRAWLER_SIGNING_KEY in secrets-map (app, jobs), pnpm crawler-key script, runbook docs/runbooks/crawler-signing.md, /crawler page section
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Golden test: signer reproduces Cloudflare published example Signature byte for byte (RFC 9421 test key); RFC 8037 thumbprint vector passes,Live: signed request to crawltest.com/cdn-cgi/web-bot-auth answered 401 unknown key (format accepted), unsigned 400,adapters web-bot-auth + crawl 25/25; app crawler-keys, ai-visibility, first-report, business-routes, picks 76/76; jobs site-audit + first-report 26/26,tsc clean for adapters (src and test), workflows, testing, app (src and test), jobs (src and test); Biome clean on touched files
- PR 721 check job (Typecheck, lint, test and build) passed on 1c2c141e1
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T17:07:11.6208441+05:00 — Task claimed.
- 2026-12-14T17:07:12.4044561+05:00 — Serves goal G2: Make SEO results accurate
- 2026-12-14T17:07:23.2954489+05:00 — Task rebound: Built in the existing site-audit-access session worktree on branch feat/site-audit-web-bot-auth from origin/main
- 2026-12-14T17:49:06.3133437+05:00 — Draft PR 721 open and green; waiting on owner key setup (staging then production) and Cloudflare Verified Bots submission
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Sites behind strong bot checks can now verify that a site audit request really comes from Marzigo (Web Bot Auth, D1100).

- Every https request under the crawler's name (`Marzigo-SiteAudit/1.0`) carries `Signature-Agent`, `Signature-Input` and `Signature` when the Worker has `CRAWLER_SIGNING_KEY`. Ed25519 over `("@authority" "signature-agent")`, 60 s expiry, fresh nonce, `tag="web-bot-auth"`, one signature per redirect hop for that hop's host. Plain http requests are never signed, so no signature crosses the network in clear.
- Signed reads: site audits (crawl, link checks, compare mode), the nightly smoke run, the AI site check, AI files, and the website read for the first report and the setup form. Public reads (D815) are never signed.
- cmo-app serves the public key at `/.well-known/http-message-signatures-directory` (JWKS with `kid`, signed with `("@authority";req)` for 5 minutes and cached for the same 5 minutes). No key: 404.
- No key, a key that cannot sign, or a non-https `APP_ORIGIN` leaves requests plain with a warning log. A read never fails because of signing.
- `pnpm crawler-key` makes a key. `docs/runbooks/crawler-signing.md` covers the vault, the live check, Cloudflare's form and key rotation.
- `/crawler` is unchanged on purpose: it describes signatures only once production has a key (runbook step).

## Why

The 14 Dec staging rerun found allbirds.com and deathwishcoffee.com (Shopify) and nytimes.com sending a bot check from Cloudflare's network. A user agent can be copied, so no name gets past these checks. Signed requests plus Cloudflare's Verified Bots program are the honest way through.

## How to test

- `pnpm test --filter @cmo/adapters` (web-bot-auth, crawl), `@cmo/app` (crawler-keys, ai-visibility, first-report, business-routes), `@cmo/jobs` (site-audit, first-report).
- Run locally on the branch after merging main: typecheck clean for adapters, workflows, app and jobs (source and tests); adapters 26/26, app 64/64, jobs 26/26 on the test files above. Full `pnpm check` is left to CI.
- The golden test signs Cloudflare's published example request and gets their exact `Signature` value.
- Live format check (done locally with the public RFC 9421 test key): Cloudflare's checker `https://crawltest.com/cdn-cgi/web-bot-auth` answered 401 "unknown public key" for our signed request (format accepted) and 400 for an unsigned one.

## Owner steps (after merge)

1. Staging: `pnpm crawler-key`, put the private line in the vault as `CRAWLER_SIGNING_KEY` under `/workers/app` and `/workers/jobs`, wait for the syncs.
2. Open `https://staging.marzigo.com/.well-known/http-message-signatures-directory`: 200 with the key id.
3. Audit `https://crawltest.com/cdn-cgi/web-bot-auth` from staging: "HTTP 401" in the reason means signed and well formed.
4. Production: same with its own key. Then submit `https://marzigo.com/.well-known/http-message-signatures-directory` in Cloudflare's Bot Submission Form (Request Signature).
5. After approval, add the signature section to `/crawler` (runbook step 4) and rerun allbirds.com, deathwishcoffee.com and nytimes.com from production.

## Follow-ups

- `.dev.vars.example` should list `CRAWLER_SIGNING_KEY` (optional locally). Not edited here.
- Add `pnpm crawler-key` to the CLAUDE.md commands table as person-only (it prints a private key), like `pnpm secret`.
- On staging, check that a well-formed signature with a key Cloudflare has not registered gets no worse treatment than an unsigned request (review note; not checked yet).

## Review

Opus (high) review: no P1. Fixed: sign https only, cache the directory as long as its signature, keep `/crawler` quiet until production signs.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799843610&installation_model_id=444514&pr_number=721&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F721&variant=show_it_working&signature=8557c6e51ca6949c083f63a9f3d1fa1984aa0efd4e65dd691db31dd397c4db3c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/721?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
