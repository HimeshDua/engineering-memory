<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-357-UPLOADS",
  "title": "File uploads in forms: file rules, API files, alert links, settings card",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-357-form-uploads",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-357-uploads",
  "claimId": "a75108be-dd11-43d6-8391-f2ad9fbccf83",
  "startedAt": "2026-12-28T21:45:24.3313329+05:00",
  "updatedAt": "2026-12-28T22:58:41.9584142+05:00",
  "completedAt": null,
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished historical records match by keyword. Checked by hand on 2026-12-28: no active record and no open pull request changes forms intake, storage billing or the rate card.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-357-UPLOADS: File uploads in forms: file rules, API files, alert links, settings card

## Summary
<!-- engineering-memory:summary:start -->
People can attach photos, PDF, drawings and ZIP files to a form, also from a business website that posts to Marzigo, and each form has its own size limits.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sami asked for file uploads in forms: PDF, DWG, DXF and ZIP, several files a lead, sizes set by each business, files kept private and linked in the lead email. Before this, forms took photos and PDF only, 3 files of 10 MB, with fixed limits, and API posts could not carry files.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1419: file rules live per form in form.file_rules_json; default 10 MB a file and 30 MB in all, 30 MB at most, 10 files a lead
- D1419: 100 MB a visitor a day and 2 GB a business a day, counted apart for API and website posts, in a D1 table whose CHECK keeps the count inside the cap
- D1419: past a daily limit or with full storage the lead is saved without its files, marked (file not saved), and the visitor is told
- D1419: a file in a field the form does not have is refused by name
- A person may change file settings on the form page; every other form setting stays with the AI (D151)
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Drawings and ZIP are accepted after a check of their content and name ending
2. API posts can carry files under the same checks
3. Lead emails link to the files, and forms.search returns them
4. forms.create and forms.update take file_rules, and GET and PUT /api/forms/:id/files serve the settings card
5. A lead is never lost to an empty file part, a removed file field or files switched off while a page was open; the visitor is told a file was not kept
6. A lead sent again after its files were not saved gets a real second try
7. Turning files off and on brings back the form own file questions
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/forms: intake.ts, files.ts, file-rules.ts, file-usage.ts, file-settings.ts, hosted.ts, form-script.ts, alerts.ts
- packages/db core migration 0109_form_file_rules, to renumber at the rebase if main takes 0109 first
- apps/public forms route and the RL_FORM_KEY rate limit; apps/app forms routes and tools
- packages/catalog and packages/contracts forms contracts; skills/marzigo-forms 1.6.0
- apps/web/src/pages/form-files-card.tsx: the File uploads card on the form page
- Core migration is now 0110_form_file_rules, regenerated after main took 0109; same SQL
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for core, db, catalog, app, public, jobs, web and the end-to-end tests, as reported by the build agent
- Biome on the changed files: one warning, on an unchanged line; docs, skills build and contract compatibility checks passed, as reported by the build agent
- No tests were run locally, by the owner rule; CI runs them after the push
- Two independent Opus high reviews by reading; every finding fixed or written down, the last fix not reviewed again
- No tests have run: they run in CI after the push. The last fix also has no typecheck yet
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:45:24.3313329+05:00 — Task claimed.
- 2026-12-28T21:45:25.2593688+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T22:39:01.6988619+05:00 — Server part committed locally in 8 commits, last 4b93a7bb0, not pushed. An independent review of it is running, and the File uploads settings card is being built.
- 2026-12-28T22:58:41.9584142+05:00 — Rebased on main, 14 commits, not pushed. Pull request text is drafted. Waits for Himesh to approve the push. Before and after screenshots of the form page and pricing page are still owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
