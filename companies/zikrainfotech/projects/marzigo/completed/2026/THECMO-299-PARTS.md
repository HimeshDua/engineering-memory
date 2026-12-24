<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-299-PARTS",
  "title": "CMS capabilities: exact page edits and Wix blogs (parts 2 and 5)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "record/thecmo-299-parts",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-299-parts-record",
  "claimId": "83477a33-94fc-46cf-931b-2f0b701e8224",
  "startedAt": "2026-12-24T15:50:27.7269343+05:00",
  "updatedAt": "2026-12-24T15:51:33.5555014+05:00",
  "completedAt": "2026-12-24T15:51:33.5555014+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Record only, no branch or worktree of its own: THECMO-299 closed when PR 856 merged and is read-only, so this carries the outcome of its PRs 861 and 862. THECMO-220 (welcome message), THECMO-314 (answers for visiting AI agents), PR 537 and PR 843 are other work",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-299-PARTS: CMS capabilities: exact page edits and Wix blogs (parts 2 and 5)

## Summary
<!-- engineering-memory:summary:start -->
Owners can fix exact words, links, alt text and titles on pages that are already on their site, with one yes and an undo, and a Wix blog connects again as Wix Blog. The text of WordPress pages stays switched off until it passes on a real site.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
To fix one link on a page, an AI had to send the whole text back, which can drop or rewrite the rest. The Wix app that D846 brought back has no action for blog articles, so an owner on Wix could not publish one.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
There was no tool for a small change to a page that is already on the site, and the blog tools had no way to connect a Wix blog.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1384: small changes to a page or article already on the site go through exact edits (store.pages, store.content_edit), so an AI never sends the whole text back
- D1385: an article takes a Library picture as its cover, pinned to the version the owner saw
- D1388, approved by the owner on 2026-12-23: Wix Blog comes back on its own tile, about 2 dollars a month for each connected Wix site. It changes D846 for Wix blogs only
- The switch store.wordpress_text stays off in every environment until the edits pass on a real WordPress site. WordPress titles and all Shopify edits are open
- Owner, 2026-12-24: a person with WordPress experience does the real-site test, not an agent
- Part 4 (direct WordPress connection) stays on hold by the owner, and the WordPress plugin stays parked. Yoast descriptions, Google titles and media library alt text wait for one of them
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The first full CI run on PR 861 failed on one app test of 5238. The test expected other words for an empty alt text in an undo than the first preview uses. The code was right, so only the test changed (2936e6536)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Tools: store.pages (new), store.content_edit (new), store.blog_post covers, zernio.run page changes, apps.find and apps.connect for Wix blogs
- Code: packages/core/src/store/html-edit.ts, packages/core/src/store/content.ts, packages/core/src/zernio-run/policy.ts, packages/core/src/apps/directory.ts, apps/app/src/tools/apps.ts, apps/app/src/tools/schedule.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 861 at 2936e6536 and PR 862 at 66d8aab4f: typecheck, lint, tests and build, Preview, MCP Inspector and e2e all green in CI before each merge
- No Vitest or e2e ran locally, by the owner's rule. Types, Biome, contracts and the skills check ran locally
- Staging runs f867f43a7: store.pages and store.content_edit are found in search, and a search for a Wix blog names Wix Blog with the Connections page
- Not tested: no WordPress site, Shopify store or Wix blog is connected in either staging business, so no page or blog edit ran on a real site. The Wix Blog tile was not seen on screen, because staging needs the owner's sign-in
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T15:50:27.7269343+05:00 — Task claimed.
- 2026-12-24T15:50:29.5952208+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T15:50:50.0136439+05:00 — PR 861 (part 2) merged into main as 9b562d12d on 2026-12-24: https://github.com/marzigo/marzigo/pull/861
- 2026-12-24T15:50:50.7967623+05:00 — PR 862 (part 5) merged into main as f867f43a7 on 2026-12-24: https://github.com/marzigo/marzigo/pull/862
- 2026-12-24T15:50:51.5315750+05:00 — Parts 1, 2, 3 and 5 are all in main and on staging, not released
- 2026-12-24T15:50:52.2732653+05:00 — Round 1 of the real-site test was handed to the owner as a message to send: connect a test site, read a page, change a title and undo it, make a draft and a scheduled post
- 2026-12-24T15:50:53.0463941+05:00 — Next after round 1 passes: the owner asks to turn store.wordpress_text on for staging, then round 2 tests words, links and alt text on pages
- 2026-12-24T15:50:53.7672210+05:00 — Follow-ups: the blog list does not show Shopify drafts held outside the store, the second copy check does not cover a Shopify store connected as an app, and the site audit stops counting at 20 pages for one broken link
- 2026-12-24T15:50:54.4967634+05:00 — Open: an after screenshot of the Wix Blog tile for the weekly demo, from the owner
- 2026-12-24T15:51:30.1042756+05:00 — Correction to fix 1: it was the last failing CI run on PR 861 (776eb51b3), not the first. Earlier runs failed on a type error, a tool description and an old skill check
- 2026-12-24T15:51:33.5555014+05:00 — Task closed as completed: PRs 861 and 862 are merged with every check green. Record only: no branch or worktree of its own. The real-site test is with a person the owner picks
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
