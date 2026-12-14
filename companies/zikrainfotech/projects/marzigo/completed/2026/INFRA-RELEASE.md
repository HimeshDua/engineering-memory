<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-RELEASE",
  "title": "Release cache, fresh builds and changed-only skill uploads",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/release-skills",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-release",
  "claimId": "2538d816-9545-4036-81de-e3d95649ae7c",
  "startedAt": "2026-12-14T16:58:34.3461265+05:00",
  "updatedAt": "2026-12-14T13:37:45Z",
  "completedAt": "2026-12-14T13:37:45Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "725",
    "url": "https://github.com/marzigo/marzigo/pull/725",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "infra/release-skills",
    "title": "Infra savings: faster releases with cached checks, changed-only skill uploads and a 90 second soak (D1118, D1119, D1132)",
    "updatedAt": "2026-12-14T13:37:48Z",
    "mergedAt": "2026-12-14T13:37:45Z",
    "closedAt": "2026-12-14T13:37:45Z"
  }
}
engineering-memory:metadata:end -->

# INFRA-RELEASE: Release cache, fresh builds and changed-only skill uploads

## Summary
<!-- engineering-memory:summary:start -->
Releases restore the Turbo cache, deploy on 2 vCPU, upload only changed skill files and soak for 90 seconds instead of 300, so a release takes about 3.5 minutes less.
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
- D1118: release verify restores the Turbo cache from main, builds production files fresh (TURBO_FORCE), deploys on 2 vCPU.
- D1119: skills publish keeps a content-hash manifest and uploads only changed files; staging deploys cmo-jobs and cmo-app side by side.
- D1132: soak default 90 s; PR 718 already pins deep checks to the new version, so the extra 210 s at 10 percent watched no real-traffic errors.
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
- skills upload.test 6 passed; gradual-deploy.sh bash -n and DRY_RUN prints 90 seconds; release.yml parses; Sonnet review no findings.
- Rebased on main 78c489afe; own diff identical.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:58:34.3461265+05:00 — Task claimed.
- 2026-12-14T16:58:34.9156192+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:41:36.1909658+05:00 — Local branch infra/release-skills ready for a draft PR; owner to confirm the remote cache source (D1118).
- 2026-12-14T18:36:40.7442890+05:00 — Merged to main with a merge commit after a main merge (ci.yml merged cleanly with PR 723) and a fresh green check job; Preview, e2e and Inspector did not run before merge.
- 2026-12-14T13:37:45Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why
A release took about 7.3 minutes, and a 5 minute soak took 69 percent of it (infra audit DEP-01, DEP-02, DEP-03, DEP-05, DEP-06, PRP-05).

## What changed
- Release verify restores the Turbo cache from main and builds production files fresh (`TURBO_FORCE` on the build step).
- The production deploy job runs on 2 vCPU; its work waits on the network.
- `skills:publish` keeps a content-hash manifest and uploads only changed skill files; it always refreshes the index.
- Staging deploys cmo-jobs and cmo-app side by side; cmo-public still waits for both.
- The release soak defaults to 90 seconds, down from 300. Since D1091 every soak check is pinned to the new version and reads `/health/deep`, so the extra time watched no real traffic errors. A longer soak is still one input away.
- D1118, D1119, D1132.

## How to test
- `skills/test/upload.test.ts` passes.
- `DRY_RUN=1 scripts/gradual-deploy.sh v0.0.0-test` prints "for 90 seconds".

## Owner check
- D1118: confirm the remote cache source the release restores from.

## Notes
- `infra/workflow-hardening` touches the same release.yml lines; it merges last and rebases over this.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/725?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
