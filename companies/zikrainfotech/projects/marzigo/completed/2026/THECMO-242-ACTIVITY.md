<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-242-ACTIVITY",
  "title": "Activity shows the real reason a tool failed",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/activity-error-reasons",
  "worktree": "/home/hems/projects/marzigo/.worktrees/activity-error-reasons",
  "claimId": "b6299a4b-4953-4888-9c57-352e3967380c",
  "startedAt": "2026-12-11T20:43:29.9087632+05:00",
  "updatedAt": "2026-12-11T16:36:03Z",
  "completedAt": "2026-12-11T16:36:03Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Stacked on THECMO-242 (PR 708) by the owner's ask; Activity wording for failed steps, separate files from the caps count",
  "changeRequest": {
    "provider": "github",
    "id": "709",
    "url": "https://github.com/marzigo/marzigo/pull/709",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/activity-error-reasons",
    "title": "THECMO-242: Activity shows the real reason a step failed",
    "updatedAt": "2026-12-11T16:36:06Z",
    "mergedAt": "2026-12-11T16:36:03Z",
    "closedAt": "2026-12-11T16:36:03Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-242-ACTIVITY: Activity shows the real reason a tool failed

## Summary
<!-- engineering-memory:summary:start -->
Activity now leads a failed step with its real reason, never blames the AI for a service problem, hides status numbers, and names daily posting limits with their own code.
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
- Biome 13 files; tsc web, app, catalog, adapters, core,vitest web 31+59, app social 111, catalog contracts 1688, adapters posting-limit 11; contracts no drift,Codex gpt-6.2-sol medium review: 5 findings, all fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T20:43:29.9087632+05:00 — Task claimed.
- 2026-12-11T20:43:30.5012186+05:00 — Unplanned: not tied to a project goal
- 2026-12-11T21:35:52.3139478+05:00 — Base moved to main after PR 708 merged; check job green on the head; merging PR 709 with a merge commit on the owners yes.
- 2026-12-11T16:36:03Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #708 (THECMO-242). Merge #708 first; this PR's base then moves to `main`.

## What changed for users

On 2026-12-11 an owner saw this on Activity for a YouTube post Zernio refused: "Your AI asked for too much at once. Try again in a minute. The social accounts service is busy right now. Status 429." The fixed line blamed the AI, the real reason came second, and the status number was noise.

- **The real reason leads.** A failed step shows its own message first. The code's fixed line follows only when it adds an action (sign in, role, add credits, spending cap, top-up, connect again). That row now reads "The social accounts service is busy right now."
- **No status numbers on failed steps.** "(HTTP 403)" and a trailing "Status 429." (any digit count, such as DataForSEO's 40202) are hidden on failed steps only. The usage row and the log keep them (D329). A done step's own text is untouched.
- **New error code `posting_limit`** (429) for an account over its network's daily posting cap, from Zernio's refusal or Marzigo's own count before the yes (D1071). On `social.post`, `social.bulk_post` and `catalog_write`. A calendar that Zernio's cap stopped entirely now says so with the reopen time.
- **Fixed lines that blamed the AI or promised a retry that does not help** now read: "The service was busy. Try again in a few minutes.", "Marzigo could not use this request as it was. Ask your AI to fix it and try again.", "The service could not do this. Nothing was charged. Try again later."
- **Bulk dry run** names its first problem row in owner words ("Row 2: ...").
- **Connect failures** show the real reason on the card and in the sheet, with the Reconnect link kept.
- **Media upload failure** no longer repeats the status in its text.

Decision: D1073.

## How to test

- `cd apps/web && npx vitest run src/lib/activity-words.test.ts src/lib/error-text.test.ts` and the activity page test
- `cd apps/app && npx vitest run test/tools/social.test.ts`
- `cd packages/catalog && npx vitest run test/contracts.test.ts`

Checks run locally: Biome on 13 changed files; `tsc --noEmit` for web, app, catalog, adapters and core; web tests 31 + 59, app social 111, catalog contracts 1,688, adapters posting limit 11; contracts generator: no drift. Review: one read-only Codex review (gpt-6.2-sol, medium) found 5 issues, all fixed. E2E not run locally; no e2e asserts the old texts.

Screenshots: to follow from the Preview.

## Follow-ups

- A calendar where some rows post and others fail keeps the failed rows' reasons off the usage row, so Activity cannot show them.
- Confirm that a post where every network failed shows each network's reason on Activity.
- A message holding a technical word (such as `account_id`) is still hidden in favour of the fixed line.
- Only Zernio's wording was reviewed; other services' messages only lose their status numbers.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/709?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
