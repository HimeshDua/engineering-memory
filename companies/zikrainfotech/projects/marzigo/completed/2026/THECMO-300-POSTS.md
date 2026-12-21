<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-300-POSTS",
  "title": "THECMO-300 (A): social_posts tool and zernio_run fix hints",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/social-posts",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/social-posts",
  "claimId": "c7d035a6-cfcc-4309-8049-36fd66d4db22",
  "startedAt": "2026-12-21T18:22:18.3047300+05:00",
  "updatedAt": "2026-12-21T14:10:48Z",
  "completedAt": "2026-12-21T14:10:48Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "new tool and refusal text; THECMO-291 v1 removal is merged",
  "changeRequest": {
    "provider": "github",
    "id": "823",
    "url": "https://github.com/marzigo/marzigo/pull/823",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/social-posts",
    "title": "THECMO-300 (A): social_posts tool and zernio_run refusals that name the fix",
    "updatedAt": "2026-12-21T14:10:51Z",
    "mergedAt": "2026-12-21T14:10:48Z",
    "closedAt": "2026-12-21T14:10:49Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-300-POSTS: THECMO-300 (A): social_posts tool and zernio_run fix hints

## Summary
<!-- engineering-memory:summary:start -->
The AI lists a business posts in one free call (social_posts), and zernio_run refusals name the v2 replacement, the date format and the right tool.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T18:22:18.3047300+05:00 — Task claimed.
- 2026-12-21T18:22:19.2607209+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T19:11:06.2819847+05:00 — PR 823 merged 14:10 UTC (01aa42004) after check, Preview, MCP Inspector and e2e passed; review fixes: template match for filled-in older paths, cursor loop (92eea16a9); D1276 guard comment fix (bc72c76b2)
- 2026-12-21T14:10:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-300 (part A: posts list tool and zernio_run fix hints). Decisions D1317 and D1318.

## Why
In production over the last 30 days, 264 of 349 good `zernio_run` calls were "list posts": Marzigo had no tool for it. One daily routine also wastes 2 calls per run on a removed v1 path and a date Zernio rejects, and the refusals never said the fix.

## What changed
- **`social_posts` (new, free, read only):** a business's posts, one row per network, newest first. Filters: one status, one account, one network, a day range in the business's time zone; cursor pages of up to 50.
  - Tenancy: this business's Zernio `profileId` is always sent, rows of other profiles are dropped, and another business's account id is refused (hard rule 5). No connection answers `authorization_required`.
  - A list that hands back the cursor it was given ends, so the AI never loops.
- **`zernio_run` refusals name the fix:**
  - Removed or unknown older operation: "Use GET /v2/posts", the `social_posts` tool for post lists, and "if this path is saved in a routine or memory, replace it". `details.replacement` carries the operation. Also matches a filled-in id or a query string.
  - The v1 to v2 link comes from the spec's `x-replaces-v1`, kept in the stored operation schema: no migration, no v1 map in code (D1276 guard green).
  - A rejected date names the format, for example `2026-12-01T00:00:00Z`.
  - Ownership refusals name the field and the named Marzigo tool to use instead.
- `activity-words.ts`: one line, `"social.posts": "Listed your posts"` (PR B edits the same file elsewhere; no overlap).

## Plan updates
- `packages/catalog/rate-card.csv`: new row `social.posts`, price 0 (owner decision 2026-12-21).

## Verification
- Tests: adapters Zernio 676, core Zernio 72, catalog 1,921, app `social-posts` and `zernio-run` 143, all pass. `tsc` clean on adapters, core, catalog, testing. Biome 0 errors. Contracts generator: no drift. Docs entries check passes.
- Independent review (Opus high): 2 fixes (template match for filled-in paths, cursor loop) done in 92eea16a9.
- Not run: the skill routing eval for "show my posts".

## Follow-ups
- A day whose local midnight does not exist (clock change in a few zones) is refused by `social_posts` (review nit).

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/823?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
