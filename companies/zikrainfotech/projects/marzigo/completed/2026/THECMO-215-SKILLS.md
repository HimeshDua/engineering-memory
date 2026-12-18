<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-SKILLS",
  "title": "Zernio v2: move 5 skills off v1 operations and Reddit research",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "claude/silly-lehmann-e99a33",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/silly-lehmann-e99a33",
  "claimId": "dd8b5cb2-8222-4b29-b040-0a0eeeb47182",
  "startedAt": "2026-12-18T13:49:54.8374969+05:00",
  "updatedAt": "2026-12-18T15:09:45.6318975+05:00",
  "completedAt": "2026-12-18T15:09:45.6318975+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "skills only; no adapter or zernio.run code",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-215-SKILLS: Zernio v2: move 5 skills off v1 operations and Reddit research

## Summary
<!-- engineering-memory:summary:start -->
Five Marzigo skills no longer send the AI to Zernio v1 operations or Reddit research, so they keep working after zernio.run moves to v2 (ticket THECMO-291, Complete Migration of Zernio from v1 to v2).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After THECMO-215 (8) ships, zernio.run refuses v1 operation names, and PR 795 made research.conversations answer not_built for Reddit. Five skills still named those.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Skills only: no adapter or zernio.run code (other THECMO-215 records own those)
- v2 operations checked against the saved spec x-replaces-v1 and the 49 operations zernio.run no longer offers; none of the five is among them
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. marzigo-ads-review 1.3.3: removed POST /v1/ads/rules (ad rules are closed on v2); a schedule.watch of ads.report with a limit alerts and the owner pauses with ads.pause
2. marzigo-competitor-profile 1.8.2 and marzigo-trends 1.1.4: Instagram profile lookup is now GET /v2/accounts/{accountId}/profile-lookups
3. marzigo-trends 1.1.4: hashtag read is now GET /v2/accounts/{accountId}/hashtags/{hashtag}
4. marzigo-offers 1.1.8: ending a discount uses GET and POST /v2/stores/{accountId}/discounts (state)
5. marzigo-link-building 1.3.3: removed the research.conversations Reddit step; communities are searched with web search
6. Generated skills index rebuilt; one content eval case added per skill
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-ads-review, marzigo-competitor-profile, marzigo-trends, marzigo-offers, marzigo-link-building (SKILL.md and evals)
- packages/core/src/skills/generated/index.json
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- skills eval, all skills offline: 1098 of 1098 cases pass, routing 497 of 497 (100 percent, bar 90)
- skills eval, five changed skills: 44 of 44 cases pass, routing 23 of 23
- skills build check: generated files up to date; Biome clean on the five skill folders; opener eval skipped (needs a Claude login)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T13:49:54.8374969+05:00 — Task claimed.
- 2026-12-18T13:49:55.9182196+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T13:50:25.3944418+05:00 — Task rebound: Desktop session edits only its own worktree; planned path was never created
- 2026-12-18T13:50:45.1839670+05:00 — Committed locally as 487afa94f on claude/silly-lehmann-e99a33. Not pushed, no PR. Merges after PR 799 (zernio.run v2) or in the same release.
- 2026-12-18T14:42:22.4145957+05:00 — Task resumed.
- 2026-12-18T14:42:48.3605230+05:00 — Draft PR 800 opened, head feat/zernio-v2-skills, same commits as local branch claude/silly-lehmann-e99a33. set-change refused: the record's branch is the local name.
- 2026-12-18T15:09:18.2195842+05:00 — PR 800 (feat/zernio-v2-skills) merged to main at c93467e67 with every check green on c7740e316.
- 2026-12-18T15:09:45.6318975+05:00 — Task closed as completed: PR 800 merged to main at c93467e67; the record could not link it because the PR head feat/zernio-v2-skills differs from the recorded session branch
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
