<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PREVIEW-STABLE-SECRETS",
  "title": "Keep a Preview's secrets the same across pushes",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/preview-stable-secrets",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/objective-proskuriakova-08ddf8",
  "claimId": "9d732ed4-a641-48cc-8d47-89522cbd7a5e",
  "startedAt": "2026-12-29T22:55:50.1053865+05:00",
  "updatedAt": "2026-12-30T09:46:38Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Changes only the Preview secrets step in ci.yml, one new script with its test and three comments. PRs 537, 599, 921 and 922 touch none of these files; the two historical tasks are finished and about other features.",
  "changeRequest": {
    "provider": "github",
    "id": "923",
    "url": "https://github.com/marzigo/marzigo/pull/923",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/preview-stable-secrets",
    "title": "fix(ci): a Preview keeps the same secrets on every push, so good API keys stop getting a 401",
    "updatedAt": "2026-12-30T09:46:38Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# PREVIEW-STABLE-SECRETS: Keep a Preview's secrets the same across pushes

## Summary
<!-- engineering-memory:summary:start -->
Pull request checks no longer fail now and then with a 401 for a good API key: each Preview keeps the same secrets on every push. No change for customers.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The MCP Inspector job on Previews now and then got a 401 for a good API key (PR 883 run 52568326264, PR 898 run 52516473684), also after D1441 made a failed key lookup answer 503.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Each push gave the Preview new random secrets, API_KEY_PEPPER included. The old version still answered some requests after a redeploy (seen up to 37 seconds later on PR 870) and refused keys made under the new pepper. The Worker log lines of the failed calls were not read.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1452: work out each Preview secret from the pull request number and the GitHub secret PREVIEW_SECRET_SEED. No retry in the check, and the key check is unchanged.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Preview secrets come from the pull request number and one seed, so the old and new versions accept the same keys and sign-ins.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- scripts/preview-secrets.ts and its test, the preview job in ci.yml, turbo.json test inputs, rotate-secrets.md, comments in keys-env.ts and approvals/keys.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Dry run of the script with a made-up seed: same PR gives the same file, another PR another file, a missing seed exits 1. One independent read-only review: no blocking bug, three low findings fixed. Tests, typecheck and lint not run; they run in GitHub CI.
- CI check job green on both pushes (typecheck, lint, tests).,MCP Inspector passed 70 of 70 checks on a new Preview (run 52585385258) and on a redeployed one (run 52721091830). The redeploy run showed no overlap of old and new versions after the key was made, so it does not prove the fix by itself.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:55:50.1053865+05:00 — Task claimed.
- 2026-12-29T22:55:51.8859152+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T22:56:17.3393145+05:00 — Task rebound: Work happens in the desktop session's own worktree; the planned path was never created.
- 2026-12-29T23:01:34.0994961+05:00 — Committed locally. Next: Himesh sets the PREVIEW_SECRET_SEED repository secret, then push and draft PR on Himesh's yes, then watch the Inspector job on a second push.
- 2026-12-29T23:09:41.1001352+05:00 — Draft PR 923 opened. Not ready until Himesh sets the PREVIEW_SECRET_SEED repository secret.
- 2026-12-30T14:47:21.5561187+05:00 — PR 923 ready, all checks green on both full runs, e2e included. Waiting for Himesh's yes to merge. After the merge: watch redeployed Previews for a 401.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A good API key now and then got a 401 in the MCP Inspector job, just after a push. The key was good. Each push gave the Preview new random secrets, and the old version of the Preview still answered some requests for up to about a minute with the old ones. A Preview now keeps the same secrets on every push.

Customers were not affected by this cause: staging and production keep their key secret across releases.

## Setup
The repository Actions secret `PREVIEW_SECRET_SEED` is set (29 December). Without it, the Preview job stops with a clear error. A new value ends the sign-ins and test keys of each Preview at its next push (`docs/runbooks/rotate-secrets.md`, section 4).

## What changed
- **`scripts/preview-secrets.ts`** works out each Preview secret from the pull request number and the seed. Two pull requests never share a secret.
- **The Preview job in `ci.yml`** runs that script in place of `openssl rand`.
- **The key check is unchanged.** A revoked, expired, wrong or unknown key still gets a 401. No retry was added to the Inspector script.
- **`turbo.json`** runs the script tests and their typecheck again when a file in `scripts/` changes.

The decision is D1452. It corrects D1441, which named a database error as the likely cause for PR 898. The 503 answer from D1441 stays.

## Evidence
- On PR 870 (run 52575632589), the old version answered 4 more times after the new one was up, the last time 37 seconds later.
- From 14 to 29 December, sign-in or key failures in the Inspector job came on 4 of 90 redeployed Previews (PRs 786, 883, 886 and 898) and on 0 of 161 new ones.
- Not proven: the Worker log lines of those four failures were not read, so the cause of each one is worked out from the timing and the code.

## How to test
- `packages/testing/test/preview-secrets.test.ts`: one pull request always gets the same secrets, another gets different ones, a missing seed stops the job, and `ci.yml` passes the pull request number and the seed.
- Two full runs on this pull request: a new Preview (run 52585385258) and a redeployed one (run 52721091830). The MCP Inspector job passed all 70 checks on both.

What those runs do not show: on the redeploy, the Inspector made its key 46 seconds after the deploy, and a check from one laptop saw no old version answering by then. So the old and new versions did not visibly overlap in that run. That both hold the same secrets follows from the script, its test and the unchanged seed. The lasting proof is no more 401s on redeployed Previews, where 4 of 90 failed before.

Tests, typecheck and lint ran in CI only.

## Screenshots
None: no screen changed. No release note: nothing visible changed.

## Follow-ups
- Each pull request that is open now still changes secrets once, on its first push after the merge. A 401 on that push does not mean the fix failed.
- In the first minute after a push, a test can still reach the old code.
- The "tool not found" failure on PR 897 came on a new Preview, so it has another cause. That one is still open.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801159764&installation_model_id=444514&pr_number=923&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F923&variant=show_it_working&signature=01b586d6ca7c6b732eda649fe8d2727111cce422776dfa5ad2fcc52aa259be8f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/923?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
