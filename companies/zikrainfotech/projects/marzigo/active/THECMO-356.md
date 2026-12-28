<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-356",
  "title": "Keep a person's Marzigo email up to date when their Google address changes",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-356-google-email-change",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-356",
  "claimId": "44ee3252-4d22-4a81-9be2-058281e4ab30",
  "startedAt": "2026-12-28T17:37:48.1934054+05:00",
  "updatedAt": "2026-12-28T18:43:46.5715288+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "All matches are finished tasks that share keywords only; none changes the stored email of an existing person at Google sign-in (MARZIGO-STAGING-SIGNUP-SUMMIT only added a sign-up domain)",
  "changeRequest": {
    "provider": "github",
    "id": "885",
    "url": "https://github.com/marzigo/marzigo/pull/885",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-356-google-email-change",
    "title": "THECMO-356: Keep a person's email in step with their Google address",
    "updatedAt": "2026-12-28T13:27:12Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-356: Keep a person's Marzigo email up to date when their Google address changes

## Summary
<!-- engineering-memory:summary:start -->
When a person's Google address changes, their Marzigo account now takes the new address at the next Google sign-in, so invites to it work and their alert emails keep coming.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Himesh's address moved from summit-ehr.com to marzigo.com; an invite to the new address was refused with 403 because the account still held the old one.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Google keeps one id per account when its address changes; Better Auth finds the person by that id and never updates user.email, and accept-invitation compares user.email with the invited address.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1410: save the verified Google address through Better Auth's validateUserInfo sign-in hook and swap it in the alert lists in one batch; overrideUserInfoOnSignIn was turned down because it also replaces name and picture and fails when the address is taken.
- The decision file is D1411, not D1410: another open branch (chore/k09-legal-wording) took D1410 first.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. followGoogleEmail in packages/core/src/auth/store.ts, called from the validateUserInfo hook in auth.ts; five new tests in apps/app/test/auth/google-sign-in.test.ts.
2. Review findings fixed: accepting an invite to a business the person is already in is refused with ALREADY_MEMBER,Review findings fixed: invites waiting at the old address move with the person; the user update is guarded against a race; a google_email_followed log line
3. Second review findings fixed (b37f368b1): only live invites move to the new address, and not when that business also invited the new address or the person is already in it. Before, the older of two invites won, and businesses with expired invites could see the new address.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Behavior: Google sign-in for a known account, accepting an invite (web and /api/my-invitations/accept), alert recipient lists, invites waiting at the old address. Files: packages/core/src/auth/store.ts, packages/core/src/auth/auth.ts, apps/app/test/auth/google-sign-in.test.ts, docs/decisions/D1411.md, the progress line and the release note.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- End-to-end script with real createAuth, real core migrations and a fake Google: the invite got 403 before the fix and 200 after; 11 of 11 checks pass,With the membership guard off, the owner became owner,member and lost the wallet owner row; with it on, both hold,Typecheck of core, app and app tests, Biome and docs check pass; the Vitest suite was not run locally (owner rule: CI runs it),One independent read-only review (Opus high): two real findings, both fixed
- CI on b37f368b1: typecheck, lint, build and all tests passed, including nine new ones; Preview passed. The end-to-end script passes 13 of 13 checks; both new checks failed before the fix. Second independent read-only review (Opus high): two findings to fix before merge, both fixed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T17:37:48.1934054+05:00 — Task claimed.
- 2026-12-28T17:37:49.2191741+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T18:05:17.2071575+05:00 — Handoff: committed on fix/thecmo-356-google-email-change, not pushed; waiting for the owner's yes to push and open a draft PR.
- 2026-12-28T18:13:21.9322556+05:00 — Ticket THECMO-356 (bug, high, assigned to Himesh): https://projects.z360.cloud/zikra-infotech/projects/9ed2d056-0047-47ab-8a68-5bacdf98389d/issues/1b31daff-6c0e-4ab5-bb92-34af3edccdab,Pushed and opened as draft PR 885; the owner asked to review it with a sub-agent, fix findings and merge when every check is green
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-356. Decision: D1411.

## Problem
When a person's Google address changes, Marzigo keeps the old one. An invite sent to the new address is then refused with a 403, and nothing in the app can correct the email.

Google keeps one id per account when its address changes. Better Auth finds the person by that id, which is right, but never updates the stored email.

## What changed
- **Google sign-in:** saves the account's new address when Google has verified it and nobody else in Marzigo has it. The person's name and picture stay. A failed save is logged and never blocks the sign-in.
- **Alert lists and waiting invites:** move to the new address in the same database batch. Alert lists name people by email, so changing the email alone would have stopped that person's alerts. An invite stays at the old address when it has expired, when the person is already in that business, or when that business also invited the new address.
- **Accepting an invite:** refused with `ALREADY_MEMBER` when the person is already in the business. Better Auth checks this only when the invite is sent. Without it, an owner whose address changed could get a second membership and lose billing access.

## How to test
- CI runs nine new tests in `apps/app/test/auth/google-sign-in.test.ts`. They cover the new address, waiting and expired invites, a business that invited both addresses, a business the person is already in, alert lists, an unverified address, an address someone else has, and a failed save.
- After the release, a person whose Google address changed signs in with Google again and opens an invite to the new address.

Checked locally: typecheck for core, app and the app tests; Biome on the changed files; a script that runs the real `createAuth` on the real core migrations with a fake Google (the invite returned 403 before the change and 200 after). No test suite was run locally.

## Good to know
- An email link to the old address opens a new, empty account. A new invite to the old address no longer reaches this person.
- A business whose invite is still open sees the new address on its Team page, because the invite moves with the person.
- When another account already has the new address, both accounts stay as they are.
- A later "Change email" button must account for this: the next Google sign-in puts the Google address back.

No screens changed. Follow-ups: the email on the Stripe customer record keeps the old address; an invite to a business the person is already in stays in the switcher until they decline it or it expires; when joining as an owner fails halfway, a retry is refused before it can add the billing access. Spec questions: none.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801055561&installation_model_id=444514&pr_number=885&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F885&variant=show_it_working&signature=639a7c9e3c07ff8d1b4e54571e0765f589511a0c2ea7bd6de46a6e2bb75a0c3b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/885?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
