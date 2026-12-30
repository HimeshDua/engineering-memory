<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-365",
  "title": "Sign out all other devices button",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-365-sign-out-others",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-365",
  "claimId": "e85884a0-5e2b-4f1f-a908-c231cc3dbdd3",
  "startedAt": "2026-12-30T17:14:30.7910723+05:00",
  "updatedAt": "2026-12-30T12:53:09Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished records that share broad words. THECMO-364 is AI app connections; this is website browser sessions.",
  "changeRequest": {
    "provider": "github",
    "id": "925",
    "url": "https://github.com/marzigo/marzigo/pull/925",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-365-sign-out-others",
    "title": "THECMO-365: sign out all other devices from Your profile",
    "updatedAt": "2026-12-30T12:53:09Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-365: Sign out all other devices button

## Summary
<!-- engineering-memory:summary:start -->
People can now sign a lost or stolen laptop out of the Marzigo website from another device, with one button in Your profile.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A person whose laptop was lost or stolen had no way to sign it out of the Marzigo website from another device.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Sami decided to add the button (point 8 of the 12 product fixes, 28 December 2026). Himesh owns the ticket and approved the plan on 30 December 2026.,D1454: one delete of our own ends all other website sessions, in place of the sign-in library call. No confirm box, no device list, and AI apps and API keys stay connected.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Settings, Your profile has a "Sign out all other devices" button. It ends every other website session of the person in one step and keeps the current one.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Settings, Your profile: a new Other devices card with the button, the note about AI apps and the result.,POST /api/sessions/end-others in cmo-app, endOtherSessions in packages/core/src/auth/sessions.ts. auth.ts is unchanged.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent read-only security review on 30 December 2026: nobody else can be signed out and an ended session cannot come back. Its three findings (a false all-clear when two browsers click at once, an e2e race with the spinner, one wording slip) are fixed, with a race test.,No tests, typecheck or lint have run yet: they run in GitHub CI after the first push.
- Second independent review (Opus, extra high) on 30 December 2026: no fault in the feature. It found that the new route was missing from the API route list test; fixed.
- Every check passed on commit 0203ea8d4 on 30 December 2026: typecheck, lint, tests and build, Preview, MCP Inspector, and e2e (140 passed, 12 skipped; the new sign-out test ran and passed on the Preview). This replaces the earlier note that nothing had run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T17:14:30.7910723+05:00 — Task claimed.
- 2026-12-30T17:14:34.3077332+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T17:18:47.5053962+05:00 — Code, tests, decision, progress entry and release note committed locally. An independent security review is running. Not pushed: Himesh gives the go-ahead first. Before and after screenshots are owed.
- 2026-12-30T17:36:12.3364704+05:00 — PR 925 is open as a draft. Himesh asked, through the parent session, to make it merge ready. It merges before THECMO-362. Nobody has said yes to the merge yet.,Owed: the before screenshot and one after screenshot of Settings, Your profile.
- 2026-12-30T17:54:03.1295293+05:00 — PR 925 is merge ready at 0203ea8d4. It waits for the merge yes from Himesh, and merges before THECMO-362.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Settings, Your profile has a new card, "Other devices". One button signs the person out of the Marzigo website on every other browser. This browser stays signed in. AI apps such as Claude and ChatGPT stay connected, and the card says so with a link to the page that disconnects them.

Sami decided this (point 8 of the 12 product fixes, 28 December 2026).

- New route `POST /api/sessions/end-others`. It takes no input: the person and the session to keep come from the session cookie.
- One delete in `packages/core/src/auth/sessions.ts`. `auth.ts` is unchanged.
- D1454 says why this does not use Better Auth's own call: that one lists 100 sessions at most, old ones included, so it can miss a browser that is still signed in.

## How to test

1. Sign in with the same email in two browsers.
2. In the first, open Settings, Your profile, and choose "Sign out all other devices".
3. Reload the second browser: it asks you to sign in. Reload the first: it still works.

Tests: two sessions, another person's session, AI app and API key still working, more than 100 old sessions, signed out, another website's request, and an e2e test at 375 px by keyboard in light and dark.

## Known limits

- A page already open on the other device stays on its screen until its next request.
- Someone who can open the person's email or Google account on that device can sign in again.

## Screenshots

Before: to add. After: to add.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801225432&installation_model_id=444514&pr_number=925&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F925&variant=show_it_working&signature=c00d94912cc3818467872df3e5fd05b717a66f176349b7ffa8406c777151a0a1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/925?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
