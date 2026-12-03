<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-EDGE-PAGE",
  "title": "Speed: app page from the edge with an early session read",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/edge-page",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-edge-page",
  "claimId": "e80e6a2c-d540-4c2f-bb76-97237ee8dc1e",
  "startedAt": "2026-12-03T14:32:12.3332449+05:00",
  "updatedAt": "2026-12-04T00:49:04.0073018+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": {
    "provider": "github",
    "id": "579",
    "url": "https://github.com/marzigo/marzigo/pull/579",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/edge-page",
    "title": "[3/8] THECMO-190: App shell served from the edge, early session read, build files cached a year",
    "updatedAt": "2026-12-03T19:39:58Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-EDGE-PAGE: Speed: app page from the edge with an early session read

## Summary
<!-- engineering-memory:summary:start -->
The app page now comes straight from Cloudflare's edge with the session request started early, so the first screen shows sooner.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS1-edge-page.md in .tmp/perf-audit/impl-plan/assignment.json.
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
1. Review fixes 3085ddd9 (only the latest business switch updates the shell; superseded completions and failures change nothing) and 75fdb401 (an early read answering after 10 s is dropped and getMe fetches fresh).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Unit tests one file at a time: app static-shell 2/2, headers 9/9, guards 10/10, version-metadata 2/2; web early 3/3, api-early 4/4, session 11/11, analytics 5/5, settings/team 4/4, settings/keys 8/8. Typecheck app and web pass; Biome clean.
- Astra high review (247 s): static serving, CSP hash, headers, immutable caching and missing-asset answers confirmed fine. 2 real P2 issues: out-of-order business switches can show the wrong business; a late early response bypasses the 10 s freshness check. Fixes sent to the implementer.
- After review fixes: session 13/13, early 4/4, api-early 5/5 (new tests failed first); @cmo/web typecheck and Biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:32:12.3332449+05:00 — Task claimed.
- 2026-12-03T14:40:29.1192704+05:00 — Plan WS1-edge-page.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:14.7726284+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:08:53.5799715+05:00 — Implementation done: 8 commits on perf/edge-page (static /app shell, early session and config reads, immutable hashed files, version affinity runbook, D1 region doc, CF_VERSION_METADATA binding, instant business switch, query cache cleared on person change). e2e not run. Astra high review started.
- 2026-12-03T15:09:36.2174249+05:00 — Himesh dashboard steps before release: Transform Rule cmo-app version affinity (header Cloudflare-Workers-Version-Key = ip.src, not /health); confirm D1 region of the 3 production databases is North America.
- 2026-12-03T20:44:15.3962537+05:00 — Astra xhigh review, 2 rounds: one business switch at a time with the server deciding the shell; e2e waits for both early reads. Decisions now D886-D890. Pushed, ready.
- 2026-12-04T00:43:29.2869101+05:00 — Task resumed.
- 2026-12-04T00:49:04.0073018+05:00 — Stack cascade: merged part 2 (parts 1 and 2 with main), docs only; pushed 84689df1; tsc web and app pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 3 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8. This branch includes parts 1 to 2, so until they merge, its diff shows them too.

## What changed
- **The app shell comes from the edge.** Workers static assets serve `/app` near the visitor; cmo-app no longer runs first for it.
  - `/app`, `/app/*` and `!/app/assets/*` leave the `run_worker_first` lists.
  - The build writes `_redirects` for the shell and gives `/app` the app CSP in `_headers`.
- **Early session read.** The shell's inline script starts `/api/businesses` and `/api/auth-config` while the app's script downloads.
  - `apps/web/src/lib/early.ts` hands each response to its first caller only, within 10 s. A network failure resolves to null, so the caller reads again.
  - No session data goes into the HTML; it stays a static file.
  - A business switch shows at once. Only one switch runs at a time, and the server's answer decides what the shell shows.
- **Build files cached a year.** Hashed files (`/app/assets/*`, `/_astro/*`) get `immutable` through one `_headers` rule each, up to Cloudflare's 100 rule limit.
  - The files the shell's `index.html` names come first, then styles, fonts and the other scripts.
  - The build stops if a file the shell names gets no rule.
  - A file this version does not have never gets a year-long 404.
- **Version metadata.** cmo-app binds `CF_VERSION_METADATA`.
- **D1 region.** The decision log and the wrangler comment said APAC; production D1 is in North America. Smart Placement stays.

## How to test
- `pnpm --filter @cmo/app exec vitest run test/security/headers.test.ts test/security/static-shell.test.ts test/version-metadata.test.ts`
- `pnpm --filter @cmo/web exec vitest run src/lib/early.test.ts src/lib/api-early.test.ts src/lib/session.test.ts`
- E2E: `pnpm exec e2e run tests/shell`
- By hand on the Preview: open `/app` and a deep link such as `/app/contacts`. Both load the app with the app CSP. A build file answers with `Cache-Control: public, max-age=31536000, immutable`.

## Follow-ups
- Before the next gradual release, Himesh adds the zone Transform Rule that keeps each visitor on one version (`docs/runbooks/production.md`, Releases step 0).
- Himesh confirms the exact D1 region in the Cloudflare dashboard.
- The `full-e2e` label is on, because every `/app` page loads through the new shell.

Decisions D886 to D890 in `docs/decisions.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897222&installation_model_id=444514&pr_number=579&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F579&variant=proof_this_pr&signature=1d7e02ad929bb695a12faaaf0376c19c8f14affe57e04fb7dde4a3b068913c01"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/579?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
