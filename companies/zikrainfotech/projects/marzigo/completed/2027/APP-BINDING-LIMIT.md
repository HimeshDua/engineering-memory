<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "APP-BINDING-LIMIT",
  "title": "Release fix: cmo-app is over Cloudflare's 128 settings limit",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/app-binding-limit",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/app-binding-limit",
  "claimId": "fadcbd3a-35e9-4f25-9ba8-08348913402c",
  "startedAt": "2027-01-02T00:45:49.5242475+05:00",
  "updatedAt": "2027-01-01T20:04:25Z",
  "completedAt": "2027-01-01T20:04:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR removes GOOGLE_PROJECT_ID from cmo-app; 976 and 537 touch other lines, the rest are finished tasks",
  "changeRequest": {
    "provider": "github",
    "id": "985",
    "url": "https://github.com/marzigo/marzigo/pull/985",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/app-binding-limit",
    "title": "Release fix: remove an unused setting so cmo-app fits Cloudflare's limit",
    "updatedAt": "2027-01-01T20:04:27Z",
    "mergedAt": "2027-01-01T20:04:25Z",
    "closedAt": "2027-01-01T20:04:25Z"
  }
}
engineering-memory:metadata:end -->

# APP-BINDING-LIMIT: Release fix: cmo-app is over Cloudflare's 128 settings limit

## Summary
<!-- engineering-memory:summary:start -->
Releases work again: the main app was one setting over Cloudflare's limit of 128, so release 0.2.111 was refused; an unused setting is removed and a test guards the count.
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
- 2027-01-02T00:45:49.5242475+05:00 — Task claimed.
- 2027-01-02T00:45:51.3749524+05:00 — Unplanned: not tied to a project goal
- 2027-01-02T00:47:23.2085708+05:00 — Release v0.2.111 failed at the cmo-app upload: 129 vars and secrets, limit 128 (code 10055). Migrations up to core 0127 are applied in production; cmo-jobs was put back; customers stay on v0.2.109,Himesh approved the fix, the merge when green, and release v0.2.112 after the template tool PR from the Staging features chat
- 2027-01-02T01:04:10.6811486+05:00 — PR 985 checks on de41cb055: typecheck, lint, test and build, Preview, MCP Inspector and e2e all green on GitHub; nothing was run on the laptop. Follow-ups: clear more unused vars, and count vars and secrets before the migrations of a release
- 2027-01-01T20:04:25Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Release v0.2.111 failed. Cloudflare refused the new `cmo-app` version: "Too many text bindings, found a total of 129, they exceed the limit of 128" (code 10055). Production still runs v0.2.109.

- Removed the var `GOOGLE_PROJECT_ID` from `apps/app/wrangler.jsonc` (every environment). No code reads it. `cmo-jobs` and `cmo-public` keep theirs.
- Added a test that fails when `cmo-app` has more than 80 production vars. Production holds 48 secrets, so 80 is the most that fits.

Decision: D1551. No release note: nothing visible changed.

## How to test

- `production-settings.test.ts` passes: 80 production vars.
- The real proof is the next release: Cloudflare accepts the new `cmo-app` version.

## Follow-ups

- Clear more unused vars. There is no free place now, so the next new secret on `cmo-app` breaks a release again.
- Count vars and secrets in the release workflow before the migrations run.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/985?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
