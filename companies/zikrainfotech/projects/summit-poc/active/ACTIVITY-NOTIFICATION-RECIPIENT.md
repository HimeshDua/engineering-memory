<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "ACTIVITY-NOTIFICATION-RECIPIENT",
  "title": "Show the recipient on intake Activity notification entries",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/activity-notification-recipient",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/activity-notification-recipient",
  "claimId": "6eb637ca-dd00-4155-8740-cf4b32d3dfa5",
  "startedAt": "2026-10-19T17:37:07.5949902+05:00",
  "updatedAt": "2026-10-19T13:51:39Z",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Stage review: patient and clinic completion emails look duplicated; UI-only label change",
  "changeRequest": {
    "provider": "github",
    "id": "149",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/149",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/activity-notification-recipient",
    "title": "fix(intakes): name the recipient on Activity notification entries",
    "updatedAt": "2026-10-19T13:51:39Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ACTIVITY-NOTIFICATION-RECIPIENT: Show the recipient on intake Activity notification entries

## Summary
<!-- engineering-memory:summary:start -->
Intake Activity now shows who each notification went to, so patient and clinic completion emails no longer look like a duplicate send.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Intake Activity tab showed two identical 'Completion confirmation - Email' entries, which looked like a double send.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Completion sends one email to the patient and one to the clinic (convex/model/notifications/intake/completion.ts), both logged as type completion; Activity showed no recipient.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- UI-only fix: show the recipient; no backend or schema change.
- No new exposure: roles that open this page already see patient email and phone via patients.get.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. describeNotificationDetail helper names the recipient and formats SMS numbers.
2. 2. Intake detail page Activity tab uses it.
3. Channel typed as email/sms/fax with a label map; fax rows no longer read 'SMS'. Commit faddd821.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Staff intake detail page, Activity tab.
- src/lib/intake/notification-activity.ts, its test, src/app/(dashboard)/dashboard/[orgSlug]/intakes/[sessionId]/page.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Helper tests pass; Biome and typecheck pass.
- Codex gpt-6.1-sol review: no findings.
- Not checked in a browser.
- External AI review: SMS label for fax - fixed (schema channel includes fax). Rejected relative convex import: @/ alias maps only to src, and answer-rules.ts uses the same import. 3 tests + typecheck pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:37:07.5949902+05:00 — Task claimed.
- 2026-10-19T17:45:36.0547667+05:00 — Root cause: completion sends patient + clinic emails (convex/model/notifications/intake/completion.ts), both type completion; Activity showed no recipient. Not a double send.,Added describeNotificationDetail helper (src/lib/intake/notification-activity.ts) used by intake page Activity tab. Commit bf5dc937.,Checks: helper tests pass; biome; typecheck pass. Browser check not done (no local dev server run; not on staging yet).
- 2026-10-19T17:46:18.6260765+05:00 — Codex Sol review bf5dc937: no findings; roles with intake.read already see patient email/phone via patients.get.
- 2026-10-19T18:31:48.4237753+05:00 — Handoff: PR 149 open into dev, awaiting review.
- 2026-10-19T18:31:48.9485880+05:00 — Pending: after screenshot of the Activity tab once on staging.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Found on staging: the intake Activity tab showed two identical "Completion confirmation – Email" entries. It is not a double send. A completion emails the patient and the clinic, but Activity never showed the recipient.

## Changes

| # | Fix | Where |
|---|---|---|
| 1 | Notification lines name the recipient, for example "Email to front-desk@clinic.example" or "SMS to (214) 555-0110" | `src/lib/intake/notification-activity.ts`, intake detail `page.tsx` |
| 2 | Tests for email, SMS formatting and a missing recipient | `src/lib/intake/notification-activity.test.ts` |

## Notes for review

- UI only. The query already returned the recipient fields.
- No new exposure: every role that can open this page already sees the patient's email and phone.
- Checks: helper tests, Biome, typecheck. Independent Codex review: no findings. Not checked in a browser yet; it needs a running app or staging.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/149?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795006622&installation_model_id=432349&pr_number=149&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F149&signature=14c24ac881114846e004fb2bedbd346fb871b148ac3ad19df0afdd039a2da9c8"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
