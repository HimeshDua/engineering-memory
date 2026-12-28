<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-356",
  "title": "Keep a person's Marzigo email up to date when their Google address changes",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-356-google-email-change",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-356",
  "claimId": "44ee3252-4d22-4a81-9be2-058281e4ab30",
  "startedAt": "2026-12-28T17:37:48.1934054+05:00",
  "updatedAt": "2026-12-28T18:05:17.2071575+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "All matches are finished tasks that share keywords only; none changes the stored email of an existing person at Google sign-in (MARZIGO-STAGING-SIGNUP-SUMMIT only added a sign-up domain)",
  "changeRequest": null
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
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. followGoogleEmail in packages/core/src/auth/store.ts, called from the validateUserInfo hook in auth.ts; five new tests in apps/app/test/auth/google-sign-in.test.ts.
2. Review findings fixed: accepting an invite to a business the person is already in is refused with ALREADY_MEMBER,Review findings fixed: invites waiting at the old address move with the person; the user update is guarded against a race; a google_email_followed log line
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- End-to-end script with real createAuth, real core migrations and a fake Google: the invite got 403 before the fix and 200 after; 11 of 11 checks pass,With the membership guard off, the owner became owner,member and lost the wallet owner row; with it on, both hold,Typecheck of core, app and app tests, Biome and docs check pass; the Vitest suite was not run locally (owner rule: CI runs it),One independent read-only review (Opus high): two real findings, both fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T17:37:48.1934054+05:00 — Task claimed.
- 2026-12-28T17:37:49.2191741+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T18:05:17.2071575+05:00 — Handoff: committed on fix/thecmo-356-google-email-change, not pushed; waiting for the owner's yes to push and open a draft PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
