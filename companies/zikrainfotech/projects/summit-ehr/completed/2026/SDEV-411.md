<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-411",
  "title": "Login page UI redesign",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-411-signin-redesign",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-411-signin",
  "claimId": "3d4cc55e-3b41-4582-8658-8be17b3fe28b",
  "startedAt": "2026-10-20T18:09:37.8421373+05:00",
  "updatedAt": "2026-12-29T22:26:41.9135851+05:00",
  "completedAt": "2026-10-21T15:29:01.2419059+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 182/359/376/378/379 touch deps, PR video and fax; none touch the auth pages. Old auth branches are merged history.",
  "changeRequest": {
    "provider": "github",
    "id": "393",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/393",
    "state": "closed",
    "isDraft": true,
    "sourceBranch": "feat/sdev-411-signin-redesign",
    "title": "[Umbrella — do not merge] SDEV-411: Redesign the staff sign-in pages",
    "updatedAt": "2026-11-18T17:34:04Z",
    "mergedAt": null,
    "closedAt": "2026-11-18T17:34:04Z"
  }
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
- PR 393 is now a draft umbrella (do not merge). Proposed split, stacked: 1 privacy page (dev), 2 auth stage + layout + tokens + images (on 1), 3 form parts + signin/forgot/reset pages + tests (on 2); awaiting user go.
- Code step start follows Medplum mfaMethods: email-only users open on the emailed code, which the server already sent (same as Medplum SignInForm), so the resend wait starts at once.
- Shared resend-cooldown hook and 6-digit code check (now in auth, patient intake and booking) left out of PR 397 so the auth PR stays reviewable; do it as a separate PR on dev.
- Kept maskEmail, CodeInput, AuthAlert and the 8-character rule: no reusable equivalent exists. errorWiring is private to patient-lookup-fields and does not merge aria-describedby, so it cannot replace AuthInput wiring.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. PR 397 review (a0e8e66): email-only users start on the emailed code; the switch to an authenticator app is hidden when the user has none.
2. 2. PR 397 review (a0e8e66): after switching to the app, "Use the code I emailed" returns to the fresh code without a new send, instead of a disabled link with no countdown.
3. 3. PR 397 review (a0e8e66): signed-in chip uses shared lib/initials.ts; local copy removed; an address with no letters shows "?" not a blank circle.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Staff sign-in, forgot-password, reset-password and invite pages (AuthLayout, AuthStage, shared auth form parts); new /privacy marketing page; Summi mascot behaviour.
- PR 397 fixes: signin/_components/verification-form.tsx (firstCodeMethod, single switchTo), signin/page.tsx, auth __tests__/fixtures/signin-views.tsx (2 new cases).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Auth, ui-policy, mira, ui-shell, ui-foundation and signin-copy tests pass (55); web tsc, biome and stylelint clean on edited files; user approved the live look on :3004; curl 200 on /signin, /forgot-password, /privacy at :3005. Invite flow and phone long press not browser-tested.
- PR 397 fixes: Biome on 3 edited files and web tsc clean; auth-experience, validation-announcements, signin-views fixture and signin-copy tests 23 pass. No browser check; the "Use the code I emailed" click has no test (live 30s timer). No cross-family review (small review fix).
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
- 2026-10-20T21:56:24.1729540+05:00 — PR 393 opened against dev (9 commits, merges cleanly); privacy page and mascot no-select added; legal review of privacy copy pending.
- 2026-10-20T22:04:05.7964555+05:00 — Split built in .worktrees/sdev-411-split off dev 2d648486e: privacy-page 3a4fa2cae (3 files), auth-stage 2938a64f5 (8), auth-forms 7c66dbd8f (15); each branch checked alone; tip tree equals umbrella plus dev. Not pushed.
- 2026-10-20T22:11:08.5483735+05:00 — Split PRs opened: 395 privacy (dev), 396 auth stage (on 395), 397 auth forms (on 396); umbrella 393 lists them, stays draft. No verification sections, per user.
- 2026-10-20T23:06:50.1079784+05:00 — Status 2026-10-20: split PRs 395, 396, 397 open, umbrella 393 draft; none merged. Legal review of privacy copy still pending. Waiting for review.
- 2026-10-20T23:09:46.4123458+05:00 — Ready for review (2026-10-20): PRs 395-397 reviewed and simplified, pushed, tests pass. Merge order 395, 396, 397. PR 395 privacy copy still needs legal review before merge; umbrella 393 stays draft.
- 2026-10-21T14:35:40.9976717+05:00 — Task resumed.
- 2026-10-21T14:42:38.5740079+05:00 — PR 397 review fixes (a0e8e66): email-only users start on the emailed code; switch back to a fresh emailed code without resending; shared initials() replaces the local copy
- 2026-10-21T14:42:48.5897081+05:00 — Follow-up idea: one shared resend-cooldown hook and 6-digit check across auth, patient intake and booking (outside PR 397 scope)
- 2026-10-21T14:47:11.7694405+05:00 — Replied on all 3 of Abdullah review threads on PR 397 and pushed a0e8e66; PR 397 awaits re-review. Merge order unchanged: 395, 396, 397. Record stays bound to sdev-411-signin; fixes were made in the pr397-validation worktree.
- 2026-10-21T14:54:33.6539207+05:00 — Status: needs review. PRs 395, 396 and 397 are open and wait for review (397 waits for re-review of the a0e8e66 fixes); umbrella 393 stays draft.
- 2026-10-21T15:28:51.2262231+05:00 — Done: split PRs 395, 396 and 397 merged into dev (397 on 2026-10-21, includes review fix a0e8e66). Umbrella 393 stays open as draft for whole-diff review, never merged.
- 2026-10-21T15:29:01.2419059+05:00 — Task closed as completed: Split PRs 395-397 merged into dev; umbrella 393 kept as draft review PR
- 2026-12-29T22:26:41.9135851+05:00 — Change request state refreshed: draft to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Umbrella review only — do not merge

