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
  "updatedAt": "2026-12-23T20:26:50.9072847+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "No live work covers CMS gaps on Zernio: PR 537 is GitHub site edits from November, PR 845 is the welcome DM, and the historical records are finished connect, blog and store work this task builds on.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-299: WordPress like CMSs capabilities with Zernio

## Summary
<!-- engineering-memory:summary:start -->
Part 1 of 5 is built locally, not pushed: the blog tools post, schedule and move articles with real blog ids, never write a second copy of an article, never say draft while a Shopify schedule stays on, and a store or blog delete needs the owner tap on the confirm link. Parts 2 to 5 wait for approval.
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
- Himesh approved part 1 only on 2026-12-23 in the PR guidance chat (his words: Yes, all three). Push, PR and merge are not approved
- D1380: real two part blog ids, drafts on the site itself for WordPress, Wix and Webflow, a future time goes alone, a past time needs is_published true, a change sends only its own fields, store and blog deletes need the confirm link
- D1381: a new article with the same title on the same blog is refused while the first one waits or went live in the last 3 days. One Shopify schedule is never cancelled alone, a new time is offered
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Blog ids with a dot are accepted, and the test fake refuses made up ids
2. Drafts, schedules and past times follow the rules of each site
3. An article that failed or was not confirmed is read first and moved, never sent again as new
4. A scheduled Shopify article set to draft is refused with a new time offered, in place of a false draft reply
5. A delete on a store or a blog through zernio.run needs the owner tap
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- store.blogs, store.blog_post, zernio.run deletes, marzigo-blog-article skill 1.9.0
- packages/core/src/store, packages/core/src/approvals, apps/app/src/tools/store.ts, packages/catalog, packages/testing Zernio commerce fake
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Ran the blog id check on a v2 format id (refused) and the zernio_run policy over 101 blog and store calls (54 allowed, 27 no ownership check, 15 blocked, 5 routed). No tests, builds or live site checks.
- Four independent reviews (code, Zernio spec, site owner jobs, fresh design). Zernio docs support 25 of the 44 platform jobs in full, not 38
- WordPress 7.2 sandbox: saving stored text back keeps all blocks and saving rendered HTML back loses all 4. Yoast 29.1 description reaches the public page for posts and pages, the Google title saves (public output not shown). Media library alt text and scheduling with a category work for an Editor
- WordPress 7.2 sandbox: Rank Math answers 200 and saves nothing, All in One SEO did not save, menus and footer need an Administrator. No real site, Marzigo test or build was run
- Read in the Zernio v2 spec: blog.article.failed fires when an article is not live an hour after its time and it can still go live later. Unschedule takes only a blog id. On Shopify isPublished false leaves a schedule in place
- Read in our code: shopifyGoingLive says an article is saved as a draft when is_published is false, so a scheduled Shopify article would still go live after that reply
- Part 1: typecheck clean in core, catalog, adapters, testing and app (source and tests), Biome clean on edited files, skills index and docs checks pass, 0 breaking contract changes. No tests were run locally and nothing was tried on a real site
- Independent Opus review of part 1: one test that would fail in CI, two holes in the second copy guard (an older article with the same title, two calls at the same moment) and nine small ones. All fixed. No tenancy leak, approval binding break or scope creep found
- Second look by the same reviewer: the race is closed. One more test seed was wrong and a few edge cases remained, all fixed after it. Those last small fixes were checked by types and lint only. The branch merges cleanly with origin/main on 2026-12-23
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
- 2026-12-23T20:12:12.9912071+05:00 — Part 1 built on feat/thecmo-299-cms-capabilities. One independent Opus review is running before the commit
- 2026-12-23T20:22:18.6036836+05:00 — Review findings fixed: the guard now runs after the article has its own row in the change log. The same reviewer is rechecking the reworked guard and its tests
- 2026-12-23T20:26:43.7355719+05:00 — Part 1 committed locally as a37da0b59 on feat/thecmo-299-cms-capabilities, not pushed, no PR. Waiting for the yes from Himesh to push and open a draft PR, then CI runs the tests for the first time
- 2026-12-23T20:26:47.3098539+05:00 — Follow-ups: store_blogs does not list Shopify drafts held outside the store, the second copy check does not cover a Shopify store connected as an app, the marzigo-website skill still says the blog tools do not reach Wix and Webflow, try one Shopify title change and one schedule on a real store
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned: THECMO-299: Repair the blog tools (part 1). Real blog ids work, drafts and times follow each site, a failed or unconfirmed article is read first and never sent twice, one Shopify schedule gets a new time in place of a false draft reply, and store or blog deletes need the owner tap. Test: CI, then one post, schedule and move on a real WordPress and Shopify blog.
<!-- engineering-memory:change-description:end -->
