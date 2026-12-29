<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-473",
  "title": "Mascot Animation Improve",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-473-summi-motion",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-473-summi-motion",
  "claimId": "993f8ab0-2f25-4501-af50-4d964c4cdcc0",
  "startedAt": "2026-10-30T14:33:54.8731485+05:00",
  "updatedAt": "2026-12-29T22:26:30.7078905+05:00",
  "completedAt": "2026-10-30T19:48:06.2485064+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: open PRs 182/414/484/500/505 and SDEV-447 do not touch Summi art or motion; SDEV-457 is merged",
  "changeRequest": {
    "provider": "github",
    "id": "523",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/523",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-473-summi-motion",
    "title": "SDEV-473: Summi walks in, sits down, then only its eyes move",
    "updatedAt": "2026-10-30T14:17:02Z",
    "mergedAt": "2026-10-30T14:16:59Z",
    "closedAt": "2026-10-30T14:16:59Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-473: Mascot Animation Improve

## Summary
<!-- engineering-memory:summary:start -->
On sign-in, Summi now walks in once, sits down, and then only its eyes move, and the page uses less CPU while idle.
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
- 2026-10-30T17:50:05.4435665+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-473-before.png
- 2026-10-30T18:09:04.4523345+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-473-after.png
- 2026-10-30T18:09:07.2642251+05:00 — Demo clip: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-473-clip.webm (32s: walk-in, eyes follow pointer and caret, eyes shut for password, frown at wrong password, sparkle eyes on Opening Summit)
- 2026-10-30T18:09:10.1203025+05:00 — PR 523 description now holds the clip, before/after (dark), sparkle and frown shots and the phone layout, uploaded as GitHub attachments.
- 2026-10-30T18:09:12.9143399+05:00 — Perf check (headless, software GL, dev build): square fields cost about 9% main-thread at idle (0% without them); everything paused 0% idle; first-visit sign-in images about 730 KB.
- 2026-10-30T18:21:06.1663844+05:00 — Square fields now draw about 15 times a second: idle main-thread time on sign-in fell from about 9% to about 2% (headless, software GL). biome, tsc and 21 auth tests passed.
- 2026-10-30T19:48:06.2485064+05:00 — Task closed as completed: PR 523 merged into dev on 2026-10-30 (head d406d6728 matches the last local commit)
- 2026-12-29T22:26:30.7078905+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

SDEV-473. Summi on sign-in used to drop in and float. It now arrives like a character and then sits still, so it feels alive without pulling the eye from the form.

- **Arrival, once per tab.** Summi waddles in, swaying onto each planted foot, stops to wave hello, crouches and plops down to sit. The items around it then pop in one by one. After that only its eyes and face move: no float, no limb or item motion.
- **Eyes and face.** The eyes follow the pointer and the caret with a slow, smooth glide, and drift now and then while someone is around. Summi blinks through a half-closed lid, dozes when the page is idle, closes its eyes for a hidden password, frowns at a wrong password and smiles with sparkling eyes when someone signs in.
- **Clean face changes.** A change of expression blinks through the closed face, and the old face is held whole beneath the new one, so two pairs of eyes never show at once.
- **Background.** A faint field of small squares sits across the top of the form side and on the brand stage. A few squares slowly fade to a new shade.
- **Peek Summi** (empty and error pages). It opens its eyes as it appears, then blinks and sometimes glances aside at its own pace. Its oops and search moods gained blink frames.

## Clip and screenshots

Local stack, synthetic test accounts. The clip shows the walk-in and sit, the eyes following the pointer and the caret, the eyes closing for the password, the frown at a wrong password, and the sparkle eyes on "Opening Summit".

https://github.com/user-attachments/assets/edb09e76-a718-40de-8ba8-13d3a4d5589c

Before (staging, dark):

![Before](https://github.com/user-attachments/assets/a1e26aa1-600f-402b-9660-6520c6a225ea)

After (dark), seated with the square fields:

![After, dark](https://github.com/user-attachments/assets/8b80078e-a34d-4338-bf08-2ff580d1b84c)

Sparkle eyes as it sits down, and the frown at a wrong password:

<img src="https://github.com/user-attachments/assets/d72c7aaf-f72f-46c3-a855-1ec4f5bbc504" width="49%" alt="Sparkle eyes"> <img src="https://github.com/user-attachments/assets/234b3844-23a1-42e6-8333-1722f5069962" width="49%" alt="Frown at a wrong password">

Phone width: the stage is hidden, the small Summi sits beside the logo, and the squares hold still:

<img src="https://github.com/user-attachments/assets/6eb12300-298b-4195-82c8-0f3874d8689c" width="320" alt="Phone layout">

## Decisions

- **Plays once, then stays seated.** Signing in re-mounts the page, so a module flag remembers that Summi already sat down in this tab. "Opening Summit" never replays the walk-in, and neither does Pause and Play.
- **Motion has an off switch everywhere it runs.** Reduced motion shows Summi already seated, with nothing moving. The stage's Pause button stops Summi, the shader and both square fields, and the choice is kept for this browser. Below `lg` the stage and its Pause button are hidden, so the form-side squares hold still there.
- **One blink for both Summis.** The sign-in stage builds its lids from the shared `blink()` in `summi-life.ts`. Each Summi keeps its own pace.
- **Sideways scroll fixed.** The form's glow spilled 140px past its column, which made the page scroll sideways at 320px and at 200% zoom. This was already on dev. The layout now uses `overflow-x: clip`, which cuts off the glow without making a new scroll area.
- **The walk-in is one 3.94s CSS timeline.** The poses, the body's lean and squash, and the shadow share it, so the beats line up.

## Review notes

- Most of the files are art: 24 webp files in `public/auth` and `public/summi`, about 820 KB in total. `summi-props.webp` is deleted because separate item images replaced it.
- The code to read is `auth-stage.tsx` (eyes, face swaps, arrival), `auth-pixel-field.tsx` (the squares), the auth block in `globals.css`, and `summi.tsx` with `summi-life.ts`.
- Not done here: on screens below 421px, the local and staging test-account buttons cut off long names. That was already on dev and belongs in its own small PR.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/523?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795956540&installation_model_id=432349&pr_number=523&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F523&signature=9a5585246f9f5a6609ecc9b5e0603c39d6a9764186ab96f6f7882ea274d758b1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
