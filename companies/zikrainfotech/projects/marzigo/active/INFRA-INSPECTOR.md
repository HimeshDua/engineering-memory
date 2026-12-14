<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-INSPECTOR",
  "title": "Run MCP Inspector checks in parallel groups",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/inspector-parallel",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-inspector",
  "claimId": "f7f2c035-2c32-47ca-843a-798dcef1e680",
  "startedAt": "2026-12-14T16:58:10.3901955+05:00",
  "updatedAt": "2026-12-14T12:48:00Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "724",
    "url": "https://github.com/marzigo/marzigo/pull/724",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/inspector-parallel",
    "title": "Infra savings: MCP Inspector checks run in four parallel groups (D1116, D1117)",
    "updatedAt": "2026-12-14T12:48:00Z",
    "mergedAt": null,
    "closedAt": null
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
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844479&installation_model_id=444514&pr_number=724&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F724&variant=prove_it_works&signature=6d6d93e23ee71cc2be4f11cd07489e21656ca2305b5dff49a51ec5cab68b2e1a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/724?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