Review and merge the split PRs in this order:

1. [#395 — Marketing privacy page](https://github.com/Summit-EHR/summit-ehr/pull/395)
2. [#396 — Two-column auth layout with the Summi brand stage](https://github.com/Summit-EHR/summit-ehr/pull/396)
3. [#397 — Redesigned sign-in, reset and invite forms](https://github.com/Summit-EHR/summit-ehr/pull/397)

Use **regular merge commits for steps 1 and 2**, because each later PR depends on the one before. Only step 3 may be squashed. Keep this umbrella open for whole-diff reference. Nothing has been merged.

---

## Summary

Fixes SDEV-411 by redesigning the staff sign-in pages so they read as part of Summit, not a bare form. Sign-in, forgot password and reset password (including invites) now share one two-column layout. The form sits on the left. On the right, an animated stage shows Summi, the mascot, whose eyes follow the pointer or the caret, close while a hidden password is typed, smile on sign-in and shake on a failed attempt.

Medplum login, MFA, email code, profile selection, reset request and `auth/setpassword` calls are unchanged.

Also adds the public `/privacy` page that the auth footer, the cookie banner and the sitemap already link to.

## Implementation

- **Layout and stage:** `AuthLayout` holds the shell. `AuthStage` draws a WebGL field whose colours come from new `--auth-*` tokens in `globals.css`, so there are no colour literals in code. It falls back to a CSS gradient without WebGL. The stage pauses after 8 idle seconds, has a pause toggle and honours reduced motion. Below `lg` it is hidden and a small Summi sits by the logo.
- **Shared form parts:** `AuthButton` owns the busy contract (spinner, `aria-busy`, visible label). `AuthInput` takes an `error` prop and wires its description. `EmailInput` and `emailProblem` replace two copies of the email field and its check. `PasswordInput` (show/hide toggle, Caps Lock hint) is built on `AuthInput`. `CodeInput` is one real input over six slots, so paste, one-time-code autofill and screen readers work. `useResendCooldown` drives the 30-second resend waits.
- **Focus and errors:** each new step moves focus to its first field, or else to its heading. A rejected password is selected for retyping. A rejected code is cleared and refocused, and is announced once. The reset page's 8-character rule turns red rather than repeating itself as an error, and a failed reset offers a new link.
- **Reset exit:** the done view leaves by a full page load, so a session the reset cleared cannot skip sign-in.
- **Privacy page:** built only from existing marketing primitives. No hash-pinned marketing file is edited.

## Review notes

- The privacy copy is a draft that states only what the code does today. It needs legal review, and a contact address, before it is relied on.
- The 8-character minimum is taken from Medplum's `setpassword` rule and has not been checked against a live server.
- Workspace rows show the profile name only, because the login response carries no clinic data.

## Verification

Passed:

- `bun test apps/web/src/components/auth tests/stack/signin-copy.test.ts tests/stack/ui-foundation.test.ts tests/stack/mira-migration.test.ts tests/stack/ui-shell.test.ts tests/stack/ui-policy.test.ts tests/stack/password-reset-route.test.ts`: 55 tests.
- `bun test tests/stack/ui-policy.test.ts tests/stack/landing-migration.test.ts` after the privacy page: 20 tests.
- `tsc --noEmit -p apps/web`, `biome check --diagnostic-level=error` on the changed auth files, `bun run lint:css`, and `git diff origin/dev...HEAD --check`.
- Two independent read-only reviews. The first found 3 issues (a reset exit that could skip sign-in, focus lost after "Not you?", WebGL objects never freed) and the second found 1 (a code error announced twice). All are fixed.
- `/signin`, `/forgot-password` and `/privacy` were served from a branch web container and checked with curl. The page was also reviewed by eye in a browser.

Not run: the full test suite, a production build, Playwright e2e, and a real sign-in through the branch container. The merge-tree check against `dev` was clean when the PR opened.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/393?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795107369&installation_model_id=432349&pr_number=393&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F393&signature=ad4afca24ebee9c86ee55f851d696c36db251c46bca7db3e8bdfcd2320481c24"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
