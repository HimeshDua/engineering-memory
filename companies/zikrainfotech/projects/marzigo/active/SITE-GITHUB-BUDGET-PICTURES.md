<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-GITHUB-BUDGET-PICTURES",
  "title": "Website tools: honest GitHub rate-limit waits, fewer GitHub reads, and build-optimized pictures",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/site-github-budget-pictures",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-github-budget",
  "claimId": "824a089b-71ba-4d1e-94e3-76683d8d0bf8",
  "startedAt": "2026-12-21T22:10:21.4942371+05:00",
  "updatedAt": "2026-12-21T17:36:59Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are merged earlier site work (D1063 pictures, D1280 rate-limit errors, D1323 rebuild). This adds the reset-based wait, shared busy flag, sha caching and src/ pictures, none of which exist on main.",
  "changeRequest": {
    "provider": "github",
    "id": "829",
    "url": "https://github.com/marzigo/marzigo/pull/829",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/site-github-budget-pictures",
    "title": "Website tools: wait for GitHub's reset, read GitHub less, and add blog covers under src (D1324, D1325)",
    "updatedAt": "2026-12-21T17:36:59Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SITE-GITHUB-BUDGET-PICTURES: Website tools: honest GitHub rate-limit waits, fewer GitHub reads, and build-optimized pictures

## Summary
<!-- engineering-memory:summary:start -->
Website tools wait until GitHub really frees up (one shared pause for every business) and read GitHub far less; the AI can add blog covers where Astro keeps them, proven on the post page; posts dated ahead are checked live after their day.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sadia 2026-12-21 Castle Hills ER: website tools rate limited 40+ min (25 calls, 5 businesses, one shared GitHub App budget); blog covers cannot go under src/ where Astro optimizes them.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
rateLimitOf ignores x-ratelimit-reset and says wait 60 s; finished builds and trees re-read every call; site_add_image refuses src/ because proof compares bytes at a served path.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- One PR for both fixes (Himesh). D1324 rate limit and reads, D1325 optimized pictures proven on the page. Owner clock time for the wait; any plain picture path under src/ with required page.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. D1324: reset-based wait, KV pause per installation and resource (core and secondary), build read cached per head sha, one tree per call, 2-minute polls, low-budget alert, cron quiet while busy plus hourly hold, blob reads stop at a limit, github.run strict wait in minutes, late call never clears a pause.
2. D1325: site_add_image takes src/ pictures with page, proven by the hashed built name on the page; dated-ahead changes live-checked after their day even when owner-confirmed; PROOF_VERSION unchanged; blog skill no longer hands files to the owner.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Merged branch: tsc 0 errors (core, core test, app, app test, jobs, catalog); biome 0 errors; vitest core site 304, app github 110, jobs 6, catalog contracts 1698; contracts no drift; skill evals website 20/20, blog 16/16, routing 100%.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T22:10:21.4942371+05:00 — Task claimed.
- 2026-12-21T22:10:22.7665149+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T22:17:24.7552226+05:00 — Opus high review: 15 findings. Sent to builders: KV write per call, busy flag per resource incl. secondary, busy check in request path, full build cache never failed, cron quiet while busy and hourly backoff, blobRead rate limit, buildOf and site_write read cuts, github.run strict wait; PROOF_VERSION gate must not drop published proofs, dated-ahead posts need a live check after their day (also D1323), Astro image URL forms and hash match, skill text. Follow-ups: KV/GraphQL text cache, list input for site_add_image.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Two fixes for one team report (Castle Hills ER, 2026-12-21): the website connection was blocked by GitHub's rate limit for over 40 minutes, and the AI could not put blog covers where the blog keeps them.

### GitHub budget (D1324)
All linked websites share one GitHub App installation, so they share one hourly budget. On 2026-12-21, 25 website calls from 5 businesses were rate limited between 14:02 and 15:44 UTC, and the AI asked again 8 times because Marzigo said "wait 60 seconds" while the budget was spent for about 50 minutes.

- **Honest wait, shared.** A spent budget waits until GitHub's reset (60 to 3,600 s). Marzigo saves the pause in KV per installation and resource, so every business gets the same answer with no GitHub request. A secondary limit pauses too. Only the `core` budget blocks website calls. The owner hears a clock time in the business's time zone, never the raw reset (D444).
- **Read once.** A ready build with its preview link is saved on the draft for its head commit, so later polls ask GitHub nothing. Failed builds are never saved. Trees are read once per call. Statuses are read only when no check run names a host, and the draft's own PR number replaces the commit-to-PR lookup.
- **Calmer polls.** Notes ask the AI to check every 2 minutes.
- **Budget signal.** One ops alert per hour below 10 percent of the budget.
- **Fixes found in review.** The rebuild cron stays quiet while GitHub is busy, and holds a failed site for about an hour (a stuck merge cost about 11 requests every 5 minutes). A blob read that hits a limit stops and says so, instead of "could not find X". Strict `github.run` gives the wait in whole minutes. A call that ends late never clears a pause another call saved.

### Optimized pictures (D1325)
- `site_add_image` accepts a plain picture path under `src/` (for example `src/assets/blog/flu.jpg`) with a new `page` input, the route of the page that shows it. Without `page` it refuses with a hint.
- Marzigo proves it on that page: an `<img src>` or `srcset` entry named `<base>.<hash>.<type>` (Astro `/_astro/`, `/_image?href=` and `/cdn-cgi/image/` forms) on the same site that answers 200 with a picture type. A replaced cover gets a new hash, so it still proves. The `site_write` line that only names the picture is proven by it.
- Posts dated ahead (D1207, D1323) are now checked live after their day even when the owner confirmed them from pictures. Before this, such a change was never confirmed and never sent the 6-hour missed alert.
- `PROOF_VERSION` is unchanged, so published changes keep their proofs.
- Skill text: the blog skill no longer tells the AI to hand picture files to the owner.

## How to test
- `packages/core/test/site/budget.test.ts`: the wait to the reset, the shared pause with zero GitHub requests, secondary limits, a spent search budget does not block, KV down, the low-budget alert, a late call never clears a pause.
- `packages/core/test/site/site.test.ts`: optimized pictures (refused without `page`, proven by the hashed name, a different picture or a name the live page already shows does not prove, dated-ahead posts checked live after their day), and a search that stops at a rate limit.
- `packages/core/test/site/scheduled.test.ts`: the cron leaves a site for the next run, with no failure and no alert, while GitHub is busy.
- `apps/app/test/github/site-tools.test.ts`: a blog cover under `src` proven on its page, the shared wait with zero GitHub requests for the next business, a ready draft's build read once over ten polls and each tree once per write. `apps/app/test/github/github.test.ts`: the strict `github.run` wait.
- `node skills/build/eval.ts marzigo-website` (20 of 20) and `marzigo-blog-article` (16 of 16), routing 100 percent.

## Follow-ups
- Cache file text by tree sha across calls (KV or GraphQL batches). A cold `site_files` can send up to 400 blob reads.
- A list input so one `site_add_image` call adds several pictures (about 27 requests and 5 preview builds fewer for 6 covers).
- A fair share of the budget per business, decided after a week of budget numbers.
- Pictures in CSS backgrounds, `data-src` lazy loaders and client-only islands still go to the owner's check.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800466618&installation_model_id=444514&pr_number=829&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F829&variant=show_it_working&signature=7239ef5ca2b23fa0f345d5ded63c6b40b59c755bb36eaf9a8524a92fae07cd5d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/829?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
