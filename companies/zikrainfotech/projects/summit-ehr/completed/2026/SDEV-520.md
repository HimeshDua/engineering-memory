<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-520",
  "title": "Remove animated grid texture from sign-in page",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-520-remove-auth-grid-texture",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-520",
  "claimId": "71d1521c-def7-4697-9e19-6038530108bb",
  "startedAt": "2026-11-06T19:56:08.6925627+05:00",
  "updatedAt": "2026-11-09T11:08:47Z",
  "completedAt": "2026-11-09T11:08:47Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: open PRs 393/441/489/524/620 are umbrella or unrelated edits and none touch auth-pixel-field; historical auth tasks are merged",
  "changeRequest": {
    "provider": "github",
    "id": "625",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/625",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-520-remove-auth-grid-texture",
    "title": "SDEV-520: Remove the square texture from the sign-in pages",
    "updatedAt": "2026-11-09T11:08:50Z",
    "mergedAt": "2026-11-09T11:08:47Z",
    "closedAt": "2026-11-09T11:08:47Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-520: Remove animated grid texture from sign-in page

## Summary
<!-- engineering-memory:summary:start -->
The sign-in and other auth pages no longer show the faint animated field of squares behind the form and on the brand stage.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A field of twinkling squares (added in SDEV-473) was drawn behind the sign-in form and over the brand stage; the team found it distracting and wants it gone from auth pages and any other page that has it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
AuthPixelField was mounted in AuthLayout (form side) and AuthStage (stage), so every auth page that uses AuthLayout showed it; no other page mounts it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Deleted AuthPixelField and its .auth-pixels CSS and removed relative isolate from the form column, which commit 9733adde2 added only for it.
- Kept the stage WebGL colour field, its Pause button and auth-motion.ts (the pause choice is still used); the shader's static dither grain is not a grid and stays to avoid banding.
- Marketing and landing pages have their own grid or dot backgrounds; left alone (hash-pinned files, colours untouchable) and reported instead.
- 2026-11-06 the user reviewed the after screenshot and said everything is good; the faint static grain in the stage shader was flagged as possible leftover texture and left as it is.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Removed the square texture: deleted AuthPixelField and its two mounts (auth layout form side, auth stage), the .auth-pixels CSS and the relative isolate on the form column, so sign-in, forgot password, reset password and the session error page are plain.
2. Removed the pause event in auth-motion.ts, found by the Codex review: the pixel field was its only listener. The Pause button and the saved choice still work.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/auth: auth-layout.tsx, auth-stage.tsx, auth-pixel-field.tsx (deleted), __tests__/auth-experience.test.tsx; apps/web/src/app/globals.css
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New test failed before the change and passes after; bun test of apps/web auth tests (42 pass); stack tests ui-policy, token-usage, ui-tokens, design-theme, signin-copy (22 pass); biome check, stylelint on globals.css and tsc --build all exit 0. No browser check: stack not started.
- Codex gpt-6.1-sol xhigh review (read-only, 134s) found one real low issue: the pause event had no listener left. Removed it, amended the commit, reran biome, auth tests (42 pass) and tsc, all exit 0.
- Update: the branch ran in a side web container on :3003 and /signin returned 200; the user's after screenshot of /signin shows no square texture. The agent's own browser capture did not complete (default profile redirected to /schedule), so that screenshot is the user's. Container stopped and removed afterwards.
- CI on PR 625 head fdb9a4309: validate and check both succeeded; no review comments or reviews yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T19:56:08.6925627+05:00 — Task claimed.
- 2026-11-06T20:00:04.1828457+05:00 — Committed eca794de7 on fix/sdev-520-remove-auth-grid-texture in .worktrees/sdev-520. Not pushed; no PR yet.
- 2026-11-06T20:00:16.1216105+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-520-before.png
- 2026-11-06T20:04:54.7970946+05:00 — Pushed fdb9a4309 and opened PR 625 against dev. After screenshot still to come.
- 2026-11-06T20:18:24.5613918+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-520-after.png
- 2026-11-06T20:18:27.5062113+05:00 — Needs review: PR 625 is open against dev, not draft, with before and after images in its description; waiting for a reviewer.
- 2026-11-06T21:02:59.1653122+05:00 — Both screenshots archived under SDEV-520 (safe, local only, not approved for export). Record is ready for review; PR 625 open and waiting for a reviewer.
- 2026-11-06T21:20:30.2822949+05:00 — Live check 6 Nov 21:20: PR 625 is mergeable, CI passes and nobody has reviewed it.
- 2026-11-06T22:21:06.0706035+05:00 — Reviewer expected to review this PR in the week of 2026-11-09.
- 2026-11-09T11:08:47Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-520 asks to remove the animated grid texture from the sign-in page, and from any other page that has it.

The texture is the field of faint twinkling squares added in SDEV-473. It was drawn in two places: behind the form and over the pastel brand stage on the right. Both mounts are gone. Every auth page shares one layout, so sign-in, forgot password, reset password, set password and the session pages all lose it. Nothing outside auth used the field.

What this PR removes:
- the pixel field component and its stylesheet block
- its two uses in the auth layout and the auth stage
- the `relative isolate` classes on the form column, which SDEV-473 added only so the field would paint behind the form
- the pause event in the motion helper, which the field was the only listener of

What stays on purpose:
- the stage's pastel WebGL background, its Pause button and the saved pause choice
- the very fine static grain in the stage shader. It does not move, it is not a grid, and it stops banding in the gradient
- the marketing and landing pages have their own dot and grid backgrounds. I left them out because the ticket is about the auth pages and those files are hash-pinned. Say if you want them gone too.

Review notes:
- Removing `relative isolate` from the form column is the one line worth a second look. The glow behind the form has its own `relative isolate` wrapper, so it should not change, but it is a stacking-context change.
- A new test renders the auth layout and fails if a square texture or any second canvas comes back.
- A Codex review (gpt-6.1-sol, xhigh) found one leftover, the unused pause event, and it is fixed in this commit.

The sign-in page before and after. Before, a faint grid of squares showed behind the form and over the stage:

![Sign-in page before the change, with the square texture](https://github.com/user-attachments/assets/989a89f0-7307-4221-a492-5662f2236cf1)

After, both halves are plain:

![Sign-in page after the change, with no square texture](https://github.com/user-attachments/assets/c4621de9-0a47-4151-9915-a2ae36da7b59)

<!-- engineering-memory:change-description:end -->
