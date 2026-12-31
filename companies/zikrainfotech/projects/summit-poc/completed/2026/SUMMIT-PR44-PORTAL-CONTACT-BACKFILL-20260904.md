<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-PR44-PORTAL-CONTACT-BACKFILL-20260904",
  "title": "Resolve portal preference contact backfill feedback",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "memory/pr44-contact-backfill",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\memory-pr44-contact-backfill",
  "claimId": "57577d4f-94ec-456c-a016-712de2d4c5de",
  "startedAt": "2026-09-04T14:17:26.9497921+05:00",
  "updatedAt": "2026-12-31T23:30:25.0617483+05:00",
  "completedAt": "2026-09-04T14:21:04.4025220+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Coordination record for an existing stacked PR review fix. Actual edits remain isolated to review-stack-06-portal-preferences; later branches are read-only inspection targets.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-PR44-PORTAL-CONTACT-BACKFILL-20260904: Resolve portal preference contact backfill feedback

## Summary
<!-- engineering-memory:summary:start -->
A patient who signs in by email and later confirms a phone number, or the other way round, can now choose notifications on both.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 44 notification preferences exposed Email and SMS, but an account created by one login channel did not store the alternate contact after that alternate channel completed OTP verification, leaving the alternate preference permanently unavailable on the original account.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Alternate-channel lookup did not reuse the single active portal account already linked to the same patient, so SMS-after-email created a second account. Existing-account patches also omitted the OTP-proven candidate contact.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- PR 44 now targets dev because PRs 4 and 5 merged; locally rebase branch 06 onto origin/dev before fixing feedback.
- Reuse an existing account only when exactly one active, relationship-compatible account is linked to the matched patients. Refuse ambiguous reuse, and copy only the login candidate contact proven by the current OTP path.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added linked-account resolution in ensurePortalAccountForLogin and backfilled the proven email or phone on reuse without overwriting the other contact.
2. Added a regression covering email-first account, successful SMS OTP, single-account preservation, phone verification stamping, and successful SMS preference selection.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Changed only convex/model/patients/portal/accounts.ts and notificationPreference.test.ts on local review-stack-06-portal-preferences. Later stack branches remain untouched and will need rebasing after this branch is eventually updated remotely.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Observed the new regression fail before implementation because two portal accounts existed. After the fix, 31 targeted tests across notificationPreference, accounts, and portalAuth passed with 91 expectations; scoped Biome and git diff --check passed.
- Range-diff confirmed the two original PR 44 commits were preserved exactly through the rebase. Inspection of branches 07 through 13 found no downstream implementation of this fix.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-04T14:17:26.9497921+05:00 — Task claimed.
- 2026-09-04T14:21:04.4025220+05:00 — Task closed as completed: PR 44 feedback resolved and verified locally; no commit or push requested.
- 2026-12-31T23:30:25.0617483+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
