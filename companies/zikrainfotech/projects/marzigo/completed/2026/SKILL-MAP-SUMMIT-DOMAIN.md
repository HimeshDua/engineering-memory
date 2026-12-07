<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SKILL-MAP-SUMMIT-DOMAIN",
  "title": "Add summit-ehr.com to skill map team domains",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/skill-map-summit-domain",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/skill-map-summit-domain",
  "claimId": "4a3fc77d-d3d8-45bc-acdb-b341cabd7f58",
  "startedAt": "2026-12-07T19:51:58.1478947+05:00",
  "updatedAt": "2026-12-07T23:21:31.2791588+05:00",
  "completedAt": "2026-12-07T23:21:31.2791588+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SKILL-MAP-SUMMIT-DOMAIN: Add summit-ehr.com to skill map team domains

## Summary
<!-- engineering-memory:summary:start -->
Verified summit-ehr.com accounts can now open the skill map and see it in the account menu.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
People with summit-ehr.com accounts could not open the skill map; only the listed team domains could.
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
1. Added summit-ehr.com to SKILL_MAP_TEAM_DOMAINS in all four wrangler env blocks; logged D975.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/wrangler.jsonc: SKILL_MAP_TEAM_DOMAINS in all four env blocks,docs/decisions.md: D975
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome check on apps/app/wrangler.jsonc passed; no tests run; merged PR 639 before CI finished at the user's request.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T19:51:58.1478947+05:00 — Task claimed.
- 2026-12-07T23:21:27.0180620+05:00 — PR 639 (https://github.com/marzigo/marzigo/pull/639) merged into main on 2026-12-07 at 48633e47f.
- 2026-12-07T23:21:31.2791588+05:00 — Task closed as completed: PR 639 merged into main
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
