<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-583",
  "title": "Write handbook pages for clinic setup, booking and the portal",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "docs/sdev-583-handbook",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-583-handbook",
  "claimId": "4412baa1-b718-478f-829e-4278cd6e26bb",
  "startedAt": "2026-11-17T21:52:25.3447198+05:00",
  "updatedAt": "2026-11-18T12:26:26Z",
  "completedAt": "2026-11-18T12:26:26Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "All matches are closed historical tasks that built these features; SDEV-583 only documents them in a new docs/handbook tree",
  "changeRequest": {
    "provider": "github",
    "id": "900",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/900",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "docs/sdev-583-handbook-operations",
    "title": "[3/3] SDEV-583: Handbook pages for operations and the platform",
    "updatedAt": "2026-11-18T12:26:26Z",
    "mergedAt": "2026-11-18T12:26:26Z",
    "closedAt": "2026-11-18T12:26:26Z"
  }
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
- Ran the five Astra xhigh reviews on distinct page slices instead of five full passes, so each reviewer could check every claim in its slice.
- Kept real identifiers that contain the vendor name (DOSESPOT_CONFIG, /webhooks/eprescribing/dosespot, the roles doc anchor) and removed the name only from prose, as the reviewer asked.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Synced the stack with dev on 2026-11-18 by merge commits; updated ten pages for #828, #835, #861, #868, #879, #880, #885, #889, #890, #892, #894 and the e-prescribing API (#802 to #806), and moved the video page path to the (visit) route group.
2. Review round: portal switch and notification settings also allow platform admins; intake identity secret stays required; portal exchange returns a pre-authorized code; section switches gate only a few API routes; held routine orders; self-harm review; worker in consume.ts; TELNYX_PUBLIC_KEY; video link issued on delivery; staff vs portal memberships; X-Summit-Clinic omitted on console reads; guard accepts anchored README links.
3. Review round 1 (abdullahz360, 22 comments on 898, 899 and 900): all fixed and resolved. Vendor name dropped from e-prescribing prose, merged e-prescribing screens listed, Insurance to fix tab references removed ahead of 902, platform admin rule stated both ways, and several wrong file pointers corrected.
4. Dev sync after review round 1: 877 and 878 merged, so the booking page drops those two gaps, its match rule names anyHolder, and a new rule says which provider photos the page publishes.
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
- After the dev sync: handbook guard test passes on each branch; merge-tree with origin/dev is clean for all three; every backticked path, link and anchor resolves in the merged trees. No second Codex review of the sync edits; three Sonnet drift checks plus lead spot-checks against the code.
- Five gpt-6-astra xhigh reviews (one slice of pages each) found 34 issues; all checked against the code; 33 real and fixed, 1 rejected (guard nested-parenthesis link case: Next route groups never nest). Codex sandbox could not reach GitHub, so PR states rest on the lead check of 2026-11-18.
- After the review fixes: handbook guard passes on all three branches, every path, link and anchor resolves, and each branch merges cleanly with dev and with 902.
- CI green on all three PRs after review round 1 and the dev sync: 898 at 6f678f475, 899 at 809de0f04, 900 at 0789d2c6f, check and validate pass, all mergeable, no open threads.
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
- 2026-11-18T14:53:41.7616084+05:00 — Change-request branch mismatch accepted: Stacked split PRs 898-900 share one task; each PR has its own branch.
- 2026-11-18T14:54:08.7470552+05:00 — Pushed the three branches and opened PRs 898, 899 and 900 (stacked, regular merges, no squash).
- 2026-11-18T15:11:42.8291465+05:00 — Pushed the review fixes to PRs 898, 899 and 900.
- 2026-11-18T15:14:16.5934487+05:00 — Needs review: PRs 898, 899 and 900 are pushed and ready for a reviewer, merge in order 898 then 899 then 900 with regular merge commits. All branches are committed and pushed; nothing local is pending.
- 2026-11-18T17:26:15.1017533+05:00 — Waiting on re-review from abdullahz360. Once approved, merge 898, then 899, then 900, with regular merge commits. Open question for the user: whether the vendor-name rule also covers Stedi on the billing page.
- 2026-11-18T12:26:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The last seven handbook pages, for operations and the platform: inbox and tasks, messaging, notifications, billing and eligibility, video visits, admin console, and access and tenancy. With this PR every main area has a page.

## What changed

- `inbox-and-tasks.md`, `messaging.md`, `notifications.md`, `billing-and-eligibility.md`, `video-visits.md`, `admin-console.md`, `access-and-tenancy.md`.
- README rows and cross-links, including links back from the PR 1 and PR 2 pages.
- Merges of #899 carry a chart page fix that the admin console page brought up, and the dev sync.
- The video page drops its four gaps, because #828, #835 and #892 shipped them.

## Review notes

- The access page says, for each rule, whether Medplum's access policy or the Summit API enforces it. Please read it with the most care, because agents will act on it.
- Messages and portal access are kept features. The pages describe them and never treat them as candidates for removal.
- The agent runtime and fax and referrals have no page. The README lists them under "Areas without a page".

## Stack and merge order

Base is `docs/sdev-583-handbook-clinical` (#899). Merge last, after #898 and #899. Do not squash.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/enable-autofix?expires=1797587586&installation_model_id=432349&pr_number=900&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F900&signature=e42231b4f5b149c1d47d2f82430e589f5579a48f9591445f078504504e6a64dd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/900?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
