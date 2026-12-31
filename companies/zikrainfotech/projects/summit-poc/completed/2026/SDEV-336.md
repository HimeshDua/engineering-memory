<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-336",
  "title": "Frisco Feedback (Insurance & PDF)",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/pdf-stedi-feedback",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\pdf-stedi-feedback",
  "claimId": "a3c3ffea-74f7-474b-9b66-5ec1b52683c0",
  "startedAt": "2026-09-30T16:56:15.9726917+05:00",
  "updatedAt": "2026-12-31T23:30:09.7857413+05:00",
  "completedAt": "2026-10-01T22:51:03.8732387+05:00",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct: fixes packet merge layout/distortion in src/lib/pdf and Stedi payload in convex/eligibility.ts for Frisco feedback. PR 90 / DIGITAL-INTAKE-CONSENT replaces PDF consent templates with digital signing (unmerged, may later touch packet code); other hits are separate branches. Supersedes FRISCO-PDF-STEDI-FEEDBACK-20260930.",
  "changeRequest": {
    "provider": "github",
    "id": "104",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/104",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/sdev-336-06-consent-export-refresh",
    "title": "[SDEV-336 6/6] Consent caption wrapping and existing PDF export refresh",
    "updatedAt": "2026-10-01T15:50:05Z",
    "mergedAt": "2026-10-01T15:49:55Z",
    "closedAt": "2026-10-01T15:49:55Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-336: Frisco Feedback (Insurance & PDF)

## Summary
<!-- engineering-memory:summary:start -->
Clinic feedback on intake PDFs and insurance checks is fixed: signature labels stay in their columns, nine-digit tax IDs are accepted, and a failed check shows plain next steps instead of raw errors.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Frisco ER feedback (Ahmed Shuja submission). PDF: packet too long, each consent page gets its own packet page as a shrunken centred box; some output distorted (page breaks, scaling, text, images, signatures). Stedi: needs STC 86 with separate 30 comparison/fallback, one code per request, no UC for ER, single provider identity (org name+org NPI or clinician name+individual NPI), TIN/EIN only when payer requires, correct patient/subscriber/dependent matching, payer enrollment check, omit service date for today, surface real ER benefits/copay/deductible/coinsurance/messages. Consent: ask clinic for additions; keep approved wording and signatures intact.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Packet: mergePacket (src/lib/pdf/merge.ts) puts every consent page on its own packet page scaled to about 0.65 and centred, so consents read as small boxes at about 7pt; consent generator (renderPdf.ts) forces extra pages. Distortion: uploaded PDFs ignore CropBox and /Rotate. Digital signed_consent never shows front-desk signer in packet footer. Stedi: legacy payload mixed organizationName with clinician names, used a personal NPI for the facility, and sent several codes in one request.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Branch from origin/stage with no upstream; one owner (Himesh) for PDF, consent and Stedi; reproduce in test org with dummy patient data; keep legacy Stedi endpoint and make the smallest correct payload change.
- Stedi: keep legacy v3 endpoint; provider is either organizationName plus org.organizationNpi or clinician firstName and lastName plus individual NPI, never both; always run two single-code requests (primary configured code, then 30) stored on one eligibilityChecks record with per-code serviceTypeResults; no taxId sent; date of service omitted.
- PDF: slice stored signed consent PDFs into content blocks and stack them at scale 1 in the packet; hide the repeated per-consent Patient information block and use a compact continuation header in the packet view only; stored signed PDFs unchanged; honour CropBox and Rotate for uploads; show front-desk signature in the footer when the consent carries staff signer evidence.
- User requested area-based linear PR stack against stage. Fresh origin/stage equals source merge base454812e7. Built isolated worktree pdf-stedi-pr-stack; independently reviewed six cumulative snapshots. All79 changed paths assigned, no future imports in earlier slices, final source blobs preserved. Moved acquisition component suite into acquisition/review slice to avoid a premature test dependency.
- User requested resolving Greptile review issues and conflicts on PR99-104. Live review found four eligibility, three packet PDF, and two intake-control findings. All six PRs currently mergeable. PR102 Greptile review skipped due organization flex usage limit; PR103/104 have no review yet. Respect user request not to add changesets. Correct stale acquisition API/DOM test assertions and missing legacy artifact acceptance-generation guard found in existing CI logs. Fix each owning layer and merge changes forward without rewriting published commits.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A-C follow-up: corrected EIN form regex so nine-digit Tax IDs can be submitted; aligned eligibility documentation with payer-gated taxId sending; preserved Not applicable phone answers; updated consent footer test for v12 continuation pages.
2. D-E follow-up: optional Other detail (max 200) saves on step navigation and resumes; backend accepts blank detail; staff demographics displays source and detail with deleted-option fallback. Review edit actions map exact flow blocks in both layouts with visible form names and hide absent targets.
3. PDF eligibility failures rendered stored exception and payer messages directly. Replaced terminal, report, per-service, and partial-status failure text with safe coverage status, known cause, and clinic staff next step; retained active/inactive coverage semantics and general-plan/truncation notes. Packet producer v13 refreshes cached v12 packets. No commit or push.
4. Confirmed signature caption overlap in supplied standalone digital consent and merged packet PDFs: narrow initials captions exceeded their column and collided with adjacent signature caption. Shared digital renderer now wraps by slot width, reserves tallest caption row, and paginates oversized labels; packet version v14. Versioned derived export refresh is being completed to avoid serving old cached layout while retaining originals and signed evidence.
5. Completed versioned derived digital consent export refresh: artifact version 2 creates a new same-generation document linked to the original, retaining original files and acceptance records. Packet preparation refreshes outdated current copies before reading URLs; intake, patient documents, and message download paths refresh through existing authorization/audit checks. Historical generations retain original exports; only typed stale-acceptance races fall back. Packet producer v14 invalidates prior cached layouts.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/lib/pdf/merge.ts: mergePacket gives every source page its own scaled packet page
- src/lib/pdf/prepare-consent-pdf.ts, stamp-signatures.ts, generate-packet.tsx: consent rendering, signatures, packet layout
- convex/eligibility.ts: legacy eligibility/v3 payload sends the whole serviceTypeCodes array and organizationName together with clinician names
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Final independent check on merged stage: lint, typecheck, 305 tests, production build all pass. Browser check on an isolated local Convex backend with Stedi test mode: org-NPI and clinician eligibility runs store two single-code requests (86, 30) with per-code results and the disclaimer; real intake with 4 signed consents produced a 12-page intake-packet-v11 PDF with consents flowing at full size, compact headers and correct clinic footer.
- A-C focused checks on current worktree: 53 Tax ID/eligibility tests, 11 phone helper tests, and 25 PDF merge tests passed; git diff --check passed. No typecheck, build, or browser validation in this follow-up.
- D-E focused checks: acquisition and flow-order 21/21, patient access 9/9, step selection 18/18, Review components 17/17, target mapping 2/2; scoped Biome and diff checks passed. Patient controls component suite timed out during setup; no browser validation in this follow-up. Independent read-only D-E re-audit found no remaining issues.
- PDF eligibility UX: 37 focused helper and generated PDF tests passed with 112 expectations; scoped five-file Biome check and Git diff whitespace check passed. Independent review verified safe terminal/report/service/partial failure paths and corrected provider-name mapping. No build, typecheck, browser, or visual PDF validation performed.
- Inspected supplied standalone and merged PDF text coordinates; confirmed sibling signature caption overlap. Focused Windows Bun: digital artifact 6 tests and 440 assertions; packet merge 26 tests and 392 assertions; digital consent, refresh access, packet prep, messages source suites 47 tests and 151 assertions. Scoped Biome and Git diff whitespace checks passed. No browser, build, typecheck, or live export validation.
- Verified all six GitHub PRs are open drafts, bases form exact linear chain, each PR has one commit, remote head SHAs match local split commits, and all bodies contain every stack URL. Six normal precommit staged Biome checks and diff whitespace checks passed. Independent snapshot dependency review passed after moving acquisition controls suite into PR4. Final Git tree d7adaf5a24d8d0d0a8e5c8e5c920c2326ff54a07 exactly equals source49ac7a5f0. Both original and stack worktrees clean. Tests not rerun during history split; no typecheck, build, or browser checks.
- Independent read-only review passed. Focused Bun results: 45 eligibility tests, 38 intake-control tests, 59 PDF tests across initial run and corrected fixture rerun, 173 consent/intake/review tests. Windows Biome hooks and whitespace checks passed. Exact expected 21-file patch contents preserved during propagation; no unrelated changes. GitHub confirmed all six PRs mergeable against their configured bases; latest CI pending. No local typecheck, build, browser validation or devserver.
- Affected MessagesView suite reproduced13 pass/2 fail before fix; after fix15 pass/0 fail. Normal staged Biome hook and scoped whitespace check passed. GitHub CI run36845847191 passed on fd8caa8ed; final gh pr checks confirms all six PRs green with changeset checks skipped by existing policy. No local typecheck, build, browser validation, devserver, or broad tests.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-30T16:56:15.9726917+05:00 — Task claimed.
- 2026-09-30T16:57:06.8075961+05:00 — Worktree .worktrees/pdf-stedi-feedback created from origin/stage; .env.local and certs copied; bun install done; no code changes yet.
- 2026-09-30T19:41:33.2643917+05:00 — Implementation and verification complete; nothing committed. Pending: commit when authorized; payer-specific gaps and clinic consent input deferred by user.
- 2026-09-30T21:19:45.7838513+05:00 — Follow-up A-C completed on existing commit 73f827001 plus five uncommitted files; restored temporary next.config.ts and .env.local from handoff backups. Live provider reconciliation skipped after CLI validation-failure; no new commit or push.
- 2026-09-30T21:27:22.5037769+05:00 — A-C follow-up committed as aaf889b13 on fix/pdf-stedi-feedback using Himeshz360 identity; worktree clean. No push or PR. Live provider reconciliation remains skipped after CLI validation-failure.
- 2026-09-30T21:56:54.9264870+05:00 — Task resumed.
- 2026-09-30T22:00:08.8515786+05:00 — Preferred language intake field now reuses Add Patient LanguageSelect with intake sizing, keyboard handling, accessibility, and normalization of saved language names; scoped Biome check and diff check passed. No commit or push.
- 2026-09-30T22:07:02.5061946+05:00 — Co-sign repeat-modal bug fixed by reusing one accepted staff drawing for both signature and initials fields. Regression reproduced before fix; three capture/reuse/cancel cases plus three existing autofill cases passed afterward. Scoped Biome and diff checks passed. Changes uncommitted.
- 2026-09-30T22:09:27.0573325+05:00 — Required label correction: default demographics phone now uses required schema metadata so its asterisk and validation agree; Add Patient Gender label shows the required asterisk and accessible required state. Focused schema assertions and scoped diff check passed; edits remain local.
- 2026-09-30T22:17:24.2159094+05:00 — Payer phone now reuses shared US PhoneInput and intake phone validation for primary and secondary coverage; optional blank allowed, partial and excessive digits rejected with accessible error. Coverage suite 21 tests and phone helper 11 tests passed; scoped Biome and diff check passed. Changes uncommitted.
- 2026-09-30T22:24:02.9823698+05:00 — D-E follow-up complete as uncommitted work in fix/pdf-stedi-feedback. Separate concurrent edits appeared in the shared worktree and were left untouched; no push or PR. Live provider reconciliation skipped after CLI validation-failure.
- 2026-09-30T22:35:22.8463559+05:00 — PDF eligibility UX implemented locally on fix/pdf-stedi-feedback; uncommitted and unpushed, preserving concurrent unrelated changes. Existing downloaded PDF is unchanged; regenerated packets use v13 output. Live provider evidence remains skipped because CLI project reconciliation fails validation.
- 2026-09-30T22:42:31.6719633+05:00 — User authorized committing all current changes. Commit 67269e9e2 on fix/pdf-stedi-feedback includes 33 files for acquisition persistence and optional Other detail, review edits, intake controls, signing reuse, organization settings, and PDF eligibility UX. Human author and committer Himeshz360; precommit staged Biome passed. Working tree clean after commit. No push.
- 2026-09-30T22:44:08.2905913+05:00 — Created and published a separate hospital-style demo intake packet in Sunrise Family Clinic on the development deployment using existing template APIs. Ten forms plus insurance and government ID capture and six consent sections with patient/staff co-sign. Consent decisions are a companion form because authorable consent questions support dates only. Automatic eligibility disabled. Schema and signer-policy checks passed; no source-code changes or browser validation.
- 2026-09-30T23:22:38.3315264+05:00 — Caption overflow and existing export refresh complete locally, uncommitted and unpushed. Preserved unrelated concurrent review-step.tsx changes. Existing downloaded files remain original; corrected copies are generated through updated export paths. Live provider reconciliation remains unavailable due CLI validation failure.
- 2026-09-30T23:31:33.8809418+05:00 — User authorized committing everything. Commit 49ac7a5f0 on fix/pdf-stedi-feedback includes shared PDF caption wrapping, versioned existing export refresh, regression tests, docs, and concurrent review layout changes: 22 files, 730 insertions and 69 deletions. Human author/committer Himeshz360. Staged Biome precommit checks passed and working tree clean. No push.
- 2026-09-30T23:32:30.8967182+05:00 — User authorized push. fix/pdf-stedi-feedback pushed to origin at 49ac7a5f0; upstream tracking configured. Local and origin branch have zero commits ahead or behind. No pull request created and no merge or deployment performed.
- 2026-09-30T23:56:16.9708029+05:00 — Change-request branch mismatch accepted: User requested area-based stacked pull requests while retaining the original branch.
- 2026-10-01T00:09:27.5496908+05:00 — Created and attached six draft PRs: https://github.com/Summit-EHR/summit-poc/pull/99 eligibility/settings to stage; /pull/100 packet PDF to PR99 branch; /pull/101 intake field controls to PR100 branch; /pull/102 acquisition/review to PR101 branch; /pull/103 clinic drawing reuse to PR102 branch; /pull/104 caption/export refresh to PR103 branch. All new codex/sdev-336 branches pushed. Every PR body includes complete stack links and review entry points. Original fix/pdf-stedi-feedback remains at49ac7a5f0, clean and unchanged. Primary change binding currently PR104; no merge or deployment.
- 2026-10-01T00:38:34.3232520+05:00 — Addressed all nine Greptile code findings across PR99-101: primary payer rejection remains error, all configured codes requested, inactive service line negative, numeric-code benefits retain cap priority; signer group overflow falls back to original pages; alphanumeric coverage caveat retained; compact logos preserved; clinic phone constraints applied; unsupported saved languages visible. Fixed PR102 stale API export and DOM test expectations and PR104 legacy generation guard. Updated descriptions and resolved all nine review threads. User changeset exclusion retained. First follow-up CI revealed missing discriminant narrowing when reading primary benefitCount; explicit ok guard added and propagated. All six branches updated by fast-forward pushes, original source branch untouched.
- 2026-10-01T00:38:44.0155253+05:00 — Change-request branch mismatch accepted: User requested follow-up fixes on the area-based PR stack while retaining the original branch.
- 2026-10-01T00:47:02.0537510+05:00 — User authorized commit/push and unnecessary-comment cleanup. Both source and stack worktrees initially clean. Removed23 redundant comment lines and corrected stale request-order comment, plus one leading blank line. Diff is10 files, +1/-24, exclusively comments/whitespace; useful payer, budget, historical evidence, and PDF coordinate constraints preserved. Cleanup committed to owning PR layers and merged forward to maintain ancestry. All six branches pushed. Normal staged Biome hooks and whitespace checks passed; tests not rerun for comment-only cleanup.
- 2026-10-01T14:58:18.2805826+05:00 — User requested all stacked PR CI checks green. Live status showed PR99-103 already passing and only PR104 failing. Reproduced two MessagesView import failures: its Convex React mock lacked useAction added by refreshed document access. Added one mock export in the MessagesView test, without application changes. Commit fd8caa8ed pushed only to PR104 branch. Existing local next.config.ts edit and source-worktree sync changes left untouched.
- 2026-10-01T14:58:26.2628329+05:00 — Change-request branch mismatch accepted: User requested CI fixes on the PR stack; original source worktree is retained.
- 2026-10-01T22:50:56.9149674+05:00 — Work split into PRs on Summit-EHR/summit-poc: #99 eligibility and payer Tax ID (standalone on stage, still open at close), #100 packet PDF consent flow and coverage failure messages, #101 intake phone/language/required fields, #102 acquisition source detail and review edit links, #103 clinic drawing reuse, #104 consent caption wrapping and export refresh, #105 meaningful JPEG download names. #100 to #105 merged into stage on 2026-10-01. Review feedback resolved on #100 (shared page-content decoder, consent-flow-placement helper, smaller tests), #101 (phone required without DOB), #105 (single PDF pass for page text); tests trimmed on #102 to #105.
- 2026-10-01T22:51:03.8732387+05:00 — Task closed as completed: Completed per Himesh: PRs 100-105 merged to stage on 2026-10-01; PR 99 (eligibility and Tax ID) was still open at close.
- 2026-12-29T22:27:02.3214811+05:00 — Change request state refreshed: draft to merged.
- 2026-12-31T23:30:09.7857413+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

- Wrap signature captions within their columns and reserve the tallest caption height, including page continuation for oversized labels.
- Refresh outdated current digital consent exports from saved signing evidence into a new versioned document, retaining original files and acceptance generations.
- Use existing authorization and audit checks for refreshed downloads; refresh packet inputs before assembly and handle only known stale acceptance races.
- Advance packet producer to v14 to invalidate older packet layouts.

## Review entry points

- `convex/model/intakeSessions/digitalConsentArtifact/renderPdf.ts`
- `convex/model/intakeSessions/digitalConsentArtifact/refreshArtifacts.ts`
- `convex/model/intakeSessions/digitalConsents/attachArtifact.ts`

## Verification

- Changes were split by area from `fix/pdf-stedi-feedback` at `49ac7a5f0`.
- Independent inspection checked import, schema, API, mutation, and UI dependencies at each boundary.
- Each stack commit passed its normal staged Biome hook and diff whitespace checks.
- The initial stack matched the original source tree exactly. Follow-up review fixes are now added to their owning layers and carried forward through the stack.
- Previously verified on the source branch: 6 artifact geometry tests, 26 merged packet tests, and 47 consent/access/preparation/message tests passed (79 total). Includes non-overlap, preserved text/evidence, idempotency, and authorization regressions.
- Tests were not rerun during restacking.

## Stack

This is **6 of 6**. Base: `codex/sdev-336-05-clinic-signing`. Review and merge from the bottom upward, retargeting each next PR to `stage` after its predecessor merges. Do not merge a child into its predecessor branch.

| Order | Area | PR | Base |
| --- | --- | --- | --- |
| 1 | Eligibility checks and payer Tax ID settings | [99](https://github.com/Summit-EHR/summit-poc/pull/99) | `stage` |
| 2 | Intake packet PDF layout and readable coverage results | [100](https://github.com/Summit-EHR/summit-poc/pull/100) | `codex/sdev-336-01-eligibility-settings` |
| 3 | Intake phone, language, and required-field controls | [101](https://github.com/Summit-EHR/summit-poc/pull/101) | `codex/sdev-336-02-intake-packet-pdf` |
| 4 | Acquisition source persistence and review-step navigation | [102](https://github.com/Summit-EHR/summit-poc/pull/102) | `codex/sdev-336-03-intake-field-controls` |
| 5 | Reuse clinic drawings across consent fields | [103](https://github.com/Summit-EHR/summit-poc/pull/103) | `codex/sdev-336-04-acquisition-review` |
| 6 | Consent caption wrapping and existing PDF export refresh | [104](https://github.com/Summit-EHR/summit-poc/pull/104) | `codex/sdev-336-05-clinic-signing` |

The original pushed branch remains intact. No PR merge or deployment is part of this task.

## Review follow-up

Skip legacy artifact references without a numeric acceptance generation, preserving historical evidence and satisfying generation requirements at both refresh callers. New historical-generation regression passed within the 173-test focused run.

Independent code review and normal staged Biome hooks passed. All updated bases are ancestors of their heads; no application changes were lost during propagation. No typecheck, build, or browser validation was run locally. Changeset files remain absent per user instruction.

<!-- engineering-memory:change-description:end -->
