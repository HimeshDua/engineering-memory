<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379-VERCEL-STAGING",
  "title": "Turn on Connect Vercel on staging",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-379-vercel-staging",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-379-vercel-staging",
  "claimId": "e558f3f1-9676-4fda-9080-6f6491dc95de",
  "startedAt": "2027-01-01T15:28:04.7042396+05:00",
  "updatedAt": "2027-01-01T18:35:43.5855782+05:00",
  "completedAt": "2027-01-01T10:51:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follows merged PR 918, which left the Vercel values empty. Sets only the public staging client id and slug.",
  "changeRequest": {
    "provider": "github",
    "id": "957",
    "url": "https://github.com/marzigo/marzigo/pull/957",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "chore/thecmo-379-vercel-staging",
    "title": "THECMO-379: Turn on Connect Vercel on staging",
    "updatedAt": "2027-01-01T10:51:27Z",
    "mergedAt": "2027-01-01T10:51:25Z",
    "closedAt": "2027-01-01T10:51:25Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-379-VERCEL-STAGING: Turn on Connect Vercel on staging

## Summary
<!-- engineering-memory:summary:start -->
Connect Vercel is on in staging, and Himesh connected an account there on 2027-01-01. Still owed: a test that Marzigo can open a private Vercel preview. Nothing has changed for customers.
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
- 2027-01-01T15:28:04.7042396+05:00 — Task claimed.
- 2027-01-01T15:28:06.2543872+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T15:29:05.4129785+05:00 — Himesh created the staging Vercel integration and sent its public client id; slug marzigo-staging,Draft PR 957 opened; no local tests, CI runs them,Himesh reports the secret is at the vault root for staging; the /workers/app reference is owed,Owed: the staging check in docs/runbooks/vercel.md, then the production integration
- 2027-01-01T10:51:25Z — Change request merged.
- 2027-01-01T18:35:43.5855782+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Staging now has the public client id and slug of Marzigo's Vercel integration, created on 2027-01-01. With its secret in the vault, an owner on staging can connect their Vercel account (built in pull request 918).

The guide now lists what Vercel's form really asks for: the Project Protection Bypass permission, Unlisted visibility and one featured picture.

Production and the Previews keep empty values, so Vercel stays off there.

## Before this merges

`VERCEL_INTEGRATION_CLIENT_SECRET` must be in the vault's `staging` environment: the value at `/`, and a reference in `/workers/app`.

## How to test

After the staging deploy, follow "Check it on staging first" in `docs/runbooks/vercel.md`. Step 2 matters most: nobody has proved yet that Vercel lets the integration make a preview key.

No tests were run locally; CI runs them. The client id was not checked against Vercel.

No release note: nothing visible changed in production.

## Follow-ups

- The staging check, then the production integration.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/957?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
