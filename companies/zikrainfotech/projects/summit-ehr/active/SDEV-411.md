<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-411",
  "title": "Login page UI redesign",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-411-signin-redesign",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-411-signin",
  "claimId": "3d4cc55e-3b41-4582-8658-8be17b3fe28b",
  "startedAt": "2026-10-20T18:09:37.8421373+05:00",
  "updatedAt": "2026-10-20T20:56:42.4400233+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 182/359/376/378/379 touch deps, PR video and fax; none touch the auth pages. Old auth branches are merged history.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-411: Login page UI redesign

## Summary
<!-- engineering-memory:summary:start -->
Staff sign-in, password reset and invite pages now share one Summit two-column design with the Summi mascot stage, clearer errors and a 6-digit code field.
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
- Staff sign-in, forgot-password, reset-password and invite pages (AuthLayout, AuthStage, shared auth form parts); new /privacy marketing page; Summi mascot behaviour.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Auth, ui-policy, mira, ui-shell, ui-foundation and signin-copy tests pass (55); web tsc, biome and stylelint clean on edited files; user approved the live look on :3004; curl 200 on /signin, /forgot-password, /privacy at :3005. Invite flow and phone long press not browser-tested.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-20T18:09:37.8421373+05:00 — Task claimed.
- 2026-10-20T18:25:08.1565865+05:00 — Built the approved artifact (ER2sCbqmLhzFrpGr9vkqX1) into AuthLayout + AuthStage (WebGL stage reads --auth-stage-* tokens; mascot eyes follow caret).
- 2026-10-20T18:25:11.5510703+05:00 — New auth parts: AuthInput, CodeInput (one real input over 6 slots), AuthAlert, use-cooldown; signin, forgot-password and reset-password rewritten, Medplum calls unchanged.
- 2026-10-20T18:25:15.3994774+05:00 — Decisions: dropped audit-log claim (unverified); workspace rows show profile.display (login has no clinic data); 8-char rule assumed from Medplum setpassword, not verified.
- 2026-10-20T18:25:19.1783551+05:00 — Checks: auth + ui-policy/mira/ui-shell/ui-foundation/signin-copy tests 55 pass; web tsc clean; biome check + stylelint clean on edited files.
- 2026-10-20T18:29:14.7567667+05:00 — Codex review (gpt-6-astra/high) found 3 real issues, all fixed: reset exit now a full page load, Not-you focus via autoFocus after the view swap, WebGL objects disposed.
- 2026-10-20T18:29:20.3056565+05:00 — Committed e932ac028 on feat/sdev-411-signin-redesign; not pushed, no PR yet; before/after screenshots and browser check still owed.
- 2026-10-20T18:51:15.3799053+05:00 — Self-review refactor committed: shared AuthButton/AuthInput/EmailInput/cooldown, step focus, retry focus; Codex sol/medium found 1 real issue (double code-error announcement), fixed; checks 55 pass, tsc + biome clean.
- 2026-10-20T19:19:55.0292457+05:00 — User approved the live look on :3004 after footer trim, pill removal, 14px labels, chip grid and quieter forgot link; 5 commits, not pushed.
- 2026-10-20T19:20:50.9452476+05:00 — Quick self-review fixed privacy link underline and a lost comment; 6 commits pushed to origin/feat/sdev-411-signin-redesign (0 behind dev); no PR yet.
- 2026-10-20T20:56:09.7601245+05:00 — Added a marketing privacy page (5ae7b8fae) built only from existing marketing parts, since the auth footer and cookie banner linked to a page that did not exist; no marketing files edited, so the hash-pinned tests are untouched.
- 2026-10-20T20:56:12.1385566+05:00 — Reset-request page calmer with the sign-in link below the form (944be49a6); Summi mascot can no longer be selected, dragged or long-pressed (c55b87ea2). Checks: tsc and biome clean, 25 auth and colour-policy tests pass; curl shows the images not draggable. Long press on a phone not tried.
- 2026-10-20T20:56:14.7511304+05:00 — Branch has 2 local commits not pushed (privacy page, mascot). Web rebuilt on :3005 (proxies :4314/:8107) for review; :3000 untouched. No PR yet; before/after screenshots owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
