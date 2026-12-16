<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-WORKERS-PREVIEW-COMMENT",
  "title": "Read Workers Builds preview links from Cloudflare's PR comment",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/workers-preview-comment",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/workers-preview",
  "claimId": "bce1eaed-00b6-4002-95ce-b82f2d5e5f3f",
  "startedAt": "2026-12-15T22:36:30.2396882+05:00",
  "updatedAt": "2026-12-16T08:29:10Z",
  "completedAt": "2026-12-16T08:29:10Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Overlaps come from this session's zernio-v2 worktree (PR 764, Zernio) and old site tasks; this fixes Workers Builds preview links, a new Cloudflare format",
  "changeRequest": {
    "provider": "github",
    "id": "766",
    "url": "https://github.com/marzigo/marzigo/pull/766",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/workers-preview-comment",
    "title": "Read the Workers Builds preview link from Cloudflare's PR comment (D1195)",
    "updatedAt": "2026-12-16T08:29:14Z",
    "mergedAt": "2026-12-16T08:29:10Z",
    "closedAt": "2026-12-16T08:29:10Z"
  }
}
engineering-memory:metadata:end -->

# SITE-WORKERS-PREVIEW-COMMENT: Read Workers Builds preview links from Cloudflare's PR comment

## Summary
<!-- engineering-memory:summary:start -->
Website drafts built by Cloudflare Workers Builds show a preview link again, so owners can check and publish them.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Since early Dec 2026 the Workers Builds check run summary names only Build ID and Script; the preview link is only in the Cloudflare PR comment data line. readBuild read check runs only, so previewUrl stayed null.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1195: read the Workers Builds preview from the cloudflare-bot-data line of the Cloudflare bot PR comment; only bot author, exact worker, exact commit row marked Deployed, workers.dev and not the live worker address,An unanswered comment read marks the build previewUnread and refreshChange leaves the draft as it was
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Fallback to the Cloudflare PR comment for the preview link,2. Review hardening: worker match, Deployed rows, refuse live address,3. Keep a proven preview when the comment read gets no answer,4. CI test typecheck fix for the flaky session wrapper
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site/hosts.ts (workerOf, workersPreviewIn, previewUnread),packages/core/src/site/service.ts (buildOf, workersCommentPreview, refreshChange guard),packages/testing fake site repo (commit pulls and comments routes, fixtures),Owners on Workers Builds sites: drafts get a preview link again and can be published
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core site.test.ts 127 passed; new D1195 test fails with the fix disabled,core and testing tsc clean; biome clean on edited files
- Sonnet review: 3 hardening fixes applied (worker match, live address, read failure); late-comment race self-heals on next status call; 127 tests pass after
- Opus high review: 1 medium bug fixed (unanswered comment read wiped a proven preview); new test fails without the guard; 127 pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T22:36:30.2396882+05:00 — Task claimed.
- 2026-12-15T22:36:31.4219049+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T08:29:10Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Website drafts built by Cloudflare Workers Builds get their preview link again, so owners can check and publish them. Reported for Jersey Family Health: draft `chg_01M9X8NZ8J4P53FHNBDWTTXQ4X` was "ready" with `preview_url` empty and `preview_usable` false.

- **Cause:** since early December 2026 the Workers Builds check run summary names only the build id and the script (dashboard links). The preview address is now only in Cloudflare's pull request comment, in a data line `[cloudflare-bot-data]: #<base64 JSON>` with one row per commit (`commit_hash`, `status`, `deployment_urls`). Marzigo read check runs only, so every Workers Builds draft went ready with no link. Shape confirmed on 9 public pull requests from December.
- **Fix (D1195):** when a Workers Builds build is ready and names no link, `buildOf` finds the pull request whose head is the commit (`GET /commits/{sha}/pulls`) and reads its comments. `workersPreviewIn` takes a link only:
  - from comments by `cloudflare-workers-and-pages[bot]`
  - for the worker the check run names
  - from the row for this exact commit, marked `Deployed`
  - on `workers.dev`, and never the worker's own live address
- The link becomes both `previewUrl` and `commitUrl`, since the row belongs to this commit. If the comment read fails, the build is left as the check run said, so a status read never breaks.
- If Cloudflare writes its comment after the check run finishes, nothing extra is needed. A ready draft reads its build again on every `site_status`, so the link shows up on the next status call.

## How to test

- `cd packages/core && npx vitest run test/site/site.test.ts`. There are two new D1195 tests: the parser and its refusals, and an end-to-end draft through `refreshChange` with the new check run and comment shape. The end-to-end test fails with the fix turned off.
- After release: call `site_status` with each Jersey Family Health draft's `change_id` (`chg_01M9X8NZ8J4P53FHNBDWTTXQ4X`, `chg_01M9X19RQRCSXHN1JXW2NHT2N8`, `chg_01M9WS0E7FSCSGKR107EJZJAYK`, `chg_01M9WFC8NYRC5ES403JG41WBZT`). A draft whose latest Cloudflare build on its head passed turns ready with a preview link. Nothing else needs a data change.

## Checks run

- `site.test.ts`: 127 passed.
- `tsc --noEmit` for `packages/core` and `packages/testing`: clean.
- Biome on the edited files: no errors.
- One independent review (Sonnet). I applied three hardening fixes: the worker match, refusing the live address, and treating a failed read as no link.
- Full `pnpm check`: not run locally. CI runs it.

## Follow-ups

- The draft PRs #37 to #39 on `jfh-site` show "failed" in Marzigo. Recheck them with `site_status` after release. Any that stay failed had their successful build on a different commit and need a rebuild.

No screenshots: nothing on screen changed. A release note is included.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/766?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
