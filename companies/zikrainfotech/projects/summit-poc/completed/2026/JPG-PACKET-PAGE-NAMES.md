<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "JPG-PACKET-PAGE-NAMES",
  "title": "Name packet JPG consent pages from packet structure, not first-line guesses",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/jpg-packet-page-names",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/jpg-packet-page-names",
  "claimId": "d08fbb3f-d4b1-4c92-8eaf-a89065d9d70b",
  "startedAt": "2026-10-06T19:43:50.2480088+05:00",
  "updatedAt": "2026-12-31T23:29:26.1042735+05:00",
  "completedAt": "2026-10-07T16:27:08.4121263+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to CONSENT-SIGNATURE-PAGE-BREAKS (PR 113); stacked on that branch; touches only JPG naming and packet metadata.",
  "changeRequest": {
    "provider": "github",
    "id": "114",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/114",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/jpg-packet-page-names",
    "title": "fix(packet): name JPG consent pages from the packet, not first-line guesses",
    "updatedAt": "2026-10-07T11:08:57Z",
    "mergedAt": "2026-10-07T11:08:52Z",
    "closedAt": "2026-10-07T11:08:53Z"
  }
}
engineering-memory:metadata:end -->

# JPG-PACKET-PAGE-NAMES: Name packet JPG consent pages from packet structure, not first-line guesses

## Summary
<!-- engineering-memory:summary:start -->
Pages in the intake packet image export get the right names: a consent page is no longer called Insurance card, and later consent pages no longer fall back to a page number.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Packet JPG export named consent pages by first-line heading guesses; a consent section title like 'Insurance information' became 'Insurance card' and later consent pages fell back to Page N.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
packetPageImageFilenames had no structural knowledge of which pages were consents; it only matched text prefixes.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- mergePacket writes SummitConsentPages into the PDF info dict; pdf.js reads it via info.Custom; marked pages are named as consent pages first.,Old packets without the key keep text-based naming; no producer bump needed.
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
- End-to-end merge test reads the list back with pdf.js; naming test with misleading title; 57 related tests pass; Biome and typecheck clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T19:43:50.2480088+05:00 — Task claimed.
- 2026-10-07T15:16:21.8988047+05:00 — Task resumed.
- 2026-10-07T15:17:15.3458558+05:00 — PR description notes branch lacks last #113 commit (internal retry access); needs a merge-forward.
- 2026-10-07T16:27:05.3663551+05:00 — Handed off for lead review: AnsarUllahAnasZ360 reviewed PR 114.
- 2026-10-07T16:27:08.4121263+05:00 — Task closed as completed: PR 114 merged after PR 113 on 2026-10-07 after lead review; verified live on GitHub.
- 2026-12-29T22:26:59.5435539+05:00 — Change request state refreshed: open to merged.
- 2026-12-31T23:29:26.1042735+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #113 (consent signature page breaks). Merge #113 first. This branch does not yet include #113's last commit (redraw with internal retry access); it merges cleanly, and the branch will be updated so CI runs on the final code.

## Problem

The intake packet JPG export (ZIP of page images) names each page by matching the page's first line of text against known packet headings ("Patient registration", "Document details", "Insurance information", "…insurance card", "Eligibility verification", "Uploaded documents").

A consent page that opens with a section title such as "Insurance information release" was named `Insurance card.jpg`. Worse, it reset the consent run, so every later consent page fell back to `Intake - <patient> - Page N.jpg`. #113 moves whole sections to new pages, so section titles open pages more often.

| Page | Before | After |
|---|---|---|
| Consent page opening "Insurance information release" | `Insurance card.jpg` | `Consent (Consent Form) - Page 2.jpg` |
| The consent page after it | `… - Page 4.jpg` | `Consent (Consent Form) - Page 3.jpg` |

## Fix

- `mergePacket` already knows which packet pages show a consent. It now records them in the PDF info dictionary as `SummitConsentPages` (e.g. `2,3,4`). Shared key and parser: `src/lib/pdf/packet-page-kinds.ts`.
- `renderPdfPages` reads that list (pdf.js exposes custom info keys under `info.Custom`) alongside the page text.
- `packetPageImageFilenames` names a marked page as a consent page before trying any other heading. Unmarked pages (forms, photo ID, uploaded documents, eligibility) keep their heading-based names.
- Packets made before this change have no list and keep the old text-based naming.

## Verification

- New end-to-end test: build a real packet, read the list back with pdf.js, and check it covers exactly the consent pages (flowed and whole-page), not paperwork or uploaded documents.
- New naming test with a misleading consent page title and an uploaded-documents page after the consents.
- 57 related tests pass; Biome and `tsc` clean.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/114?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793890483&installation_model_id=432349&pr_number=114&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F114&signature=7a44fa7038eace80a527ff9631596031f1a3b8240b7bb67c6ace4f7745db5108"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
