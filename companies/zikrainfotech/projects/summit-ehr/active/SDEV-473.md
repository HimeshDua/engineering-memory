<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-473",
  "title": "Mascot Animation Improve",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-473-summi-motion",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-473-summi-motion",
  "claimId": "993f8ab0-2f25-4501-af50-4d964c4cdcc0",
  "startedAt": "2026-10-30T14:33:54.8731485+05:00",
  "updatedAt": "2026-10-30T15:10:21.9209297+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: open PRs 182/414/484/500/505 and SDEV-447 do not touch Summi art or motion; SDEV-457 is merged",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-473: Mascot Animation Improve

## Summary
<!-- engineering-memory:summary:start -->
The sign-in Summi now hovers, waves, paddles its feet and flaps its arm among floating, twinkling items that cheer on success and wobble on a mistake; the empty-list Summi blinks and glances without moving.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Peek Summi only blinked on a fixed 5 s step; the sign-in Summi swapped faces with hard cuts and its raised arm never moved.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Motion stays frame swaps and opacity fades only; the mascot's position never moves (user rule from SDEV-457).
- Sign-in arm is its own layer with three drawn poses; face images leave the arm box transparent with a 3 px overlap so no seam shows.
- Peek Summi runs a random timeline (blink, double blink, glance) only while on screen, in a visible tab, without reduced motion.
- New art is Codex imagegen edits of the shipped art, aligned and pasted back only where it changed.
- Side web for checks runs on :3009 (proxies :4318/:8111) from .tmp/summi-web, beside the untouched :3000 stack.
- 2026-10-30 the user asked for whole-body life (legs, hands, items) and chose whole-body float for the sign-in Summi; peek Summi stays fixed.
- Limbs are layers in three non-overlapping boxes (arm, legs, hand); items are split from the old props image so each floats on its own.
- Round-1 Codex Astra review found two real peek timer bugs (playback ignored reduced motion and hidden tabs; a mood change could leave the eyes shut); both fixed.
- Round-2 Codex Astra review found two real reaction bugs (a background tab could leave data-wobble set; reaction windows shorter than the staggered CSS); both fixed.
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
- Targeted checks: tsc, biome and stylelint clean; tests pass per folder (auth 24, brand 8, errors 5, feedback 3, data 44).
- Browser on :3009: hover, item bob and twinkle, wave, paddle, flap, doze and wake, wobble on a wrong password, cheer on success; seams checked at three viewport sizes.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-30T14:33:54.8731485+05:00 — Task claimed.
- 2026-10-30T15:10:21.9209297+05:00 — Committed f8b371865 on feat/sdev-473-summi-motion (not pushed, no PR). Side web on :3009 from .tmp/summi-web. summi-props.webp is now unused; deletion awaits the user.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
