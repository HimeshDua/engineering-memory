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
  "updatedAt": "2026-12-23T18:38:16.8994686+05:00",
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
Plan only, nothing built. Second plan after four Opus reviews, in five parts: 1 blog tool repair as one pull request, 2 safe exact edits through Zernio, 3 audit feeds the edits, 4 direct WordPress connection if Himesh says yes, 5 Wix blogs.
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
- Second plan, 2026-12-23: the AI names the exact change and Marzigo applies it to a fresh read, with one yes for up to 10 changes, undo, and a read back after saving
- Second plan drops the site abilities table, the menus part, permanent delete, the webhook blog and Webflow changes. This replaces the four decisions proposed with the first plan
- Proposed, waiting for Himesh: connect WordPress directly with an application password from an Editor account, stored encrypted, after a security review
- Proposed, waiting for Himesh: Wix blogs on Zernio again for blogs only, and WooCommerce in its own ticket
- Proposed, waiting for Himesh: one throwaway WordPress site with Yoast for testing
- The direct WordPress connection can replace most of the parked Marzigo WordPress plugin. The plugin would still be needed for Rank Math and other SEO plugins
- Order changed on 2026-12-23: the direct WordPress connection is part 4, a separate later part, because Marzigo would store a password with that user full power. Himesh decides it. The WordPress plugin stays parked
- Part 1 rules: a failed article notice means not confirmed, so read the same article first and move its date, never create a second one. On Shopify never call unschedule for one article, offer a new date. Old WordPress text stays locked until a test site shows Zernio returns stored text
- Part 1 also closes a gap: zernio.run allows a Shopify page delete on a chat yes with no confirm link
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
- Four independent reviews (code, Zernio spec, site owner jobs, fresh design). Zernio docs support 25 of the 44 platform jobs in full, not 38
- WordPress 7.2 sandbox: saving stored text back keeps all blocks and saving rendered HTML back loses all 4. Yoast 29.1 description reaches the public page for posts and pages, the Google title saves (public output not shown). Media library alt text and scheduling with a category work for an Editor
- WordPress 7.2 sandbox: Rank Math answers 200 and saves nothing, All in One SEO did not save, menus and footer need an Administrator. No real site, Marzigo test or build was run
- Read in the Zernio v2 spec: blog.article.failed fires when an article is not live an hour after its time and it can still go live later. Unschedule takes only a blog id. On Shopify isPublished false leaves a schedule in place
- Read in our code: shopifyGoingLive says an article is saved as a draft when is_published is false, so a scheduled Shopify article would still go live after that reply
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T15:44:12.0186003+05:00 — Task claimed.
- 2026-12-23T15:44:13.1740489+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T15:54:41.9287194+05:00 — Research done and plan artifact created (private): https://claude.ai/artifact/Jc9bry55xrmzQvHCoRTS2V, local copy .tmp/plans/thecmo-299-cms/index.html
- 2026-12-23T15:54:46.4914820+05:00 — Waiting for questions and the go-ahead from Himesh. No branch or worktree created yet. Five parts planned, the blog repair first
- 2026-12-23T18:35:04.0702472+05:00 — Second plan created as a private page: https://claude.ai/artifact/5jSHSMKhboTH6ran6zR8yu. The first page is public now, so it was left unchanged
- 2026-12-23T18:35:04.7015567+05:00 — Review reports and sandbox scripts are in .tmp/plans/thecmo-299-cms/review-2. Waiting for the owner decisions and the go-ahead. No branch or worktree created
- 2026-12-23T18:38:16.8994686+05:00 — Private plan page updated with the four WordPress jobs after each part. Decision ids D1380 and D1381 are reserved for this ticket. Waiting for Himesh to say which part to build first
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
