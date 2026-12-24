<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AUDIT-BOT-CHECK",
  "title": "Site audit and page reader: never take a host's bot check for the page",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/audit-bot-check",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/audit-bot-check",
  "claimId": "b0414098-3f0b-4443-8ac2-74dd0a274801",
  "startedAt": "2026-12-24T18:52:04.8822851+05:00",
  "updatedAt": "2026-12-24T14:42:43Z",
  "completedAt": "2026-12-24T14:42:43Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier audit rounds are merged and cover the plain crawler and Cloudflare and AWS bot checks. This one covers SiteGround's bot check and a bot check returned by the page browser.",
  "changeRequest": {
    "provider": "github",
    "id": "878",
    "url": "https://github.com/marzigo/marzigo/pull/878",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/audit-bot-check",
    "title": "THECMO-344: Stop reading a host's bot check as the page in site audits",
    "updatedAt": "2026-12-24T14:42:46Z",
    "mergedAt": "2026-12-24T14:42:43Z",
    "closedAt": "2026-12-24T14:42:43Z"
  }
}
engineering-memory:metadata:end -->

# AUDIT-BOT-CHECK: Site audit and page reader: never take a host's bot check for the page

## Summary
<!-- engineering-memory:summary:start -->
Site audits no longer take a web host's bot check screen for the page, so healthy pages are not reported as noindex. ProjectOS ticket THECMO-344.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A JavaScript site audit reported 8 healthy pages of a customer's site as noindex, plus false canonical, sitemap and became-noindex findings: 35 of 117 findings were false.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
crawlChunk replaced the good plain HTML with whatever the browser returned. The host (SiteGround) sent the browser its Robot Challenge Screen, which carries its own noindex. The browser reply has no headers, and the detector knew only Cloudflare and AWS WAF headers.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1406: one shared detector (packages/adapters/cloudflare/bot-check.ts), headers for plain fetches and script, title, address and status marks for drawn pages.,Keep the plain HTML when the browser gets a bot check, a refusal or an error, and list the page as render_refused (info) or render_failed.,A bot check answer returns no body, so every reader treats it as not read.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Audit keeps the plain HTML when the browser is turned away or fails.,web.read and brand.from_website stop with reason bot_check and never return the screen as page text.,A plain fetch that gets a bot check returns no body, and its own noindex is ignored.,Changes since the last audit: a page drawn once and read as plain HTML once is not compared, and a problem on a page the last audit could not read is not called new.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- seo.audit, web.read, brand.from_website, seo.ai_site_check and the first report website read.,Known limit: web.screenshot and web.pdf can still show a bot check, because the browser service returns only the file.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passes for adapters, core, testing, workflows, jobs and app, tests included; Biome passes on the changed files.,Detector probe on 8 real captured pages gave the right answer each time, and 2 MB hostile pages take 5 to 10 ms (the first regex took 23 seconds and was fixed).,New tests are written but not run locally; CI runs them after a push.
- Independent read-only review by Opus found two false-row cases in the audit comparison; both fixed and confirmed with a direct probe of diffAudits, controls included.
- CI passed on 891938ea7: check job, Preview, MCP Inspector and e2e. The first draft run failed on a slow test fake, fixed in 891938ea7.,The CI result was based on main before PR 866, so the merged code was typechecked locally in five packages before the merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T18:52:04.8822851+05:00 — Task claimed.
- 2026-12-24T18:52:06.1082450+05:00 — Serves goal G2: Make SEO results accurate
- 2026-12-24T19:10:15.0359516+05:00 — Committed locally as 960474e1c on fix/audit-bot-check. Not pushed, no pull request yet: waiting for the owner to approve the push.
- 2026-12-24T19:43:18.0836720+05:00 — PR 878 merged to main as 629a8fbcf with a merge commit. Not released. Left: after a release a person reruns a JavaScript audit on the site that reported this.
- 2026-12-24T14:42:43Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-344. Decision: D1406.

## Problem
A JavaScript site audit reported 8 healthy pages of a customer's site as noindex. In that audit, 35 of 117 findings were false.

The plain read got every page. The host then showed Marzigo's browser a bot check screen, which carries its own noindex. The audit kept that screen in place of the page.

## What changed
- **Site audit:** keeps the plain HTML when the browser gets a bot check, a refusal or an error. Lists a page that turned the browser away as `render_refused` (info).
- **Bot check detector:** one shared file, `packages/adapters/cloudflare/bot-check.ts`, knows the SiteGround, Cloudflare and AWS WAF checks.
- **Plain reads:** a bot check returns no page text, and its own noindex is ignored.
- **`web.read` and `brand.from_website`:** stop with the reason `bot_check`.
- **Changes since the last audit:** a page drawn in one audit and read as plain HTML in the other is not compared for text and tags. A problem on a page the last audit could not read is not called new.

## How to test
- CI runs the new tests in `packages/adapters`, `packages/core` and `apps/app`.
- After the release, a person runs a JavaScript audit on the site that reported this.

Checked locally: typecheck for adapters, core, testing, workflows, jobs and app; Biome on the changed files; the detector on 8 real pages; the audit comparison run directly on the review's cases. No test suite was run locally.

## Good to know
- The first audit of a site after the release may list the old false findings as fixed, once.
- A screenshot or a PDF can still show a bot check, because the browser service returns only the file.

No screens changed. Follow-ups: none. Spec questions: none.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/878?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
