<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-357-UPLOADS",
  "title": "File uploads in forms: file rules, API files, alert links, settings card",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-357-form-uploads",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-357-uploads",
  "claimId": "a75108be-dd11-43d6-8391-f2ad9fbccf83",
  "startedAt": "2026-12-28T21:45:24.3313329+05:00",
  "updatedAt": "2027-01-01T21:33:36.7354546+05:00",
  "completedAt": "2026-12-28T18:57:48Z",
  "fixCount": 8,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished historical records match by keyword. Checked by hand on 2026-12-28: no active record and no open pull request changes forms intake, storage billing or the rate card.",
  "changeRequest": {
    "provider": "github",
    "id": "896",
    "url": "https://github.com/marzigo/marzigo/pull/896",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-357-form-uploads",
    "title": "THECMO-357: File uploads in forms",
    "updatedAt": "2026-12-28T18:57:50Z",
    "mergedAt": "2026-12-28T18:57:48Z",
    "closedAt": "2026-12-28T18:57:48Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-357-UPLOADS: File uploads in forms: file rules, API files, alert links, settings card

## Summary
<!-- engineering-memory:summary:start -->
People can attach photos, PDF, drawings and ZIP files to a form, also from a business website that posts to Marzigo, and each form has its own size limits. Asked by Sami.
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
8. The lead names a file sent after files went off, and a post with only such a file arrives too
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
- A third, fresh Opus high review said ready: no P1 or P2. The first CI run failed on two test mistakes (a missing env value, shared picture bytes); the second passed typecheck, lint, unit tests and build at 4f6084310.
- Pull request 896 at 4f6084310: typecheck, lint, unit tests, build, Preview, MCP Inspector and 214 end-to-end tests passed in CI, with no retries. The API key post with a file has unit tests only: Previews cannot run that browser test.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:45:24.3313329+05:00 — Task claimed.
- 2026-12-28T21:45:25.2593688+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T22:39:01.6988619+05:00 — Server part committed locally in 8 commits, last 4b93a7bb0, not pushed. An independent review of it is running, and the File uploads settings card is being built.
- 2026-12-28T22:58:41.9584142+05:00 — Rebased on main, 14 commits, not pushed. Pull request text is drafted. Waits for Himesh to approve the push. Before and after screenshots of the form page and pricing page are still owed.
- 2026-12-28T23:11:28.4667093+05:00 — Himesh approved the draft: pushed, draft pull request 896 opened. A fresh review of the whole change is running.
- 2026-12-28T23:50:14.8394484+05:00 — Himesh approved the merge when green. Before the next release a person tries several 30 MB leads at once on staging. Screenshots are still owed.
- 2026-12-28T18:57:48Z — Change request merged.
- 2027-01-01T21:33:36.7354546+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A form can take photos, PDF, drawings (DWG, DXF) and ZIP files, with more than one file per lead (D1419, asked by Sami).

- **Every way in:** the hosted form, the embedded form, and a business's own website that posts to Marzigo with its API key.
- **Settings per form:** the AI picks the kinds and sizes when it makes a form. The owner can change them on the form's page, in the new File uploads card.
- **Sizes:** 10 MB a file and 30 MB a lead by default. Each size can be 1 to 30 MB, with 10 files a lead at most.
- **Private:** files are stored in the Library, show with the lead, and the lead email links to each one while lead details in emails are on. The link asks for a sign-in.
- **Clear errors:** the page checks kind, size and count before it sends, names the file, and keeps the answers.
- **No lead is lost to a limit:** a visitor has 100 MB a day and a business 2 GB a day. Past that, or with full storage, the lead is saved without its files, and the visitor and the owner are told.
- **AI and owner at the same time:** a save on the card is refused when the AI changed the form's fields or file settings after the card was opened. The picks stay on screen.

Files count towards the business's storage.

Migration `0110_form_file_rules`: one new table and one new column on `form`. Nothing is removed.

## How to test

1. Open a form in Forms. Turn on File uploads, pick Drawings, press Save.
2. Open the form's link and send a DWG file with a photo. Both show with the lead and in the lead email.
3. Send a file of the wrong kind. The page names it and keeps the answers.
4. Post a form with a file from a script, with an API key. The reply says if a file was not saved.

## Before the release

- **A person tries large posts on staging:** several 30 MB leads at once. A Worker has 128 MB of memory, and one lead uses about 60 MB at worst.

## Follow-ups

- A sweep for files left behind when a Worker stops in the middle of a save.
- 2 GB a day of files can fill 5 GB in three days. The limit is one constant, `FORM_FILE_LIMITS`.
- Two different files with the same name and the same size, sent with the same answers within 10 minutes, count as one post sent twice.
- An AI change and an owner's save in the same moment: the AI's change can win. The card is guarded, the AI tool is not.

<!-- engineering-memory:change-description:end -->
