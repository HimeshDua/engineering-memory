<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-299",
  "title": "WordPress like CMSs capabilities with Zernio",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-299-cms-capabilities",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-299",
  "claimId": "5bec88c5-6497-4ff8-abc8-83cbc5bce737",
  "startedAt": "2026-12-23T15:44:12.0186003+05:00",
  "updatedAt": "2026-12-23T16:45:48.4270882+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No live work covers CMS gaps on Zernio: PR 537 is GitHub site edits from November, PR 845 is the welcome DM, and the historical records are finished connect, blog and store work this task builds on.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-299: WordPress like CMSs capabilities with Zernio

## Summary
<!-- engineering-memory:summary:start -->
Plan only, nothing built: full WordPress, WooCommerce, Shopify, Wix and Webflow support through Zernio, with one shared site abilities table, 3 new tools, 12 upgraded tools and 9 skill updates.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Owners on site builders get a manual fix list for page changes, WooCommerce stores are not supported although two tool descriptions say so, and blog tools refuse every Zernio blog id since v0.2.100.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
BLOG_ID in packages/core/src/store/blog.ts allows letters, digits, _ and - only, but Zernio v2 blog ids hold a dot (accountId.blogId). The test fake uses ids like 1, so tests pass. Read in code and spec, not seen on a live site.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Proposed, waiting for Himesh: reopen Wix and Webflow on Zernio for blogs beside Composio, because Composio has no Wix blog action
- Proposed, waiting for Himesh: deletes need the signed confirm link, take down is the default
- Proposed, waiting for Himesh: WooCommerce price changes stay blocked like Shopify, webhook blog waits for a customer ask
- Parked by Himesh on 2026-12-23, remind at the end of the five parts: a small Marzigo WordPress plugin, because Zernio refuses the Google title and meta description on WordPress and cannot change media library alt text, menus or redirects there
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
- Ran the blog id check on a v2 format id (refused) and the zernio_run policy over 101 blog and store calls (54 allowed, 27 no ownership check, 15 blocked, 5 routed). No tests, builds or live site checks.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T15:44:12.0186003+05:00 — Task claimed.
- 2026-12-23T15:44:13.1740489+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T15:54:41.9287194+05:00 — Research done and plan artifact created (private): https://claude.ai/artifact/Jc9bry55xrmzQvHCoRTS2V, local copy .tmp/plans/thecmo-299-cms/index.html
- 2026-12-23T15:54:46.4914820+05:00 — Waiting for questions and the go-ahead from Himesh. No branch or worktree created yet. Five parts planned, the blog repair first
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
