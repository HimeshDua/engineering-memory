<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-299",
  "title": "WordPress like CMSs capabilities with Zernio",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-299-cms-capabilities",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-299",
  "claimId": "5bec88c5-6497-4ff8-abc8-83cbc5bce737",
  "startedAt": "2026-12-23T15:44:12.0186003+05:00",
  "updatedAt": "2026-12-23T22:56:35.0414099+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "No live work covers CMS gaps on Zernio: PR 537 is GitHub site edits from November, PR 845 is the welcome DM, and the historical records are finished connect, blog and store work this task builds on.",
  "changeRequest": {
    "provider": "github",
    "id": "856",
    "url": "https://github.com/marzigo/marzigo/pull/856",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-299-cms-capabilities",
    "title": "THECMO-299: Repair the blog tools (part 1)",
    "updatedAt": "2026-12-23T16:12:04Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- Himesh on 2026-12-23: push part 1, open the draft PR, then work on the other parts. No merge approved, and no push approved for parts 2 to 5
- The text of WordPress pages stays off in every environment (release_flag store.wordpress_text) until the edits pass on a real WordPress site. Titles on WordPress and all edits on Shopify are open
- A page edit cannot run as a timed job, because the yes for a timed job may cut a long preview short
- On WordPress an address with a page above it is answered with the match and its id, because the site does not say which page sits under which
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
- PR 856 (part 1): every check passed on its first full run, e2e, Preview and MCP Inspector included
- Part 2: types, lint, contracts, docs and skills checks pass on this machine. No tests run yet, CI runs them after a push. Two independent reviews are running
- Parts 2, 3 and 5: types, lint, contracts, docs and skills checks pass on this machine. No tests run yet, CI runs them after a push
- Part 2: a safety review found ten faults, all fixed in 4c7f1817b. An independent recheck of the fixes is running
- Part 3 and part 5: one independent review each, findings fixed
- Part 2: an independent recheck found 11 more faults, all fixed in 574e3d815. Types, lint, skills, docs and contracts pass for parts 2 and 5. No tests run yet, CI runs them after a push
- Part 2: a third narrow review found 2 more faults, both fixed in b886e7edf (an article the site altered could not be undone, and a wrong cannot-undo line). Types, lint, skills and contracts pass for parts 2 and 5. No tests run yet, and nothing tried on a real site
- Before the push: all three branches merge cleanly with main at a08496f85, and main changed no file that they change. CI runs the tests now, no result yet
- PR 860: types with the test files, lint, skills, docs and contracts pass. A script ran the real picture code: a 200 KB address takes 36 ms, and an ordinary 40 page site gives about 19,000 characters. CI runs the tests
- PRs 861 and 862: types with the test files, lint, skills, docs and contracts pass, with 0 breaking changes. The page text rule and all 1,141 skill check cases pass as local scripts. CI on the new heads is not finished. Nothing was tried on a real site
- PR 861 at d8496a3e1: 28 sample edits in a script on the real code came out right and undo to the same characters. Types, lint, docs, skills and contracts pass. Nothing was tried on a real WordPress, Shopify or Wix site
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
- 2026-12-23T20:47:05.1415259+05:00 — Part 1 pushed as draft PR 856 after a merge of main. CI watched. Parts 2 to 5 start now
- 2026-12-23T21:15:22.3075641+05:00 — Part 2 committed locally as a48ae23f0 on feat/thecmo-299-safe-edits, not pushed: store.pages and store.content_edit make up to 10 exact changes on one yes, with an undo, and store.blog_post takes a Library cover
- 2026-12-23T21:15:24.3623053+05:00 — Part 3 committed locally as 8fc9cabb1 and 25a47711a on feat/thecmo-299-audit-fixes, not pushed: the site audit names the pages that hold each broken link and the pictures with no alt text
- 2026-12-23T21:15:25.9241605+05:00 — Part 5 started on feat/thecmo-299-wix-blogs, cut from part 2. Part 4 stays on hold by Himesh, with a design note only
- 2026-12-23T21:30:56.5324419+05:00 — Part 2 fixes committed locally as 4c7f1817b, not pushed: the approval shows every old and new value, each page is read again right before its write, one change at a time per site, and the undo survives a site that alters what it saves
- 2026-12-23T21:30:57.7752175+05:00 — Part 3 fixes committed locally as 64af39b75, not pushed
- 2026-12-23T21:30:58.7960456+05:00 — Part 5 committed locally as 044d5d662 with part 2 merged in, not pushed: a Wix blog connects again as Wix Blog, about 2 dollars a month per site, which changes D846 for Wix blogs only
- 2026-12-23T21:41:20.8253859+05:00 — Part 2 fixes committed locally as 574e3d815 and merged into part 5 as b95eea114, not pushed. The push of parts 2, 3 and 5 waits for a yes from Himesh
- 2026-12-23T21:41:22.4929873+05:00 — Part 2 and PR 859 both change the row count in the catalog validator test: whichever merges second sets 276 and rebuilds the generated files
- 2026-12-23T21:46:42.3199847+05:00 — Part 2 is ready at b886e7edf, part 5 at 9559245b8, part 3 at 64af39b75. All merge cleanly with main at ed8a0e5ce. The push of the three waits for a yes from Himesh
- 2026-12-23T21:58:46.2282020+05:00 — Himesh said "Push all three". Draft PRs opened: 860 (part 3, D1386, merges at any time), 861 (part 2, D1384 and D1385, after 856), 862 (part 5, D1388, after 861). No merge is approved
- 2026-12-23T21:58:48.8084230+05:00 — Decision numbers and their sentences are in each PR text and were sent to the session that keeps the shared list. No other open PR uses them
- 2026-12-23T22:11:42.7688853+05:00 — PR 860: the review findings (one P1, six P2 and the small ones) are fixed in cc6363351 and pushed. A long picture address could freeze the crawl
- 2026-12-23T22:11:46.2459053+05:00 — PRs 861 and 862: CI failed on one type error in a test file, fixed in d4aa25319 and 9e39ea0cf. Their reviews are still running
- 2026-12-23T22:36:02.8145205+05:00 — PR 861: the review findings are fixed and pushed (83d8a48fd). zernio.run can no longer overwrite page text, an undo shows what comes back, and the word match reads whole words
- 2026-12-23T22:36:07.5389787+05:00 — PR 862: the review findings are fixed and pushed (dbcddd1ca). The account is called Wix Blog everywhere, and the Popular view, a search inside the Wix app and apps.connect lead to it. A timed edit keeps its warnings whole
- 2026-12-23T22:36:11.2787834+05:00 — CI failed on PR 861 for two causes: the words for now in a tool description, and a website skill check that still looked for old sentences. Both fixed on 861 and 862
- 2026-12-23T22:45:22.1206877+05:00 — Part 3 (PR 860, D1386) is merged into main as 478ef3c29. Not released
- 2026-12-23T22:45:24.6174016+05:00 — Part 2 (PR 861, D1384 and D1385) passed its review on d8496a3e1. It refuses a word or a price that a tag splits in two. It is a draft until its CI check is green, and merges after PR 856
- 2026-12-23T22:45:26.7919436+05:00 — Part 5 (PR 862, D1388) passed its review on 2170558bf. It takes PR 861 in once that is green, merges after it, and stays a draft until the owner answers on bringing Wix Blog back
- 2026-12-23T22:45:28.7942573+05:00 — Part 4 (direct WordPress connection) is on hold by the owner. This record is linked to PR 856 and closes when that merges, so the state of the other parts is written here before it
- 2026-12-23T22:56:32.4260101+05:00 — Part 1 (PR 856) is merged into main as 57adcb952. Not released
- 2026-12-23T22:56:35.0414099+05:00 — The owner approved D1388 on 2026-12-23: Wix Blog comes back, at about $2 a month for each connected Wix site. The owner also asked to merge PRs 861 and 862 once every check on them is green
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Marzigo refused every real blog id, so posting, scheduling and reading articles failed on every connected blog. This repairs the blog tools. It is part 1 of 5 for THECMO-299.

## What changed

| Before | Now |
|---|---|
| A blog id with a dot in it was refused, and every real one has a dot | Real ids work. The test fake refuses any other shape, because made-up ids hid this |
| A new draft on WordPress, Wix or Webflow stayed outside the site | The draft is on the site itself |
| Moving an article's time meant sending the whole article again | A change sends only the fields it names |
| An article reported as failed could be posted a second time | Marzigo reads the first one and refuses a second copy, also when two calls run at the same moment |
| Saving one scheduled Shopify article as a draft answered "saved as a draft" while the schedule stayed on | It says the article is still scheduled and offers a new time |
| `zernio.run` could delete a store page on a typed yes | A delete on a store or a blog needs the owner's tap on the confirm link |

Reasons are in D1380 (ids, drafts, times, deletes) and D1381 (second copies).

## How to test

1. CI: the new cases are in `store-blogs.test.ts`, `store-blog.test.ts`, `pass-through.test.ts` and `zernio-run.test.ts`.
2. On a real WordPress or Shopify blog: post an article, schedule one, then move its time with `article_id` and `publish_at` only.
3. On Shopify: ask to turn one scheduled article into a draft. The answer offers a new time and changes nothing.

## Checked so far

- Typecheck and Biome on the edited packages, the skills index, the docs entries, and 0 breaking contract changes.
- One independent review and a recheck of the second-copy guard. Its findings are fixed.
- No tests ran before this push, and nothing was tried on a real site.

No screenshots: no screen changed.

## Follow-ups

- `store.blogs` does not list Shopify drafts that are held outside the store.
- The second-copy check does not cover a Shopify store connected as an app.
- The `marzigo-website` skill still says the blog tools do not reach Wix and Webflow.

## Spec questions

- The posting service's docs do not say what Shopify does with a change that names no state. Marzigo sends the state the article has. One title change on a real scheduled Shopify article would settle it.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800632782&installation_model_id=444514&pr_number=856&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F856&variant=prove_it_works&signature=d7f6116a1382591c1c6caed366ffe278cacf3c61c6fa1ecb10a2ec6517db42bf"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/856?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
