<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SCHEDULING-REFUSAL-REASONS",
  "title": "Show why a scheduling read was refused",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/scheduling-refusal-reasons",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/scheduling-refusal-reasons",
  "claimId": "b80e23fa-ccbd-423d-81d3-bca5a05c4608",
  "startedAt": "2026-11-04T22:31:05.1197922+05:00",
  "updatedAt": "2026-11-04T22:35:18.6417218+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: no open PR edits these error-message files, and this changes only refusal wording",
  "changeRequest": {
    "provider": "github",
    "id": "600",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/600",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/scheduling-refusal-reasons",
    "title": "fix(scheduling): say why a refused times search was refused",
    "updatedAt": "2026-11-04T17:34:37Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SCHEDULING-REFUSAL-REASONS: Show why a scheduling read was refused

## Summary
<!-- engineering-memory:summary:start -->
Staff now see why a times search was refused, including when someone is no longer a provider in the clinic, instead of one generic line.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The booking dialog showed a generic refusal for every unlisted 409 on a times search, so staff could not tell why open times failed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
schedulingMessage dropped the API userMessage on reads. The trigger was make seed resetting the seeded support-staff account while its provider role and schedule stayed, so the dialog offered someone the API refused.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Correction to the claim overlap reason: open PRs do touch nearby files. #578 rewrites the provider check next to the API wording change and edits both test files, #596 edits an unrelated part of booking-shared.ts. transport.ts is untouched by both.
- Kept the catalog filter out of scope: the request was wording, and hiding non-providers is a behaviour change.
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
- Ran foundation.test.ts (17 pass) and booking-access.test.ts (4 pass), both failing first. tsc clean for apps/api and apps/web. biome lint and format clean on the 4 files. biome check reports an existing import-order error in booking-shared.ts, not touched here. No browser check, no independent review.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-04T22:31:05.1197922+05:00 — Task claimed.
- 2026-11-04T22:35:08.1968176+05:00 — Opened PR 600 against dev. My change adds a conflict to PR 578 in booking-shared.ts and booking-access.test.ts.
- 2026-11-04T22:35:18.6417218+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\scheduling-refusal-reasons-before.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
When a times search was refused, the booking dialog showed one generic line: "Open times can't be shown for this choice." Staff couldn't tell why, even when the API had written the reason for them. A provider who is missing hours, or who has an unaccepted invite, got that same line.

Now staff see the reason. When someone is no longer a provider in the clinic, the dialog says so and points to Team and roles.

## What changed

- `schedulingMessage` shows `userMessage` on a refused read, and keeps the generic line when the API sent none. This applies to the times search and to other scheduling reads.
- `providerMembership` gives staff a specific message when the person's role in the clinic isn't provider.

## Review notes

- Patients see no new wording. The public booking client doesn't pass `userMessage`, and the API still sends patients the neutral "can't be booked right now" line. This follows the staff and patient split the invite check already uses.
- Writes are unchanged. They already show the API's words.
- The dialog can still offer someone whose role changed, because the staff catalog lists every provider role without checking person type. That is a separate behaviour change, so it is not in this PR.
- The Retry link still appears beside a refusal. It helps once an admin has fixed the role, so I left it.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796405677&installation_model_id=432349&pr_number=600&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F600&signature=39f3f55f3ad930f5bb0d02520bc67ff860c887ca30d7e06fcc230621765d1b18"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/600?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
