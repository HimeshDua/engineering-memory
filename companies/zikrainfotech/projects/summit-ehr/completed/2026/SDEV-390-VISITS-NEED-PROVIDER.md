<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-390-VISITS-NEED-PROVIDER",
  "title": "SDEV-390 schedule lists visits that need a new provider",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-390-visits-need-provider",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-390-visits-need-provider",
  "claimId": "fc7dda67-98d6-4d13-861d-331550351a02",
  "startedAt": "2026-10-16T20:07:57.5812547+05:00",
  "updatedAt": "2026-10-19T12:13:11Z",
  "completedAt": "2026-10-19T12:13:11Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to the team filter task; adds a schedule banner and API list for visits whose provider was deactivated",
  "changeRequest": {
    "provider": "github",
    "id": "360",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/360",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-390-visits-need-provider",
    "title": "feat(scheduling): list the visits that need a new provider above the schedule",
    "updatedAt": "2026-10-19T12:13:13Z",
    "mergedAt": "2026-10-19T12:13:11Z",
    "closedAt": "2026-10-19T12:13:11Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-390-VISITS-NEED-PROVIDER: SDEV-390 schedule lists visits that need a new provider

## Summary
<!-- engineering-memory:summary:start -->
The schedule now lists every visit still ahead whose provider was deactivated, so the front desk moves each one before the patient arrives.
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
1. Review fix: needsNewProvider and VISIT_AHEAD_STATUSES moved to packages/core so the schedule marks and the needs-provider list share one rule (3b745b493).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- After review fix: tsc build, Biome lint and format on edited files, core rule test, web adapter and notice tests, API visits-needing-provider, save-type and membership tests pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-16T20:07:57.5812547+05:00 — Task claimed.
- 2026-10-16T20:18:29.9499261+05:00 — Codex second opinion (gpt-6-astra high) found one real bug: filtering after one limited search could hide every visit needing a provider; fixed with paging, both repros added as tests.
- 2026-10-16T20:18:32.4369068+05:00 — Checks: API 6 new tests plus calendar and settings pass, web 5 new tests plus schedule fixture pass, typecheck and root lint clean. Browser check not run.
- 2026-10-16T20:18:35.1632903+05:00 — Handed off for lead review on PR #360 (head 6f0f1ac30).
- 2026-10-19T16:22:08.9082816+05:00 — Needs review: PR #360 at 6f0f1ac30 waits for lead review; branch is behind latest dev and may need a rebase before merge.
- 2026-10-19T17:03:36.5396694+05:00 — Needs review: resolved abdullahz360 comment (shared rule in core), pushed 3b745b493 and replied on the thread; waiting for re-review.
- 2026-10-19T12:13:11Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr-video:7d652d06b1ab562d38b0977b879f231d32c6660e4e75c6efd2cc083c1f0b9889:start -->
### PR acceptance review
PR head: 6f0f1ac300e6ed80614664d2d1e47c6d5deba615
Result: **PASSED** · 1 selected scenarios · 13.1 seconds
Scope: focused web acceptance with a matching isolated API; full backend acceptance was not tested
<!-- Review SHA256: 4f24e00a7476f9028254cc55c164d9f50b3ae57b188b37f24fbc3d608b36a430 -->

https://github.com/user-attachments/assets/0d074f3b-ea59-4cd0-9a75-4dc6110acd78
<!-- summit-pr-video:7d652d06b1ab562d38b0977b879f231d32c6660e4e75c6efd2cc083c1f0b9889:end -->

SDEV-390 follow-up.

## What changed

When Team deactivates a provider, their booked visits keep their time on purpose: access is cut at once and nothing is cancelled. The calendar marked those visits, but only on the dates in view. A visit next month was easy to miss until the patient arrived.

- **New banner on `/schedule`**: "N visits need a new provider", nearest first. Each line says when, who and what (`Tue, Oct 20 · 9:30am · Jane Doe · Initial Consultation`) and opens that visit's card. It shows 3 visits, then "Show all N". It refreshes whenever the calendar reloads, so a visit that is moved or cancelled leaves the list.
- **New endpoint `GET /v1/scheduling/calendar/needs-provider`**: lists the clinic's visits still ahead (booked, arrived or checked in) whose every provider is off the schedule. It uses the same rule as the calendar's existing mark. It matches visits by `PractitionerRole` or by `Practitioner` (older bookings) and lists at most 100, with `more` when there are others.

## Safety choices

- **Access:** Public booking pages are refused (403). Providers get an empty list, because they only see their own visits. Clinic admins and receptionists see the list.
- **Bounded search:** Visits that another active provider still covers are filtered out *after* the search. So the API reads pages of 100 until it has found 101 visits that need a provider, or runs out. It reads at most 10 pages; if it stops early, `more` stays true. A page full of covered visits can never hide the ones behind it.
- **Patient data:** The response carries the same fields as `/calendar/search`. Patient names are read in the browser through the existing clinic-scoped lookup.

## Verification

- API: `visits-needing-provider.test.ts` (6 tests: role and practitioner matches, covered and past visits left out, providers get none, limit, covered pages, page cap). `calendar.test.ts` and `settings.test.ts` pass.
- Web: `needs-provider-notice.test.tsx` (5 tests) and the schedule-calendar DOM fixture pass. The fixture's API mock now answers the new path.
- `bun run typecheck` and root Biome lint (`--diagnostic-level=error`) are clean.
- Independent review: Codex (gpt-6-astra, high) found one real bug. Filtering after a single limited search could hide every visit that needed a provider. Fixed with paging, and both of its reproductions are now tests. It found no authorization, tenancy, PHI or refresh issues.
- Not run: browser check against a live stack.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/360?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794755892&installation_model_id=432349&pr_number=360&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F360&signature=025765a545b5197dc8469cd19a5b500f1541c0ea93f3ed3d3c1971e5ea73d070"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
