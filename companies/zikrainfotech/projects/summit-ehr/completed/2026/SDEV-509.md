<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-509",
  "title": "Reset Password Rerenders and hide screens.",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-482-reset-link",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-482-reset-link",
  "claimId": "58398f88-1622-428c-91e6-27976325b6f7",
  "startedAt": "2026-11-04T18:08:41.5224203+05:00",
  "updatedAt": "2026-11-04T13:48:19Z",
  "completedAt": "2026-11-04T13:48:19Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Small bug fix on dev for the reset page load; the only open PR touching this page is umbrella 393, which is never merged.",
  "changeRequest": {
    "provider": "github",
    "id": "587",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/587",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-482-reset-link",
    "title": "SDEV-509: Keep the reset password screen when a link opens",
    "updatedAt": "2026-11-04T13:48:22Z",
    "mergedAt": "2026-11-04T13:48:19Z",
    "closedAt": "2026-11-04T13:48:20Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-509: Reset Password Rerenders and hide screens.

## Summary
<!-- engineering-memory:summary:start -->
Invite and reset links now keep the reset password screen open instead of showing the link as expired.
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
- 2026-11-04T18:08:41.5224203+05:00 — Task claimed.
- 2026-11-04T18:11:13.9396199+05:00 — PR 587 opened against dev with one commit, cherry-picked from the SDEV-482 branch. Biome, web typecheck and reset-password-link tests passed on this branch; no browser check. Codex Sol medium reviewed the same diff on SDEV-482 with no findings.
- 2026-11-04T18:11:20.1442801+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-509-before.png
- 2026-11-04T18:11:25.7829022+05:00 — Two screenshots archived and linked to this task. The Mailpit shot holds an invite secret and an email, so it is marked sensitive.
- 2026-11-04T13:48:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Opening an invite or reset link could land on "This link is incomplete or has expired", even though the link was good.

**Cause.** On load, the reset password page read the `id` and `secret` from the link's hash, then wiped the hash from the address bar. The page then loaded a second time, found no hash, and showed the expired message. Local web logs show two GETs for one click.

**Fix.** The page leaves the address alone on load, so every load reads the same link. The hash is cleared only after the password is set.

**Review notes**
- The clearing call passes `window.history.state` through. Next treats a history entry without its own state as foreign and reloads the page, so this keeps the success screen in place.
- The exact event behind the second load is not pinned down. The fix does not depend on it, because a repeat load now reads the same link.
- Trade-off: the secret stays in the address bar and browser history until the password is set. It is single-use, so it stops working after that.
- `reset-password-link.test.tsx` is new. It covers opening the link, a second load, a good save and a refused one.

Ticket: SDEV-509

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796389819&installation_model_id=432349&pr_number=587&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F587&signature=452d694ca7eb5a07d108629c1abeb2e5f02756ef0e781b890a83c2c3171d6244"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/587?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
