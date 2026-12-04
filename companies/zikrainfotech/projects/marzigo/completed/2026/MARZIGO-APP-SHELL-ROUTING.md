<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-APP-SHELL-ROUTING",
  "title": "Serve /app through the Worker again; staging app blank after D886",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/app-shell-routing",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/app-shell-routing",
  "claimId": "ad42acba-ab37-4ef4-9e56-d4baec897573",
  "startedAt": "2026-12-04T01:50:22.2127871+05:00",
  "updatedAt": "2026-12-04T23:06:17.7711737+05:00",
  "completedAt": "2026-12-04T23:06:17.7711737+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Hotfix for the merged D886 routing; no open PR changes the /app routing. 600/574/585 edit index.ts or wrangler.jsonc for other features",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-APP-SHELL-ROUTING: Serve /app through the Worker again; staging app blank after D886

## Summary
<!-- engineering-memory:summary:start -->
Staging and PR Previews open the web app again: /app goes through cmo-app so its scripts and styles load (D932).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After the speed sprint merged, staging.marzigo.com/app and every Preview showed a blank page; e2e failed on parts 3-6 from session setup.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
D886's _redirects file: on Cloudflare the /app/assets/* pass-through line did not stop /app/* /app/ 200, so every build file came back as the HTML shell and the browser refused it. Local wrangler dev served the files, so local checks passed.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D932: revert only D886's routing; keep D887 early reads, D888 cache rules, version metadata and the shell CSP. Edge shell needs a Preview check of a real build file before it returns.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. /app, /app/* and !/app/assets/* back in the three run_worker_first lists; cmo-app serves the shell at /app and every extension-less /app path; no _redirects file (build stops if www ships one).
2. 2. PR 612: lib/google-return.ts so sign-in no longer downloads signed-in code (D904); six e2e tests fixed for retry, held routes, copy, sign-in heading, skeleton reveal (D891) and the sidebar sheet slot.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/index.ts, apps/app/wrangler.jsonc, apps/app/src/headers.ts, scripts/assemble-assets.mjs, static-shell tests, docs/decisions.md, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome on 7 files, apps/app typecheck, tests typecheck, vitest static-shell + headers + guards (23 passed); browser check reproduced the blank page on staging.
- PR 612: biome on 10 files, web and tests typecheck, 10 web unit test files (119 passed), local web build shows no signed-in chunks in the entry graph.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T01:50:22.2127871+05:00 — Task claimed.
- 2026-12-04T02:00:06.6190446+05:00 — PR 608 opened from main; side finding: open PR 603 also uses D926, now taken on main by the speed sprint.
- 2026-12-04T02:18:48.8158987+05:00 — Review (Sonnet session): outage served the HTML shell at build-file URLs with max-age=31536000, immutable (confirmed by curl, cf-cache-status HIT); same file names after the fix keep those browsers blank. Follow-up branch fix/app-asset-names renames every build file.
- 2026-12-04T02:21:55.4530673+05:00 — Staging renders again after PR 608 deployed (21:19 UTC, browser check on 6 pages). Cache rename left to teammate PR 607 (base36 keeps D888's 8-char rule); comment rewording committed locally on fix/app-shell-comments, not pushed. Full e2e on staging run 47205727687 started.
- 2026-12-04T02:28:14.9170075+05:00 — PR 611 opened: comment-only follow-up to the PR 608 review (unproven Cloudflare cause removed).
- 2026-12-04T02:41:46.7493820+05:00 — Full e2e on staging after the fix: 7 failed, 374 passed (last night all passed). Memory and static-shell are stale e2e expectations (copy and sign-in h1); 5 others under diagnosis. Branch fix/e2e-after-sprint.
- 2026-12-04T13:13:50.3547360+05:00 — PR 607 (teammate) merged the same e2e fixes and new build file names; nightly e2e on staging passed on main 454788a8. PR 612 closed as a duplicate (branch kept). PR 611 updated with main; merges when its build passes.
- 2026-12-04T13:27:08.0052489+05:00 — PR 611 merged (c80e730e) on a build pass; its leftover e2e run cancelled. Task done: staging renders and main's staging e2e passed.
- 2026-12-04T23:06:17.7711737+05:00 — Task closed as completed: PRs 608 and 611 merged; staging app renders and main's staging e2e passed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
