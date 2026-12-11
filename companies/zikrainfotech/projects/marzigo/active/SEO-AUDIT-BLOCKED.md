<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SEO-AUDIT-BLOCKED",
  "title": "Explain blocked site audits and give the crawler a public identity",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "seo/audit-blocked",
  "worktree": "/home/hems/projects/marzigo/.worktrees/seo-audit-blocked",
  "claimId": "2dda9bef-c08d-4361-9f34-3962b3553ef6",
  "startedAt": "2026-12-11T20:09:52.7742331+05:00",
  "updatedAt": "2026-12-11T20:42:09.8590097+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 537 and 675 touch no site-audit or crawler files; 675 adds other www pages and sitemap.xml.ts, which this task leaves alone; existing audit/* branches are about a connector audit, not seo.audit",
  "changeRequest": {
    "provider": "github",
    "id": "707",
    "url": "https://github.com/marzigo/marzigo/pull/707",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "seo/audit-blocked",
    "title": "Explain blocked site audits and give the crawler a public identity",
    "updatedAt": "2026-12-11T15:25:54Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SEO-AUDIT-BLOCKED: Explain blocked site audits and give the crawler a public identity

## Summary
<!-- engineering-memory:summary:start -->
When a host turns away the site audit, owners get a plain explanation and what to ask their host, and hosts can look up the Marzigo crawler on a public page.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
feelgoodtx.com audit failed three times with HTTP 520; the reason gave no explanation, Claude blamed Cloudflare (site is on SiteGround), and the crawler user agent had no info URL.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No host lookup: nameservers show DNS provider, not who refused us; report observed status and time only.,52x reason keeps the COULD_NOT_REACH prefix so whose_error stays cmo.,Ask hosts to allow the user agent, not to disable bot protection. D1072 reserved.,Astra gpt-6.2-astra medium plan review found real issues (attribution, whose_error prefix); plan revised before build.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Core site-audit 49/49, jobs site-audit 7/7, app seo-audit 16/16, adapters crawl 15/15, astro check, core tsc, biome touched files.,Not run: /crawler e2e, Lighthouse, axe (left for Preview), full pnpm check.,Codex gpt-6.2-sol medium review found 4 real issues (wrong request time, unproven 52x cause, robots overpromise, no round-trip test); all fixed in 48ebb14ac. Lead fixed page copy (any user can audit; old brand name removed).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T20:09:52.7742331+05:00 — Task claimed.
- 2026-12-11T20:42:09.8590097+05:00 — Draft PR 707 pushed at 48ebb14ac; needs /crawler screenshots and e2e on Preview before ready.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A client's site audit failed three times with HTTP 520, and the AI guessed that Cloudflare was to blame. The site is on SiteGround. The team then asked the host to switch off all bot protection, which also removes the site's protection against login attacks.

- **A plain 52x reason.** The reason now says what we saw and when, and what to ask the host:
  > Marzigo's audit could not reach this site (HTTP 520 at 14:25 UTC on 10 Dec 2026). A 52x answer means the connection to the site's server failed or was cut. Nothing was found wrong with the site. Ask your host to check their logs at that time and, if their security layer turned the crawler away, to allow the Marzigo-SiteAudit crawler: marzigo.com/crawler
- **The time is exact.** It is the time of the request whose status the reason reports.
- **Nothing else changes.** The reason keeps its `COULD_NOT_REACH` start, so `whose_error` stays `cmo`. Other failure reasons do not change, and no host is named or guessed.
- **A user agent hosts can look up:** `Mozilla/5.0 (compatible; Marzigo-SiteAudit/1.0; +https://marzigo.com/crawler)`. Both robots.txt tokens still match (D194).
- **A new public page, `/crawler`.** It explains what the crawler does, how to spot it, how robots.txt applies (including when robots.txt cannot be read), how to allow or block it, and a message to send a host. It also warns that anyone can copy a user agent.

There are no schema, catalog, contract or skill changes. See D1072.

## How to test

- `packages/core` site-audit tests cover the dual 520 failure, the start-page-only 520, and the time of the reported request when the clock advances between requests.
- The `apps/jobs` site-audit test covers the stored reason round trip.
- The `apps/app` seo-audit test checks the full stored reason and `whose_error: "cmo"` on read.
- `packages/adapters` crawl tests check the user agent and both robots tokens.
- **Preview:** open `/crawler`, and run `tests/landing/crawler.e2e.ts`, `pnpm lighthouse` and axe against it.

## Checks run locally

- Core site-audit: 49/49 pass.
- Jobs site-audit: 7/7 pass.
- App seo-audit: 16/16 pass.
- Adapters crawl: 15/15 pass.
- `astro check` passes.
- Core `tsc` passes.
- Biome passes on the touched files.
- One independent review by Codex (gpt-6.2-sol, medium) found 4 issues: wrong time, an unproven cause, robots.txt overpromise and a missing round-trip test. All 4 are fixed.
- Not run locally: the e2e test, Lighthouse, axe, full `pnpm check`.

## Screenshots

To add from the Preview: `/crawler` in light and dark, at 375 px and on desktop.

## Follow-ups

- Add `/crawler` to the sitemap and footer once PR 675 (which edits `sitemap.xml.ts`) merges.
- Requests from Browser Run (JavaScript audits) do not carry the new user agent yet.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799594753&installation_model_id=444514&pr_number=707&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F707&variant=test_this_pr&signature=4d61ce158dc511053a26ec2e676d52d6592cdd7892ae17029a07c8d4691203f8"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-light.svg"><img alt="Test this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark-3x.png" width="114" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/707?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
