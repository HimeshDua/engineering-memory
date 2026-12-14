<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-INSPECTOR",
  "title": "Run MCP Inspector checks in parallel groups",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/inspector-parallel",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-inspector",
  "claimId": "f7f2c035-2c32-47ca-843a-798dcef1e680",
  "startedAt": "2026-12-14T16:58:10.3901955+05:00",
  "updatedAt": "2026-12-14T13:36:19Z",
  "completedAt": "2026-12-14T13:36:19Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "724",
    "url": "https://github.com/marzigo/marzigo/pull/724",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "infra/inspector-parallel",
    "title": "Infra savings: MCP Inspector checks run in four parallel groups (D1116, D1117)",
    "updatedAt": "2026-12-14T13:36:22Z",
    "mergedAt": "2026-12-14T13:36:19Z",
    "closedAt": "2026-12-14T13:36:19Z"
  }
}
engineering-memory:metadata:end -->

# INFRA-INSPECTOR: Run MCP Inspector checks in parallel groups

## Summary
<!-- engineering-memory:summary:start -->
The MCP Inspector CI step runs its checks in four parallel groups with their own keys, so it should take about 2 minutes instead of 5.5.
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
- D1116: four groups (core, social, visibility, workspace), each with its own work folder, Inspector config and log; revoke check last; a group still running after 600 s is stopped and fails with its log.
- D1117: each group gets its own short-lived 1 USD key because the Preview allows 60 tool calls a minute per key; with CMO_TEST_KEY passed in the groups run one after another.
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
- Offline stub harness: 35.3 s to 13.1 s, 70 PASS; injected failure, early exit and 3 s deadline each exit 1 with the group log; Sonnet review P2 (no deadline) fixed.
- Real Preview time is inferred, not measured, until the first push.
- Rebased on main 78c489afe; own diff identical.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:58:10.3901955+05:00 — Task claimed.
- 2026-12-14T16:58:11.4678840+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:41:12.5131993+05:00 — Local branch infra/inspector-parallel ready for a draft PR.
- 2026-12-14T18:36:08.4699809+05:00 — Merged to main with a merge commit after a main merge (log files only); check job green on 326c46079; Preview, e2e and Inspector did not run before merge, so the parallel groups first run on the next ready PR.
- 2026-12-14T13:36:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why
The MCP Inspector step took about 330 seconds, running every check one after another (infra audit PRP-04).

## What changed
- After shared sign-in and key creation, the checks run in four groups at once: core, social, visibility and workspace. Each group has its own work folder, Inspector config, log and API key. The Preview allows 60 tool calls a minute per key, so one shared key would hit the limit.
- Each group's log prints in full when it ends, with its FAIL lines counted. A group that stops early, or is still running after 600 seconds, fails with its log.
- Both `inspector_once` write checks stay in order inside the social group. The revoke check runs last.
- When `CMO_TEST_KEY` is passed in (staging), the groups run one after another as before.
- D1116, D1117.

## How to test
- Offline stub harness (stubbed Inspector and curl, 300 ms per call): 35.3 s before, 13.1 s after, 70 PASS. An injected failure, an early exit and a 3 second deadline each exit 1 with that group's log.
- Expected on a real Preview: about 110 to 130 s. Inferred, not measured yet.

## Notes
- The three extra keys expire after 1 day with a 1 USD cap and are not revoked.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/724?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
