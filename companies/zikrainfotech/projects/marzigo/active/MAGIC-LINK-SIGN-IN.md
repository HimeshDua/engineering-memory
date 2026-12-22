<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MAGIC-LINK-SIGN-IN",
  "title": "Replace the email sign-in code with a magic link",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/magic-link-sign-in",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/magic-link-sign-in",
  "claimId": "f9f37e0c-5eed-4d03-a72a-f18deea950ea",
  "startedAt": "2026-12-22T16:29:05.6168959+05:00",
  "updatedAt": "2026-12-22T12:23:47Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Checked open PRs and recent branches: 537 changes only auth/org-scope.ts, 599 only connect links; none changes the email code flow. Historical records are merged work.",
  "changeRequest": {
    "provider": "github",
    "id": "835",
    "url": "https://github.com/marzigo/marzigo/pull/835",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/magic-link-sign-in",
    "title": "Sign in with an emailed link in place of a 6 digit code",
    "updatedAt": "2026-12-22T12:23:47Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MAGIC-LINK-SIGN-IN: Replace the email sign-in code with a magic link

## Summary
<!-- engineering-memory:summary:start -->
People sign in to Marzigo by opening an emailed link, with no 6 digit code to copy.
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
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T16:29:05.6168959+05:00 — Task claimed.
- 2026-12-22T16:29:06.6597948+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T16:58:19.5674766+05:00 — Built and committed locally: emailed sign-in link replaces the 6 digit code (D1332).,Independent review found no way to sign in as another person; all six findings fixed with tests.,Checks: sign-in e2e 15 pass, sign-in server tests 100 pass, web sign-in tests 73 pass, typecheck and Biome clean.
- 2026-12-22T17:24:00.7655493+05:00 — Full app, core and web unit suites pass; sign-in e2e files pass locally; draft PR 835 opened.,Before release: check Amazon SES click tracking is off, open a staging link from Gmail and Outlook, get the owner OK on phone sign-in.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Email sign-in now sends a link. A person enters their email, opens the link and is signed in, with no code to type. Google sign-in stays as it is.

## What changed

- The sign-in page has an "Email me a link" button. The code step and the code email are gone.
- The link opens `/app/sign-in/link`.
  - The browser that asked for it signs in at once.
  - Any other browser or phone shows one "Sign in to Marzigo" button first.
  - A used or expired link says so and offers "Get a new link".
- After sign-in, people land where they were going: an app page, a team invite or an AI app's consent page.
- A link works once, for 10 minutes. The database keeps only its hash.
- The privacy page, runbooks, test helpers and connector scripts now use the link too.

## How the link stays safe

- The token sits after the `#`, which a browser never sends. Only `POST /api/sign-in/link` from our own pages can use it. A mail scanner that opens the link does not use it up.
- Better Auth's own GET route for the link is closed, because the first open would use the link.
- The return address can only be a path on our own site.
- A request that carries a name is refused, so nobody can name another person's new account.
- The Turnstile check stays. The limits stay at 5 an hour per email and 20 per IP address. The daily limit on wrong codes is gone with the codes.

Decision: D1332. No migration.

## Screenshots

| Link sent | Opened in another browser | Same, dark | Used or expired |
|---|---|---|---|
| ![Check your email](https://github.com/marzigo/marzigo/blob/feat/magic-link-sign-in/docs/screenshots/sign-in-link/sent-375-light.png?raw=true) | ![Finish signing in](https://github.com/marzigo/marzigo/blob/feat/magic-link-sign-in/docs/screenshots/sign-in-link/confirm-375-light.png?raw=true) | ![Finish signing in, dark](https://github.com/marzigo/marzigo/blob/feat/magic-link-sign-in/docs/screenshots/sign-in-link/confirm-375-dark.png?raw=true) | ![This link no longer works](https://github.com/marzigo/marzigo/blob/feat/magic-link-sign-in/docs/screenshots/sign-in-link/used-375-light.png?raw=true) |

## How to test

1. Open `/app/sign-in`, enter your email and open the link in the same browser. You are signed in at once.
2. Ask for another link and open it in a private window. It waits for one click.
3. Open that link again in a third browser and press the button. It says the link no longer works.
4. Start sign-in from an AI app's consent page. The link returns you there.

## Checks

- Full unit tests pass for `apps/app` (5,015, 22 skipped), `packages/core` (4,164) and `apps/web` (904).
- Browser tests pass locally: `sign-in-link`, `auth`, `invited-signup`, `mail-rejection`, `logo`, `meta-ad-source` and `file-view`.
- Typecheck passes for `packages/core`, `apps/app`, `apps/web` and `tests`. Biome reports no errors.
- The new screens fit 375 px in light and dark with no serious axe issue.
- A separate security review found no way to sign in as another person. Its six findings are fixed, with tests for the code changes.

## Before the release

- [ ] Check that Amazon SES click tracking is off. It rewrites links, and this has not been checked.
- [ ] Open a staging link from Gmail and from Outlook. Outlook's Safe Links may change the address, and this has not been tested.

## Spec question

A link opened on a phone signs in the phone, never the computer that asked. The old code could be read on one device and typed on another. Is it fine to start with the link only?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800534227&installation_model_id=444514&pr_number=835&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F835&variant=show_it_working&signature=dec1ab0c5de708633340a58ded6091f090bfa602781aaa356cb8f11acd8deefe"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/835?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
