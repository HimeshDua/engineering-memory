<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-366-PARTS",
  "title": "First report switched off: results after the merge, and what part 2 waits for",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-366-parts-record",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-366-parts-record",
  "claimId": "d8b5a7c2-a1cc-4b6c-ae8f-6c744822ff6c",
  "startedAt": "2026-12-29T22:58:30.6059289+05:00",
  "updatedAt": "2026-12-29T22:59:46.4873639+05:00",
  "completedAt": "2026-12-29T22:59:46.4873639+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to THECMO-366, whose record locked when PR 919 merged. No code changes here.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-366-PARTS: First report switched off: results after the merge, and what part 2 waits for

## Summary
<!-- engineering-memory:summary:start -->
New businesses on staging no longer get a free report by themselves. Production changes only with the next release.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The automatic first report could be lost for good: any report saved before the website address counted as the first one, and no screen said so. The THECMO-366 record locked when PR 919 merged, before these results were written.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1448, decided by Sami: no automatic report and no free report. A report is made when someone asks in their AI app and is paid from their credits, which include the $5 they start with.
- Two pull requests: switch off first, remove the code second. One pull request would have deleted the code that finishes running reports.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. FIRST_REPORT_ENABLED is false in every environment, in cmo-app and cmo-jobs (PR 919).
2. The switch now stops new reports only. A running report still finishes, and one stalled for over 4 hours is closed as failed and its held money is released.
3. The med spa page and the first day help page no longer promise a free report.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app: first-report-runner.ts, wrangler.jsonc
- apps/jobs: first-report.ts, wrangler.jsonc
- apps/www: data/articles/help/first-day.ts, data/businesses/pages/med-spas.ts
- docs/runbooks/moved-businesses.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub shows PR 919 merged on 2026-12-29 (00e343c87) with every check green on fcae72ffd: typecheck, lint, tests, build, Preview, MCP Inspector and e2e.
- The building session reported that the staging deploy passed and both pages show the new words there.
- Not checked: signing up a new business on staging to see that no report appears, and one paid audit there. Only tests cover the switch.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:58:30.6059289+05:00 — Task claimed.
- 2026-12-29T22:58:32.3521633+05:00 — Serves goal G3: Improve the first business setup flow: a new owner's first chat finishes one real job
- 2026-12-29T22:59:41.7689429+05:00 — Owed before the next release: a before screenshot of the free report part on the production page /help/first-day. The release removes it.
- 2026-12-29T22:59:43.3023471+05:00 — Part 2 (remove the code) needs its own record. It waits until part 1 is live in production, no first_report row is running and the queue is empty. The first_report table stays.
- 2026-12-29T22:59:44.7596920+05:00 — Each needs a new yes from Himesh: the release, any production change, and deleting the four Cloudflare queues.
- 2026-12-29T22:59:46.4873639+05:00 — Task closed as completed: After-merge results recorded. Part 2 starts under its own record after the release.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
