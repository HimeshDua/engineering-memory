<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-370",
  "title": "Tag Manager connect button opens the Google Analytics page",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-370-tag-manager-connect",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-370",
  "claimId": "99347b89-d135-4520-9520-5ed134bbdcef",
  "startedAt": "2026-12-28T18:41:05.3876367+05:00",
  "updatedAt": "2026-12-28T19:25:24.2689314+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: 356 is sign-in email sync, 870 is the failed-calls digest, 352 is the first chat; this task only changes where the Tag Manager tile connects",
  "changeRequest": {
    "provider": "github",
    "id": "887",
    "url": "https://github.com/marzigo/marzigo/pull/887",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-370-tag-manager-connect",
    "title": "THECMO-370: Give Tag Manager its own connect screen",
    "updatedAt": "2026-12-28T14:24:43Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-370: Tag Manager connect button opens the Google Analytics page

## Summary
<!-- engineering-memory:summary:start -->
Tag Manager has its own connect page and no longer sends owners to the Google Analytics page; where it cannot be connected, its page says so.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On /app/connections/app/tag-manager, Connect opened the Google Analytics page (reported by Himesh, 2026-12-28).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Tag Manager directory entry pointed at a section of the Google Analytics screen (D729, D832). Also GOOGLE_SA_MASTER_KEY is not set on production or staging, so nobody could connect Tag Manager there, but its page still offered Connect.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1413: own screen at /connections/google/tag-manager; the old anchor address redirects; /api/connections answers notReady ids and the app page offers no Connect for them.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Own Tag Manager screen, route, tile path and tool connect_url.,2. No Connect button while Marzigo's Google key is missing.,3. Directory test: no two offered apps share a connect screen.
2. No Connect button for Tag Manager while Marzigo's Google key is missing.
3. Directory test: no two offered apps share a connect screen.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passes for apps/app, packages/core, apps/web and tests; Biome passes on the changed files; read-only review found no gaps. Unit tests, e2e and browser checks not run locally: CI runs the tests.
- Second independent review (Opus) of PR 887 found nothing blocking. CI on f88f281d1: check job, Preview, MCP Inspector and e2e all green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:41:05.3876367+05:00 — Task claimed.
- 2026-12-28T18:41:06.4421272+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T18:49:53.6782396+05:00 — Committed locally as f88f281d1 on fix/thecmo-370-tag-manager-connect; not pushed, waits for Himesh's yes. Before and after screenshots owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-370. Decision: D1413.

## Problem
On the Tag Manager page, Connect opened the Google Analytics page. Tag Manager was only a section at the foot of that page, and the main button there connects Google Analytics.

There is a second cause. Marzigo reads Tag Manager with its own Google key, `GOOGLE_SA_MASTER_KEY`. That key is parked on production and staging, so nobody can connect Tag Manager there yet, but the page still offered Connect.

## What changed
- **Own screen:** Tag Manager connects at `/app/connections/google/tag-manager`. The tile and the `google.tag_manager_read` connect link open it. The old address with `#tag-manager` redirects there.
- **No false Connect:** while the key is missing, the app page says "This app can't be connected right now. Try again later." and shows no Connect button.
- **Guard:** a directory test fails when two offered apps share a connect screen.

## How to test
- CI runs the changed unit tests and the `tests/google-connect` e2e tests. They cover the new screen, the click from the app page, the old address and the missing key.
- By hand: open `/app/connections/app/tag-manager`. With the key set, Connect opens a page headed Tag Manager. Without it, there is no Connect button.

Checked locally: typecheck for the app, core, web and e2e tests, and Biome on the changed files. No tests and no browser check were run locally.

## Good to know
- After the release, production still cannot connect Tag Manager until a person sets the key. The page now says so.
- Tag Manager never shows as connected, because nothing checks or saves that access was given.

Screenshots: owed.

Follow-ups: a "Check access" step for Tag Manager. The Catalog cards for retired apps and the general reconnect links get their own pull requests. Spec questions: none.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801058132&installation_model_id=444514&pr_number=887&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F887&variant=show_it_working&signature=f12df1ff2395c45efa5b37a674e671b8260e429077452055ed0a094e2614bb41"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/887?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
