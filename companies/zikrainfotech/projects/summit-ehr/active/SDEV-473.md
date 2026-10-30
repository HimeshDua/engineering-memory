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
  "updatedAt": "2026-10-30T17:16:22.0932145+05:00",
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
On sign-in, Summi waddles in once, sits down and smiles, then only its eyes and face move; nothing replays on sign-in or Pause/Play.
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
- Decision: user rejected random arm/leg/hover/item motion and the sky drop; sign-in Summi waddles toward the viewer, pauses, plops down, then eyes and face only.
- Decision: walk-in plays once per tab (module flag); a remounted stage renders seated, since QueryProvider re-keys the page on sign-in.
- Root cause of the replay on Opening Summit: QueryProvider key changes from anonymous to the signed-in identity, so React mounts a new AuthStage.
- Decision: a hello wave in the pause (reusing the arm-in/arm-out frames); easy to drop if the user wants a plain pause.
- Sign-in pixel field (user asked for the Aceternity header effect): ours is a canvas, not their image; theirs is static, ours twinkles slowly; follows Pause, reduced motion, hidden tab, off screen.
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
- 2026-10-30T15:48:35.8595629+05:00 — Commit 05ec56edb: sitting art, walk frames, seated state, shadow at the feet, new :3 sign-in face, limb webps removed.
- 2026-10-30T15:48:39.2473978+05:00 — Codex Sol/high review found two real bugs (password focus during the walk kept eyes open; Pause/Play replayed the walk); both fixed and rechecked in the browser.
- 2026-10-30T15:48:42.6266258+05:00 — Checks run: tsc, biome lint+format on edited TS, stylelint globals.css, auth tests 22 pass; browser on :3009 (walk frames, smile timing, sign-in seated, password and Pause/Play).
- 2026-10-30T15:48:45.9021231+05:00 — Follow-up idea: sitting webps are ~64 KB each at quality 90; quality 82 gives ~42 KB.
- 2026-10-30T15:57:05.3890923+05:00 — User chose the sparkle-eyes sign-in face over the :3 one; committed.
- 2026-10-30T16:08:27.5339513+05:00 — Commit 3565812fc: face changes blink through shut lids and hold the old face under the new one; measured 0 frames with live eyes showing through.
- 2026-10-30T16:08:31.4925671+05:00 — Commit dc9faf941: walk-in with arms down, sway onto the planted foot (no lift), hello wave in the pause, crouch before the plop; timeline generated by .tmp/summi-art/arrival-css.mjs + splice-arrival.py.
- 2026-10-30T16:08:35.9116188+05:00 — Checks run: tsc, biome lint+format on edited TS, stylelint globals.css, auth tests 22 pass; browser on :3009 (walk film, password during walk, Pause/Play, smile after the real end). No new Codex review for the walk (CSS and art only).
- 2026-10-30T16:20:28.3554836+05:00 — Commit: eyes follow with a time-based critically damped spring (0.35s glide, ~0.7-0.9s to settle, max 0.82px per frame vs ~1.4px); idle wander every 2-4.6s. Checks: tsc, biome, auth tests, browser gaze log.
- 2026-10-30T16:33:06.3009269+05:00 — Pixel field built (uncommitted): form side + stage in the text colour; Codex Sol/high found 2 real issues (pause lost when storage blocked; DPR change not redrawn), both fixed; DPR fix not verifiable in headless (no MQL change events). Waiting on user: placement.
- 2026-10-30T16:36:05.4927333+05:00 — Pixel field committed on both halves; strength 0.3 light, 0.15 dark; cells snapped to whole device pixels (fixed sliver lines at 125% scale). Checks: tsc, biome, stylelint, auth tests, browser at 125% light/dark, pause/reduced motion.
- 2026-10-30T16:45:18.9595817+05:00 — Interface review of /signin: square pattern now holds still below lg (no pause control there); form glow clipped so 320px and 200% zoom no longer scroll sideways. Checked with biome, tsc, 22 auth tests and a browser recheck at 320/640/900/1440.
- 2026-10-30T17:16:22.0932145+05:00 — Dedupe pass: sign-in Summi now uses the shared summi-life blink (BLINK copy and its test removed; last half beat 55ms to 50ms); unused summi-props.webp deleted. biome, tsc, 34 auth/brand/errors tests and a browser blink check passed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
