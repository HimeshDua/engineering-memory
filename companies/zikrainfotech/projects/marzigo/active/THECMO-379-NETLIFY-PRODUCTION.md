<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379-NETLIFY-PRODUCTION",
  "title": "Turn on Connect Netlify in production",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-379-netlify-production",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-379-netlify-production",
  "claimId": "b0bb13c1-bf3e-44c0-b75b-b42413658dc7",
  "startedAt": "2026-12-31T22:49:36.5405619+05:00",
  "updatedAt": "2026-12-31T17:59:52Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follows merged PR 943, which did staging only. This sets the public production client id. PR 951 is the template video player and touches none of these files.",
  "changeRequest": {
    "provider": "github",
    "id": "952",
    "url": "https://github.com/marzigo/marzigo/pull/952",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "chore/thecmo-379-netlify-production",
    "title": "THECMO-379: Turn on Connect Netlify in production",
    "updatedAt": "2026-12-31T17:59:52Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-379-NETLIFY-PRODUCTION: Turn on Connect Netlify in production

## Summary
<!-- engineering-memory:summary:start -->
Draft: production gets its own Netlify app, so after a staging check and the next release an owner can connect their Netlify account on marzigo.com. Nothing has changed for customers yet.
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
- Netlify's sign-in address accepts the production client id with the marzigo.com callback, and refuses a changed id and another callback (2026-12-31),No tests run locally; CI runs them
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T22:49:36.5405619+05:00 — Task claimed.
- 2026-12-31T22:49:37.4974706+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T22:50:54.5503002+05:00 — Himesh registered the production Netlify app and sent its public client id,Draft PR 952 opened,Owed before merge: a person passes the staging check in docs/runbooks/netlify.md, and NETLIFY_OAUTH_CLIENT_SECRET is in the vault for production
- 2026-12-31T22:59:51.8637564+05:00 — Himesh reports that Connect Netlify works on staging (step 1 of the runbook check),Owed before the release: runbook steps 2 to 6 on staging with a private preview
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Production now has the public client id of its own Netlify app, "Marzigo (Production)", registered on 2026-12-31. It is a separate app from the staging one, with its own secret.

With its secret in the vault, an owner can connect their Netlify account in production (built in pull request 931). Staging and the Previews do not change.

## Before this merges

1. Done: Himesh connected Netlify on staging on 2026-12-31 (step 1 of "Check it on staging first" in `docs/runbooks/netlify.md`).
2. `NETLIFY_OAUTH_CLIENT_SECRET` is in the vault's `production` environment, the same way as staging: the value at `/`, and a reference in `/workers/app`. The vault sync removes a Worker secret that the vault does not hold.

## How to test

After the release that carries this and pull request 931: Connections, Netlify, connect, and come back to Marzigo connected.

Checked before this pull request, against Netlify's sign-in address:

- It accepts this client id with `https://marzigo.com/connect/netlify/callback`.
- It refuses a changed client id, and it refuses another redirect address.

No tests were run locally; CI runs them.

## Follow-ups

- Before the release: steps 2 to 6 of the staging check, on a test website with a private preview. Not done yet.
- Connect one real Netlify account in production after the release.
- Vercel is still not set up in any environment (`docs/runbooks/vercel.md`).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801331424&installation_model_id=444514&pr_number=952&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F952&variant=prove_it_works&signature=ccc24441067d4929dda8f0f4b60a2d78743528ce20c7adc81991be4494874f02"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/952?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
