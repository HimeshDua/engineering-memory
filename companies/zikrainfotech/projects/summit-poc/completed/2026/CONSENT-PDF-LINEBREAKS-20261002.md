<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "CONSENT-PDF-LINEBREAKS-20261002",
    "title":  "Fix overlapping and tilted text in signed consent PDFs",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/consent-pdf-line-breaks",
    "worktree":  "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-poc\\.worktrees\\consent-pdf-line-breaks",
    "claimId":  "255da9b6-a2ab-49df-83d7-48cedb9d0f21",
    "startedAt":  "2026-10-02T23:41:00.5783980+05:00",
    "updatedAt":  "2026-10-02T19:16:34Z",
    "completedAt":  "2026-10-02T19:16:34Z",
    "fixCount":  1,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct production bug fix in the signed-consent PDF renderer. The flagged PRs (90, 97, 108, 109, 54, 58) and DIGITAL-INTAKE-CONSENT are unrelated or superseded; user confirmed they are not merging now.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "110",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/110",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "fix/consent-pdf-line-breaks",
                          "title":  "fix(consents): stop overlapping text in consent PDFs and draw consents natively in intake exports",
                          "updatedAt":  "2026-10-02T19:16:34Z",
                          "mergedAt":  "2026-10-02T19:16:34Z",
                          "closedAt":  "2026-10-02T19:16:34Z"
                      }
}
engineering-memory:metadata:end -->

# CONSENT-PDF-LINEBREAKS-20261002: Fix overlapping and tilted text in signed consent PDFs

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Production Frisco ER consent PDFs (and intake exports embedding them) showed overlapping lines and tilted italic text; intake export shrank stored consent pages and repeated the consent footer.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Template wording contained lone CR line breaks; drawConsentWording treated them as spaces while pdf-lib drawText split lines on them, so the next line was drawn over the overflow. Italic used xSkew (tilts baseline) instead of ySkew. Packet merge fell back to drawWholePage for digital consents, scaling the whole stored page including its footer.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Normalize pasted line breaks in parseConsentWording; italic uses ySkew; packet export redraws digital consents in the packet frame without consent footer (fallback to stored copy); italic removed from consent editor; artifact version 3, packet producer v15.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local regression tests red then green (not in PR per user); 52 tests in edited-file suites pass; biome and scoped tsc clean; rendered packet inspected.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-02T23:41:00.5783980+05:00 — Task claimed.
- 2026-10-03T00:05:30.8777699+05:00 — Handoff: PR 110 open against stage, CI Checks job pending; awaiting review, merge to stage, then stage->main for production.
- 2026-10-05T15:05:05.1998459+05:00 — Task rebound: summit-poc moved from the Windows checkout to WSL on 2026-10-05; same branch, worktree recreated at the same commit
- 2026-10-02T19:16:34Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Problem

Production consent PDFs for Frisco ER, and the intake exports that include them, had layout defects:

- **Overlapping lines.** The consent wording had been pasted with hidden line breaks (lone `\r`). The PDF wrapper treated `\r` as a space, but pdf-lib's `drawText` starts a new line on it. The text after the `\r` was drawn one line lower, and the next line landed on top of it.
- **Tilted italic text.** Italics used `xSkew`, which tilts the whole baseline. `ySkew` slants the letters.
- **Small, padded consent pages in the intake export.** The export shrank each stored consent PDF into the packet page. That added extra left and right space, made the font smaller, and repeated the consent's own "Patient: ΓÇª | DOB ΓÇª Page x of y" footer under the packet footer.

## Changes

- **Line breaks** (`src/lib/consent-wording.ts`). `\r\n` becomes a line break. A lone `\r`, form feed, VT, NEL, U+2028 and U+2029 become a space. I checked in Chromium that this is how the patient signing page (`white-space: pre-wrap`) shows them, so the PDF now matches what the patient saw.
- **Italic** (`renderPdf.ts`). Uses `ySkew`.
- **Intake export draws consents itself.** `createDigitalConsentArtifact` takes an optional layout. During packet preparation, each digital consent is redrawn inside the packet's content frame at full width and 11pt, with no consent footer. The packet header and signature footer are the only ones. If a consent can't be loaded, the export falls back to the stored signed copy. Uploaded and legacy PDFs are unchanged.
- **Consent editor.** The italic button and shortcut are removed.
- **Versions.** `DIGITAL_CONSENT_ARTIFACT_VERSION` goes to 3 and the packet producer to `intake-packet-v15`, so new exports and signed copies are regenerated. No backfill: already-downloaded files stay as they are.

## Verification

- I reproduced the production overlap locally from the same text positions (`\r` gives the same +3pt indent and 24pt drop seen in production).
- Regression tests failed on the old code and passed on the fix. Per request, they are not included in this PR.
- The existing suites for the edited files pass: 52 tests across 7 files.
- Biome and a type check scoped to the edited files are clean.
- I rendered a packet with wording that has pasted `\r` breaks and italic text, and inspected it. Consents are full size at the packet margins, nothing overlaps, italics are upright on a flat baseline, and there's no consent footer.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/110?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793559761&installation_model_id=432349&pr_number=110&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F110&signature=2635c5852ae45c4ef21305f62a8ab58fc7e69124e02fbe7b6409512e1ef76a89"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
