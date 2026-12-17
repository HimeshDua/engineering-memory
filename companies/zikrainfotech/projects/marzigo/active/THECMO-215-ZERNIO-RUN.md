<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ZERNIO-RUN",
  "title": "Zernio v2 zernio.run, spec loader and spend rules",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-zernio-run",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-zernio-run-0ea511",
  "claimId": "7f43986d-925e-4912-a71d-03fa19d9aefb",
  "startedAt": "2026-12-18T01:53:45.4389946+05:00",
  "updatedAt": "2026-12-18T02:33:19.9627201+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 3 part 1 of THECMO-215: only zernio.run policy, spec loader and catalog job; sibling wave-2 tasks own the adapter files, PR 792 is unrelated date filters",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-215-ZERNIO-RUN: Zernio v2 zernio.run, spec loader and spend rules

## Summary
<!-- engineering-memory:summary:start -->
The AI keeps finding and running Zernio actions after v1 ends, now on v2, and every spend change still goes through an approving named tool.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Zernio API v1 ends 2027-03-07; zernio.find and zernio.run read the v1 spec and call v1 paths, and the policy is written for v1 groups.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1265 Ads and Tracking open on v2 with spend routed by body and a default-deny write list,D1266 v2 spec only; hasOperations counts /v2 rows so the retry sync refills after deploy,D1267 v2 group map; ad rules (D937) and one-object reads with no scope are closed,D1268 committed v1 deny map; one exception tracking/destinations,D1269 picks prove {adAccountId} and {locationId}; v2 ownership reads unwrapped
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Spec loader v2 only with /v2 prefix,Policy, tenancy wall, tiles, seed and guard check on v2 groups and paths,connectionId is the ads account scope,Profile lookups and hashtag search kept,Review fixes: metrics jobs is an ads path, team results settings closed, connectionId fills alone; queue ownership read
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc src and test clean in core, adapters, testing, app, jobs,vitest: policy+browser-connect 69, spec 14, app zernio-run+connections 155, jobs catalog 7, all pass,pnpm contracts no drift; biome clean except 3 old warnings,Opus reviewer: no spend leak; 3 findings fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T01:53:45.4389946+05:00 — Task claimed.
- 2026-12-18T01:53:46.5232740+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T01:54:02.7038847+05:00 — Task rebound: Desktop session may edit only its own worktree; planned path was never created
- 2026-12-18T02:33:19.9627201+05:00 — Seven local commits on feat/zernio-v2-zernio-run, not pushed; PR body in side-session notes pr-body-thecmo-215-8.md
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
