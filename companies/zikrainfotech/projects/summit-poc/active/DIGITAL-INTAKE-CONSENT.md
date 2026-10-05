<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "DIGITAL-INTAKE-CONSENT",
    "title":  "Digital intake consent forms",
    "status":  "change_open",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/digital-intake-consents",
    "worktree":  "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-poc\\.worktrees\\digital-intake-consents",
    "claimId":  "89c090fc-10c2-4d18-a85d-67b53ef997ef",
    "startedAt":  "2026-09-22T23:43:00.7085107+05:00",
    "updatedAt":  "2026-10-05T15:05:32.2319043+05:00",
    "completedAt":  null,
    "fixCount":  19,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "New all-template digital consent scope; existing SDEV-227 and intake feedback work remains distinct.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "90",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/90",
                          "state":  "open",
                          "isDraft":  false,
                          "sourceBranch":  "feat/digital-intake-consents",
                          "title":  "Replace PDF consent templates with digital page signing (ignore)",
                          "updatedAt":  "2026-09-25T16:32:33Z",
                          "mergedAt":  null,
                          "closedAt":  null
                      }
}
engineering-memory:metadata:end -->

# DIGITAL-INTAKE-CONSENT: Digital intake consent forms

## Summary
<!-- engineering-memory:summary:start -->
Digital intake consent work was split into Summit POC PRs 91 font bundling, 92 digital consents, 93 legacy PDF consent removal, and 94 documentation. All four PRs are merged as of 2026-09-25; PRs 91-93 merged into stage, while PR 94 merged into feat/remove-legacy-pdf-consents after PR 93 had already merged. Its five documentation edits are absent from stage and need a new docs PR targeting stage. PR 90 remains open as a superseded ignore PR; the user explicitly directed that it be left untouched. Follow-ups remain for an explicit signing-date field flag and consent-data retention when removing a single intake.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Saving a digital consent draft invalidates the active published template, blocking new intake assignments; editing older templates silently removes unsupported questions and fields.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The first digital editor used mutable draft content as the intake-ready source and normalized older template content without preserving unsupported elements. The initial signed-copy renderer flattened disclosure text and omitted a dedicated patient-information block; commit 67c0eaad6 added patient details, headings, and page footers, while layout parity remains under work.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Keep published consent content separate from editable draft content. Require review before old editor content is removed.
- Keep only generated signed PDFs; consent templates are digital pages. Each signer is No signature, Required, or Optional per page. Patients confirm each page and can finish while clinic cosign remains pending.
- Use Save draft and Publish. Keep patient-entered Date as a one-click input and remove unrequested consent-editor field type and add-to-page controls.
- PR 90 review decision: create fresh digital consent templates and assign those to new intakes. Existing legacy intake sessions and template content will not be migrated or reused.
- 2026-09-25 PR-size reduction: user approved deleting legacy PDF signing code orphaned by the PR (use-prepared-consents, upload-signed-document, prepare-consent-pdf, stamp-signatures + tests), removing docs/plans/digital-intake-consent-plan.md, and full test cleanup (helpers/tables plus cross-layer duplicate removal). Font churn kept (revert adds lines). Skipped: unused digitalConsentResponses schema fields, cosigned evidence branch, extractErrorCode swap, editor-vs-backend validation merge (would change behavior or data compatibility).
- 2026-09-25: The user said to ignore PR 90. Leave it open and untouched; the closing step is dropped from the handoff.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Preserved the last published consent revision while edits remain a draft; new intake assignments use the published snapshot until Publish.
2. Added explicit legacy-content migration review, accurate draft previews, and publish retry state; restarted the dev stack after clearing stale Next cache.
3. Packet editor published-consent badge now reads Consent; focused label test passes.
4. Bundled local fonts for worktree development in 744be234f.
5. Delivered digital-only consent signing and generated signed artifacts in 492b3c831, packet readiness in edbb98950, and the page-based editor and PDF-template removal in 77b1eccb3.
6. Committed consent-flow stabilization in f43f183d1: published revision isolation, legacy migration review, retry and error handling, and editor simplification.
7. Formatted generated digital consent copies with visible patient details, optional MRN and patient account, section hierarchy, signing times, and page footers.
8. Commit 67c0eaad6 added patient information, section headings, signed timestamps, and patient/page footers to the generated signed copy.
9. Patient consent step now opens the first pending section on entry or resume and advances focus to the next pending section after successful confirmation.
10. Simplified patient consent accordion to one controlled open page; preserved resume and next-pending behavior while removing array merge logic.
11. Blank patient consent dates now fill with the current local date on click; manual date changes remain available and existing values are preserved.
12. Made consent template date controls a compact inline row with an accessible editable label; retained required and add/remove controls.
13. Moved consent template date controls below signer settings in the right sidebar; kept the editable label and required toggle in a compact layout.
14. Aligned clinic consent signing header and content widths; tightened template/page spacing and moved section sign action to a right-aligned footer.
15. Removed dead PDF-to-digital import helper/hook and their tests; removed branch-added comments and lint suppressions; consolidated duplicate date-question updates in the consent editor.
16. Addressed PR 90 digital-only feedback: unsigned page confirmation without guardian details, shared conditional-question visibility, shared artifact acceptance validation, shared editor error parsing, clinic role page filter, removed unused cutover field, and replaced blank legacy editor with a new-template path.
17. PR 90 new review: moved browser consent-question helpers into portable src/lib; extracted digital consent endpoints, artifact actions and PDF rendering, template lifecycle and assignment loading, intake submission consent gating, packet consent selection, and token document listing into operation-named model functions. Root consent API files now keep endpoint registrations and validators. Reverted PR-only changes to orphaned legacy PDF viewer files; retained required signed-artifact and packet PDF utilities.
18. Dev consent confirmation failed because deployment exposed old signer validator and Convex bundling imported React PDF yoga through shared font module. Separated PDF-lib font embedding and synced dev deployment; live acceptPage and acceptPatientPage contracts now include unsigned. Focused PDF and unsigned acceptance tests passed.
19. 2026-09-25 review fixes across the split PRs. PR 91: the closing wordmark is back to fontWeight 600, plus a changeset. PR 92: replaced signed copies are labeled in the Consents tab; seeded dev consents are published as digital definitions; Accept all keeps explicit answers and fills only signing dates, including Date of consent and Consent date labels; a minor without a guardian can accept optional-signature sections; patient and org purge plus the offboarding export cover digitalConsentResponses and mark images; changeset added; docs moved out. PR 94: guide text matches the Sign here, Initial here, and Accept all controls and the new-page signer defaults. Answered with no change: legacy v1 sessions and PDF-only templates (the user is deleting all old PDF consent data from production before release), submission not waiting for the signed PDF (intended; lock-in test added), dev-only placeholder seeds, and PR size (Greptile withdrew on 92 and 93).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Consent template editor and library, packet editor, patient signing, clinic cosigning, Convex consent assignments and evidence, PDF artifact generation, tests, and intake/consent guides.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 135 focused tests passed. Targeted Biome and git diff check passed. Next and Convex resumed after cache clean.
- The packet-badge focused test passed with 2 tests. Intermediate consent work had 127 then 135 focused tests pass with scoped Biome and diff checks; these are earlier snapshots, not a current full-branch verification.
- Focused digital consent PDF and backend tests: 17 passed; Biome on four touched files and git diff check passed.
- Focused consent flow tests: 6 passed; Biome on changed TSX files and git diff check passed.
- Focused consent flow tests: 6 passed; Biome and git diff check passed for simplified accordion.
- Focused consent and local-date helper tests: 9 passed; Biome and git diff check passed.
- Biome check for consent-editor.tsx and git diff --check passed; no browser validation was run.
- Targeted Biome check and git diff --check passed for sidebar date move; no browser validation run.
- Targeted Biome check and git diff --check passed for clinic signing layout; browser validation was not run.
- Targeted Biome check passed on 22 TypeScript files; focused digital consent tests passed (62 direct tests plus isolated signing retry suite); staged diff check passed. No typecheck, build, or browser validation run.
- Biome passed on seven touched code files, git diff --check passed, consent template/editor model tests passed (131), and agreement viewer wrapper tests passed with no image layout warnings. Branch-added comment scan found zero lines.
- PR 90 focused tests: 51 passed across digital acceptance, PDF artifact, editor model, consent flow, and packet reference suites. Targeted Biome and git diff --check passed. No typecheck, build, or browser validation run.
- PR 90 architecture refactor: focused seven-suite run passed 311 tests; post-move consent/model tests passed 141, documents/intake/PDF tests passed 175, and renderer-specific tests passed 22. Targeted Biome passed on 46 changed TypeScript files and git diff --check passed. No typecheck, build, or browser validation run.
- Editor field restoration: 28 model tests, 16 definition tests, 26 acceptance tests, 3 batch tests, and 19 patient interaction tests passed in focused runs. One interaction setup timeout passed on retry with more setup time. Scoped Biome and whitespace diff checks passed. Independent review caught and fixed full-name mark trimming and optional empty-name handling. No typecheck build browser validation deployment commit or push performed.
- Full-name and checkbox quick actions: 22 focused DOM interaction tests passed with 113 assertions; scoped Biome and git diff whitespace checks passed. Independent source review found no defects. No typecheck build browser validation commit or push performed.
- 2026-09-25 PR-size reduction, uncommitted: lint, typecheck and bun run build passed; convex tests 507/507. src tests pass individually; combined-run failures come from existing convex/react mock leaks in untouched files. Browser check on dev: consent new -> save draft -> /edit -> publish -> detail; preview sheet; patient Accept all with signature capture; date click-fill propagation; clinic cosign section confirmed. Net vs pushed PR: +2991/-13265 (added 13386 / deleted 14402 vs merge-base; was 14658/5400).
- 2026-09-25: Before merge, lint and typecheck passed on each branch. PR 92: 643 focused tests. PR 93: 259 tests and CI Checks including build. Branch 2 before the split: 658 tests and bun run build. Greptile passed on 92 (5/5), 93, and 94. Browser check ran on the combined branch before the split: editor save, publish, and preview; patient Accept all with signature; date autofill; clinic cosign. The later Replaced badge and the Accept all rule changes were not browser-verified.
- 2026-09-25 memory refresh only: inspected authored Git commits, current stage and docs branch file diff, and live GitHub PR states. No new tests, typecheck, build, or browser validation were run during this refresh.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-22T23:43:00.7085107+05:00 — Task claimed.
- 2026-09-23T19:20:13.2146012+05:00 — Task resumed.
- 2026-09-23T22:15:03.1746106+05:00 — Fixed signed-copy retry with bounded server jobs and clinic fallback for patient-only consents; required drawn marks for optional clinic signing, mapped signing errors to user copy, and preserved changed clinic field answers. Focused 127 tests, scoped Biome, and diff whitespace checks passed. No typecheck, build, browser validation, commit, or push.
- 2026-09-23T23:08:18.5931974+05:00 — Today five branch commits were authored: 744be234f, 492b3c831, edbb98950, 77b1eccb3, and f43f183d1. HEAD is two commits ahead of origin/feat/digital-intake-consents; no push or PR creation is evidenced.
- 2026-09-23T23:08:25.1948083+05:00 — Next and Convex were stopped at user request after the cache clean and local run. At this snapshot PDF artifact formatting and patient-header parity is still open; src/lib/pdf/digital-consent-artifact.ts and its test have local uncommitted edits.
- 2026-09-23T23:09:32.7718761+05:00 — A newer commit 67c0eaad6 now follows f43f183d1. Local origin/feat/digital-intake-consents matches HEAD at this snapshot; live remote state was not queried. PDF artifact generator and tests, plus Convex artifact actions, still have uncommitted edits under active work.
- 2026-09-24T00:45:02.1174185+05:00 — Committed and pushed all current worktree changes to origin/feat/digital-intake-consents at 57a223852; local and remote HEAD match and worktree is clean.
- 2026-09-24T01:02:01.2422671+05:00 — Committed and pushed cleanup as b1780e55e to origin/feat/digital-intake-consents. Local and remote HEAD match; worktree clean.
- 2026-09-24T15:14:40.2779251+05:00 — CI repair: explicit consent action result types broke the Convex generated-API inference cycle; corrected narrow consent types and refreshed PDF-era tests for digital snapshots. Full suite 7861 pass, 0 fail; lint and typecheck pass on current branch source with branch dependencies. Changes remain local and uncommitted.
- 2026-09-24T20:17:49.1664352+05:00 — PR 90 review changes remain local and uncommitted on feat/digital-intake-consents. No push or PR review replies performed. Existing intake documentation remains because it describes the current digital workflow.
- 2026-09-24T20:36:07.8593819+05:00 — PR 90 digital consent review fixes committed as 3773cc157 on feat/digital-intake-consents. Worktree clean and branch ahead of origin by one commit. User narrowed delivery to commit only; no push performed.
- 2026-09-24T20:43:00.3264198+05:00 — PR 90 review commit 3773cc157 pushed to origin/feat/digital-intake-consents. GitHub remote ref verified at 3773cc15773c7ace8585af7e72e954e9e776ef66. Local worktree clean and tracking branch synchronized.
- 2026-09-24T21:05:34.8935352+05:00 — New PR 90 feedback fixes remain local and uncommitted on feat/digital-intake-consents. No push or PR replies performed. Existing old PDF modules predate PR and remain for a separate dependency-aware cleanup.
- 2026-09-24T22:09:10.4205334+05:00 — Committed and pushed digital consent module refactor with Convex font bundle fix as 4564cb4c9. Focused consent, intake, document, and packet tests passed (327 total); Biome and deployed dev unsigned signer contract were verified.
- 2026-09-25T17:00:50.8674117+05:00 — Restored requested editor initials checkbox and full-name authoring with individual required/optional controls. Existing dates and signer roles remain. Editor preserves supported fields and valid requirements on reopening. Independent review identified full-name whitespace normalization mismatch; fixing action evidence normalization with focused regression coverage. Local work only; no commit or push requested.
- 2026-09-25T17:03:48.9999348+05:00 — Final full-name follow-up treats optional whitespace-only input as omitted while retaining required-name and length validation. Scoped editor fields are implemented; other editor capabilities unchanged. Ready for user review as uncommitted local changes.
- 2026-09-25T17:05:59.1493195+05:00 — Side conversation change: intake consent sections now start expanded and remain collapsible. Reusable signature and initials state now lives in IntakeWizard so separate consent steps can Apply signature with one click without drawing again. Cache remains in memory and clears for a new intake or changed patient/representative; stale callbacks cannot restore a previous signer drawing. Targeted verification: 20 consent interaction tests, 18 intake step-selection tests, 3 live-signing identity tests passed after allowing dependency startup time; initial harness runs timed out. No typecheck, build, browser validation, commit, or push performed.
- 2026-09-25T17:11:23.7908161+05:00 — Added patient quick actions Apply full name and explicit Check all boxes using existing field-change and draft-save paths. Existing names and clinic-role fields are preserved; no acceptance happens until Agree and continue. Mobile footer wraps the additional actions. Focused DOM regressions and independent source review underway.
- 2026-09-25T17:16:33.1615508+05:00 — Polished consent editor field controls into compact bordered groups with type icons, action-based Add field menu, visible Required/Optional switches, aligned label inputs and remove buttons. Kept all field model and persistence behavior unchanged. Scoped Biome passed; source review and whitespace checks used, without browser validation or broad checks.
- 2026-09-25T17:36:11.0893326+05:00 — User cancelled the separate final signing step; removed that redesign while preserving earlier edits. Moved shared quick-fill actions inside applicable accordion sections with explicit apply-to-all labels; footer contains navigation and save status. Existing blank-only filling and patient targeting preserved. Updated patient workflow documentation. Focused interaction suite passed 23 tests and 126 assertions; scoped Biome, diff checks and independent source review passed. No typecheck, build, browser validation, commit or push performed.
- 2026-09-25T17:43:20.2735673+05:00 — Simplified patient consent UI while retaining accordion behavior and per-field edits. Replaced repeated bulk actions with one Accept all control that fills blank supported patient fields and acknowledgements, reuses captured signature and initials or stages missing capture before changing drafts. Cancellation leaves entries unchanged; dependent dates fill in the same click; existing values and nonpatient fields preserved. Authoritative agreement submission remains Continue. Reduced header text and spacing, responsive field grid, readable prose and no duplicate redraw link. Fixed misleading Applied status when no name could be filled. Updated workflow docs. Final focused interaction suite passed 28 tests and 160 assertions; scoped Biome, diff checks and independent source review completed. No typecheck, build, browser validation, commit or push.
- 2026-09-25T17:49:34.3022517+05:00 — Combined patient consent actions into one bottom Accept all on mobile and desktop. It fills supported fields, stages missing drawings, then validates required responses and submits using fresh images and updated page acceptance state. Removed duplicate header fill button and updated workflow documentation. Focused interaction verification in progress.
- 2026-09-25T17:50:41.7079852+05:00 — Combined footer Accept all verified with 29 focused interaction tests and 159 assertions, all passing. Scoped Biome and diff checks passed. Independent source review found no actionable issues. Required manual answers block progression; cancellation before final drawing capture leaves fields unapplied. Changes remain local.
- 2026-09-25T17:53:08.7025802+05:00 — Compacted patient consent controls after inspecting supplied date/sign screenshot: inline date labels, 36px field heights, wrapping short action rows, tighter checkbox and choice spacing. Kept accordion and validation behavior. Scoped Biome and diff checks passed; targeted interaction test could not load due to missing local style-to-object dependency. No browser checks, commit, or push.
- 2026-09-25T17:56:24.1652078+05:00 — Committed current consent UI, editor and intake layout changes as 9837305ff using configured human identity, and pushed feat/digital-intake-consents including preceding a19f33782. Scoped Biome passed on nine changed source files; commit hook and diff checks passed. Latest interaction test attempt was blocked by missing local style-to-object dependency.
- 2026-09-25T18:05:56.3663261+05:00 — Manual patient consent entries now fill matching blanks within the current template. Blank date clicks propagate today; typed dates and names propagate on blur; signatures and initials propagate after capture or cache reuse; checked boxes fill unanswered visible acknowledgements and patient checkboxes. Existing values, explicit unchecked answers, DOB, hidden questions, and clinic fields are preserved. Manual changes do not advance intake. Source review caught and fixed premature typed-year propagation; focused interaction verification pending.
- 2026-09-25T18:07:23.6290630+05:00 — Manual matching-field fill verified:39 targeted interaction tests passed with251 assertions, scoped Biome and diff checks passed. Tests cover date commit/click, signatures/initials cache and capture, checkbox acknowledgements, full-name blur, existing data preservation and no auto navigation. Earlier local dependency blocker is no longer present. No commit or push requested for these changes.
- 2026-09-25T18:08:36.4767678+05:00 — Final focused verification after independent review: 39 tests passed with 257 assertions. Strengthened provider and staff exclusion assertions against actual submitted field answers. Scoped Biome and diff checks passed. Changes remain local.
- 2026-09-25T18:11:47.3469963+05:00 — Committed manual matching-field autofill, regression tests and documentation as 3b97f561e using configured human Git identity and pushed feat/digital-intake-consents. Commit hook and diff checks passed. Three pre-existing consent route layout edits remain uncommitted and were not included in this scoped change.
- 2026-09-25T18:30:05.5838777+05:00 — Reviewed Greptile PR90 comments. User clarified individual checkboxes and acknowledgements should remain independent; only Accept all checks all statements. Removed manual checkbox propagation. Date fix tracks which date source autofilled each target so a changed source updates its copies while preserving manual edits, existing dates, DOB and hidden/clinic fields. Tracking resets on assignment/revision and does not overwrite restored values. Updated docs and regression tests; final focused checks in progress.
- 2026-09-25T18:30:40.3063731+05:00 — Both PR90 feedback fixes verified: 41 focused interaction tests passed with 353 assertions; scoped Biome and diff checks passed. Independent review found no actionable issues. Fixes remain local; no commit, push or GitHub review reply requested.
- 2026-09-25T18:45:14.9867434+05:00 — 2026-09-25: Started shrinking PR 90 (+14658/-5400, 137 files) by removing unnecessary lines without changing consent/intake UI, UX, editor, or behavior. Uncommitted WIP (date autofill tracking, publish redirect) is preserved.
- 2026-09-25T20:04:16.5258517+05:00 — 2026-09-25: Size-reduction refactors applied in the worktree, uncommitted: signing UI helpers; shared consent persist hook and preview; backend validator/helper dedupe; test fixture builders and test.each tables; interaction test moved to an isolated suite. Deleted PR-orphaned legacy PDF consent stack: page designer, field placement, agreement viewer, signing-flow, editor-to-pdf engine, stamp-signatures, prepare-consent-pdf, pagination/geometry/document libs. sanitizeForWinAnsi moved to src/lib/pdf/win-ansi.ts. Independent verification running.
- 2026-09-25T20:34:01.1289802+05:00 — 2026-09-25: Committed bd14b675c (size reduction + pending intake consent changes) and pushed to feat/digital-intake-consents; PR 90 is now +13386/-14402 across 175 files (was +14658/-5400, 137 files).
- 2026-09-25T21:37:11.9989151+05:00 — 2026-09-25: Split into stacked PRs at user request: 91 fonts (base stage), 92 digital consents (base 91), 93 legacy PDF removal (base 92). Force-push to PR 90 was blocked; user chose new PRs, so PR 90 remains at bd14b675c with the combined change. Local backup branch backup/digital-intake-consents-pre-split points at bd14b675c.
- 2026-09-25T23:04:14.3728040+05:00 — 2026-09-25 handoff. (1) PR 94 merged into feat/remove-legacy-pdf-consents, NOT stage: PR 93 merged first and GitHub did not retarget PR 94. The 5 doc files (both consent guides, intake-wizard.md, intake-management.md, CLAUDE.md) are missing from stage and need a new docs PR into stage. (2) Close PR 90. (3) Follow-ups: an explicit signing-date flag in the consent editor instead of label matching; a retention decision on whether removing a single intake from a patient should delete its consent data. (4) Local cleanup: backup branch backup/digital-intake-consents-pre-split; worktrees digital-consents, remove-legacy-pdf-consents, digital-consent-docs, bundle-worktree-fonts; the dev server still runs from the digital-intake-consents worktree.
- 2026-09-25T23:13:48.9068354+05:00 — 2026-09-25 correction to earlier handoff: do not close or update PR 90; the user explicitly said to ignore it. GitHub confirms PRs 91-94 merged. PR 94 targeted feat/remove-legacy-pdf-consents, and current stage has different content in all five PR 94 files, so documentation still needs delivery to stage.
- 2026-10-05T15:05:32.2319043+05:00 — Task rebound: summit-poc moved from the Windows checkout to WSL on 2026-10-05; same branch, worktree recreated at the same commit with its uncommitted changes re-applied
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

