<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PREVIEW-STABLE-SECRETS",
  "title": "Keep a Preview's secrets the same across pushes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/preview-stable-secrets",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/objective-proskuriakova-08ddf8",
  "claimId": "9d732ed4-a641-48cc-8d47-89522cbd7a5e",
  "startedAt": "2026-12-29T22:55:50.1053865+05:00",
  "updatedAt": "2026-12-29T23:01:34.0994961+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Changes only the Preview secrets step in ci.yml, one new script with its test and three comments. PRs 537, 599, 921 and 922 touch none of these files; the two historical tasks are finished and about other features.",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:55:50.1053865+05:00 — Task claimed.
- 2026-12-29T22:55:51.8859152+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T22:56:17.3393145+05:00 — Task rebound: Work happens in the desktop session's own worktree; the planned path was never created.
- 2026-12-29T23:01:34.0994961+05:00 — Committed locally. Next: Himesh sets the PREVIEW_SECRET_SEED repository secret, then push and draft PR on Himesh's yes, then watch the Inspector job on a second push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
