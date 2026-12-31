<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379-NETLIFY-STAGING",
  "title": "Turn on Connect Netlify on staging",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-379-netlify-staging",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-379-netlify-staging",
  "claimId": "f8e315af-f1ac-4156-b4c6-8cbe2683c9bd",
  "startedAt": "2026-12-31T19:59:21.7072223+05:00",
  "updatedAt": "2026-12-31T20:49:35.7235861+05:00",
  "completedAt": "2026-12-31T15:19:52Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follows merged PR 931: only sets the public staging client id that PR left empty",
  "changeRequest": {
    "provider": "github",
    "id": "943",
    "url": "https://github.com/marzigo/marzigo/pull/943",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "chore/thecmo-379-netlify-staging",
    "title": "THECMO-379: Turn on Connect Netlify on staging",
    "updatedAt": "2026-12-31T15:19:55Z",
    "mergedAt": "2026-12-31T15:19:52Z",
    "closedAt": "2026-12-31T15:19:52Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-379-NETLIFY-STAGING: Turn on Connect Netlify on staging

## Summary
<!-- engineering-memory:summary:start -->
Connect Netlify is switched on in staging since 2026-12-31, so an owner there can connect their own Netlify account. No person has tested the sign-in yet, and production is still off.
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
- 2026-12-31T19:59:21.7072223+05:00 — Task claimed.
- 2026-12-31T19:59:24.8105743+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T20:00:42.7975386+05:00 — Himesh registered the staging Netlify app; Netlify accepts its client id and refuses a changed one,Draft PR 943 opened; production and Previews keep an empty client id,Owed: merge PR 943, then the staging check in docs/runbooks/netlify.md, then the production app
- 2026-12-31T20:19:35.4217102+05:00 — Full CI green on 5dd238804: check, Preview, MCP Inspector and e2e; Himesh said to merge when green
- 2026-12-31T15:19:52Z — Change request merged.
- 2026-12-31T20:49:35.7235861+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Staging now has the public client id of Marzigo's Netlify app, registered on 2026-12-31. With its secret in the vault, an owner on staging can connect their Netlify account (built in pull request 931).

Production and the Previews keep an empty client id, so Netlify stays off there.

## Before this merges

`NETLIFY_OAUTH_CLIENT_SECRET` must be in the vault's `staging` environment: the value at `/`, and a reference in `/workers/app`. The vault sync removes a Worker secret that the vault does not hold.

## How to test

After the staging deploy, follow "Check it on staging first" in `docs/runbooks/netlify.md`. Step 1 is enough to prove this change: Connections, Netlify, connect, and come back to Marzigo connected.

Checked before this pull request: Netlify accepts this client id and refuses a changed one. No tests were run locally; CI runs them.

No release note: nothing visible changed in production.

## Follow-ups

- The rest of the staging check in the runbook.
- The production app, after staging passes.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/943?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
