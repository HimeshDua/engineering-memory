<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379-VERCEL-PRODUCTION",
  "title": "Turn on Connect Vercel in production",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-379-vercel-production",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-379-vercel-production",
  "claimId": "07b55ebd-c9e3-469c-bb0f-19e1a6721bf2",
  "startedAt": "2027-01-01T15:34:52.1126320+05:00",
  "updatedAt": "2027-01-01T10:35:14Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follows PR 957, which does staging only. Sets only the public production client id and slug, stacked on that branch.",
  "changeRequest": {
    "provider": "github",
    "id": "958",
    "url": "https://github.com/marzigo/marzigo/pull/958",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "chore/thecmo-379-vercel-production",
    "title": "THECMO-379: Turn on Connect Vercel in production",
    "updatedAt": "2027-01-01T10:35:14Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-379-VERCEL-PRODUCTION: Turn on Connect Vercel in production

## Summary
<!-- engineering-memory:summary:start -->
Draft: production gets its own Vercel integration, so after a staging check and the next release an owner can connect their Vercel account on marzigo.com. Nothing has changed for customers yet.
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
- 2027-01-01T15:34:52.1126320+05:00 — Task claimed.
- 2027-01-01T15:34:53.3560256+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T15:35:27.6892638+05:00 — Himesh created the production Vercel integration (slug marzigo) and sent its public client id,Draft PR 958 opened on top of PR 957; no local tests, CI runs them,Owed before merge: PR 957 merged, the staging check passes, and the production secret is in the vault
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Production now has the public client id and slug of its own Vercel integration, "Marzigo", created on 2027-01-01. With its secret in the vault, an owner can connect their Vercel account in production (built in pull request 918).

This branch sits on top of pull request 957 (staging), so its diff shows that change too until 957 merges.

## Before this merges

1. Pull request 957 is merged.
2. The staging check in `docs/runbooks/vercel.md` passes, step 2 above all: Vercel lets Marzigo open a private preview. Nobody has done it yet.
3. `VERCEL_INTEGRATION_CLIENT_SECRET` is in the vault's `production` environment: the value at `/`, and a reference in `/workers/app`.

## How to test

After the release that carries this: Connections, Vercel, connect, and come back to Marzigo connected.

No tests were run locally; CI runs them. The client id was not checked against Vercel.

## Follow-ups

- Connect one real Vercel account in production after the release.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801391714&installation_model_id=444514&pr_number=958&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F958&variant=prove_it_works&signature=a67c9164962ef89503b38ce656b09730e5776fcd43b51ba7178f97ea616b63eb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/958?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