Consent templates used to be uploaded PDFs with signature boxes placed on the page. This PR replaces them with digital consents written directly in Summit.

**Writing a consent.** Clinic admins write each section in an editor, choose who has to sign it (patient, provider, or staff), and add fields such as date, initials, checkbox, or full name. They can save a draft, preview what the patient will see, and publish. Publishing creates a new version, so intakes that already have a consent assigned keep the version they started with.

**Signing during intake.** Patients read each section and select **Accept all**. It fills their name, today's date, and their signature or initials into any empty fields, then saves the consent. The patient draws their signature once and it is reused. Questions that need a personal answer still have to be answered by hand and are highlighted if missed. Entering a date fills the other empty date fields in that consent, and if the patient later changes that date, the copied dates follow. Checking one checkbox does not check the others; only Accept all does that.

**Clinic signing.** After the patient finishes, providers or staff sign the sections assigned to them from the intake's cosign page.

**Signed copy.** Once everyone has signed, Summit generates a signed PDF for the patient record and the intake packet export.

The surrounding intake steps are also tidied up: registration, insurance questions and payer lookup, document review, and step navigation.

## What was removed

The old PDF consent system is gone: the page designer, signature field placement, the PDF signing flow, the editor-to-PDF engine, and signature stamping, together with their tests. Nothing used them after the switch to digital consents. The one helper the reputation report still needs now lives in `src/lib/pdf/win-ansi.ts`.

That cleanup, plus consolidating repeated code and test setup, is why this PR deletes more lines than it adds.

## How it was checked

- Lint, typecheck, and the production build pass.
- Backend tests pass: 507 across the consent, intake, document, and packet suites.
- Frontend tests pass file by file. Running them all in one batch produces 10 failures from existing tests that mock `convex/react` without isolation; none of those files are changed here.
- Checked in the browser against a dev deployment:
  - Creating a consent, saving a draft, editing it, publishing, and previewing it.
  - Completing patient signing with a drawn signature and Accept all.
  - Date autofill across a multi-section consent.
  - Signing a section from the clinic cosign page.

## Known issue, not from this PR

The cosign page logs a React warning about a link nested inside another link. It comes from the dashboard breadcrumb, which this PR does not touch.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/90?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792833657&installation_model_id=432349&pr_number=90&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F90&signature=488f1fc0d87404b2c82b52b71fb4a314ae2cc056ab16087a25c27623c6ae5ec7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
