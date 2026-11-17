<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-583",
  "title": "Write handbook pages for clinic setup, booking and the portal",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "docs/sdev-583-handbook",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-583-handbook",
  "claimId": "4412baa1-b718-478f-829e-4278cd6e26bb",
  "startedAt": "2026-11-17T21:52:25.3447198+05:00",
  "updatedAt": "2026-11-17T23:00:43.2128400+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "All matches are closed historical tasks that built these features; SDEV-583 only documents them in a new docs/handbook tree",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-583: Write handbook pages for clinic setup, booking and the portal

## Summary
<!-- engineering-memory:summary:start -->
Coding agents get a repo-only handbook in docs/handbook with 15 area pages and a CI guard that fails when a page names a moved file.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Agents start each Summit EHR task without an area map; docs/roles-and-administration.md is 3,678 lines and docs/README.md links two files deleted in 902986947.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Handbook lives in docs/handbook/, one flat Markdown file per area, seven fixed H2 sections; nothing in apps/web reads docs/, so no environment serves it.
- checkHandbook in scripts/repository-guards.mjs plus tests/stack/handbook-guard.test.ts fail CI on missing paths, dead links, wrong sections, unlisted pages or dashes.
- Deliver as three stacked PRs (setup and patient access, clinical day, operations and platform); no fax or referrals page because another engineer owns that area.
- Writers draft one page each and never commit; the lead checks claims against code and commits each page alone with its README row.
- Not done yet lists real gaps only; shipped behavior, design choices, out-of-scope work and deployment settings go in other sections.
- A PR 2 chart page error found during PR 3 was fixed on the PR 2 branch and merged into PR 3, not rebased, so no history was rewritten.
- The access and tenancy page was written on Opus because a wrong permission rule could mislead an agent into a security mistake.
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
- bun test tests/stack/handbook-guard.test.ts and provenance-guard.test.ts pass; Biome format and lint clean on the two script files.
- Codex gpt-6.1-sol review of PR 1 found 6 wrong claims and 1 guard regex bug; all real, all fixed (guard fix test-first).
- Blind Haiku test answered 4 of 6 area questions from the handbook alone; after fixes 6 of 6.
- PR 2: handbook guard test 2 pass; Codex gpt-6.1-sol medium review of the PR 2 diff found 8 real issues, all fixed; Haiku blind test 10/10.
- PR 3: guard 2 pass on all three branch tips; Codex gpt-6.1-sol medium review found 2 real access-rule errors (reception asked work, staff-started thread patient), both fixed; Haiku blind test 12/14 exact, 2 partials fixed.
- No merge conflicts with origin/dev (37 commits ahead of PR 1 base); every path the pages name exists on origin/dev except the guard test PR 1 adds.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T21:52:25.3447198+05:00 — Task claimed.
- 2026-11-17T21:59:49.3976157+05:00 — Plan written for review: .tmp/plans/2026-11-17-sdev-583-handbook.md (no code changed yet).
- 2026-11-17T22:20:19.9253289+05:00 — PR 1 built on docs/sdev-583-handbook: guard, contract, clinic setup, online booking, patient portal (6 commits from 0f1785808 to 41a0274ee).
- 2026-11-17T22:37:53.3981656+05:00 — PR 2 (docs/sdev-583-handbook-clinical) has five pages: schedule-and-visits, patient-chart, encounters-and-notes, intake-and-paperwork, kiosk-and-check-in. Blind test 10/10. Codex review found 8 real claim errors, all fixed.
- 2026-11-17T22:52:05.6129655+05:00 — Live status 2026-11-17: no PR opened yet; branches docs/sdev-583-handbook and docs/sdev-583-handbook-clinical exist, and the worktree is on docs/sdev-583-handbook-operations (PR 3 in progress).
- 2026-11-17T22:53:46.7000831+05:00 — Ticket name is "Write Developer Guides for Core Modules". On 2026-11-17 the user confirmed it is the only ticket of the week still open; every other ticket is completed.
- 2026-11-17T22:59:08.8293278+05:00 — PR 3 (docs/sdev-583-handbook-operations) has seven pages: inbox-and-tasks, messaging, notifications, billing-and-eligibility, video-visits, admin-console, access-and-tenancy. 15 pages in all across three stacked branches, none pushed.
- 2026-11-17T23:00:24.8310484+05:00 — Handoff: three branches verified locally and waiting for Himesh to approve push and PRs. PR body drafts are in .tmp/pr-drafts/sdev-583 in the main checkout.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Three stacked PRs, none open yet. [1/3] SDEV-583: Handbook pages for clinic setup, booking and the portal (base dev): README contract, checkHandbook CI guard and test, AGENTS.md pointer, three pages. [2/3] SDEV-583: Handbook pages for the clinical day (base docs/sdev-583-handbook): five pages. [3/3] SDEV-583: Handbook pages for operations and the platform (base docs/sdev-583-handbook-clinical): seven pages.
<!-- engineering-memory:change-description:end -->
