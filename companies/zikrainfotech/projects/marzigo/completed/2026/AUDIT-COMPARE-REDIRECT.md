<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AUDIT-COMPARE-REDIRECT",
  "title": "Site audit compare: skip content checks when a redirect target changed",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/audit-compare-redirect-target",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "e3310584-bd3c-4346-b896-487250ca62da",
  "startedAt": "2026-12-14T19:05:47.8200756+05:00",
  "updatedAt": "2026-12-14T14:24:55Z",
  "completedAt": "2026-12-14T14:24:55Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 738 (ads safety) and 739 (ops alerts) touch no site-audit files; earlier audit tasks are merged; this fixes the compare step only",
  "changeRequest": {
    "provider": "github",
    "id": "740",
    "url": "https://github.com/marzigo/marzigo/pull/740",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/audit-compare-redirect-target",
    "title": "Site audit compare: no canonical change when a page redirects somewhere else (D1158)",
    "updatedAt": "2026-12-14T14:25:00Z",
    "mergedAt": "2026-12-14T14:24:55Z",
    "closedAt": "2026-12-14T14:24:55Z"
  }
}
engineering-memory:metadata:end -->

# AUDIT-COMPARE-REDIRECT: Site audit compare: skip content checks when a redirect target changed

## Summary
<!-- engineering-memory:summary:start -->
Site audit reports no longer show a false 'canonical changed' issue or watch alert when a page redirects to a different place than last time, such as sites that send each visitor to a page for their location.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Second staging audit of craigslist.org landed on /area/denver after the first landed on /area/sfbay and reported a medium 'canonical changed' issue for craigslist.org/.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
diffAudits keys pages by the address asked for, but a redirecting page's canonical, title and H1 come from its redirect target; it compared them even when the target differed, so two different pages were compared.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1158: compare canonical, title and H1 only when the redirect target matches the last audit,No new change list for a changed redirect target: for sites that redirect by place it changes every run, and a new list would change the tool contract
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. diffAudits skips content checks when was.f and page.f differ (packages/core/src/site-audit/changes.ts)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site-audit/changes.ts,packages/core/test/site-audit-changes.test.ts,docs/decisions.md and docs/progress.md,Behaviour: seo.audit changes and the site watch alerts that read canonical_changed and title_changed
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New test failed before the fix (canonical_changed count 2) and passes after,core site-audit-changes + site-audit: 88/88; app seo-audit + watch: 44/44,core tsc (src and test) clean; Biome clean on the two changed files,No independent review: one-condition change with tests (tiny edit rule)
- PR 740 check job passed on 4b451ee41; merged with a merge commit on the owner's loop instruction; Preview, e2e and MCP Inspector did not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T19:05:47.8200756+05:00 — Task claimed.
- 2026-12-14T19:05:48.3780790+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T19:06:02.3288265+05:00 — Task rebound: Session worktree site-audit-access is the working worktree; the planned path was never created
- 2026-12-14T19:09:32.1164308+05:00 — Committed 4b451ee41 on fix/audit-compare-redirect-target; not pushed, waiting for the owner
- 2026-12-14T14:24:55Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The comparison with the last audit no longer reports a false "canonical changed" (or title or H1 change) for a page that now redirects somewhere else (D1158).

- A redirecting page's canonical, title and H1 come from the page it lands on. The comparison checked them even when the landing address was different from last time, so it compared two different pages.
- They are now compared only when the page lands on the same address as last time.
- A page that newly redirects is still reported as `redirect_added`. A changed landing address gets no report of its own: for sites that redirect by location it changes on every run.
- Site watch alerts read the same change lists, so they lose the same false "New canonical" alert.

## Why

Two staging audits of craigslist.org ran from different Cloudflare locations. The first landed on `/area/sfbay`, the second on `/area/denver`, and the second reported a medium "canonical changed" issue for `craigslist.org/`. Nothing on the site had changed.

## How to test

- `pnpm test --filter @cmo/core` (`site-audit-changes`): a home page that lands on `/en-us/` and then `/en-gb/` raises no canonical, title or H1 change; a page that lands on the same address with a new canonical still does.
- Checks run: core `site-audit-changes` and `site-audit` 88/88, app `seo-audit` and `watch` 44/44, core typecheck (source and tests), Biome on the changed files.

No release note: no change to a screen. Audit reports lose a false issue.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/740?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
