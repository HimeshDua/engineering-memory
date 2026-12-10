<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "APP-PAGE-CONNECT-GAPS",
  "title": "App page connect gaps: Meta Page pick, Shopify cancel, Klaviyo duplicate, Cloudflare",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ui/app-page-connect-gaps",
  "worktree": "/home/hems/projects/marzigo/.worktrees/app-page-gaps",
  "claimId": "3025e9a8-66c4-4783-9070-6dfdf22cb3f8",
  "startedAt": "2026-12-10T04:35:59.8502895+05:00",
  "updatedAt": "2026-12-10T00:08:59Z",
  "completedAt": "2026-12-10T00:08:59Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fixes from the PR 676 UX review, separate files from other work",
  "changeRequest": {
    "provider": "github",
    "id": "680",
    "url": "https://github.com/marzigo/marzigo/pull/680",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/app-page-connect-gaps",
    "title": "Connections app page: Meta Page pick, Shopify cancel, duplicate destination link, both Cloudflare ways",
    "updatedAt": "2026-12-10T00:18:10Z",
    "mergedAt": "2026-12-10T00:08:59Z",
    "closedAt": "2026-12-10T00:08:59Z"
  }
}
engineering-memory:metadata:end -->

# APP-PAGE-CONNECT-GAPS: App page connect gaps: Meta Page pick, Shopify cancel, Klaviyo duplicate, Cloudflare

## Summary
<!-- engineering-memory:summary:start -->
On an app's Connections page, Meta ads asks for the Facebook Page, Shopify Cancel stays cancelled, a duplicate destination links to the existing one, and Cloudflare shows both ways in.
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
- tsc web, core and tests pass; biome clean; vitest web 55 passed,Codex Sol medium review: 4 findings, all fixed,PR 680 check job passed; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T04:35:59.8502895+05:00 — Task claimed.
- 2026-12-10T04:52:26.7625481+05:00 — Task resumed.
- 2026-12-10T00:08:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #678. It retargets to main once #678 merges.

## What changed for users
- **Meta ads:** when Marzigo already holds the Meta login and Zernio asks which Facebook Page to use, the app page shows the Page pick and connects with the chosen Page, instead of leaving with no Page picked (D1022). The pick survives the account list refreshing, and only Meta ads answers open it.
- **Shopify "Add another store":** after Cancel, a late answer no longer opens the Shopify sign-in (D1023).
- **Conversion destinations (Klaviyo events and others):** "already connected" links to that connection's screen, or to Connections when it is not known yet (D1024).
- **Cloudflare:** the app page shows both ways in at once, sign-in (where Marzigo's Cloudflare app is set up) and the API token form. The Cloudflare screen uses the same shared pieces. Going Back from the Cloudflare sign-in no longer leaves both buttons disabled (D1025).

## Checks run
- `tsc` for `apps/web`, `packages/core` and `tests`: pass
- Biome on the changed files: pass
- Vitest web (connections, connection-kit, zernio, connect-now, cloudflare-connect-forms, router): 55 passed
- Codex Sol review: 4 findings (Page pick lost on refresh, pick from other networks, stale duplicate link, Back leaves buttons busy), all fixed
- e2e not run locally.

## Follow-ups
- No DOM test environment in `apps/web`, so the Page pick remount and Back restore are not unit tested. e2e covers the Cloudflare page render only.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/680?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
