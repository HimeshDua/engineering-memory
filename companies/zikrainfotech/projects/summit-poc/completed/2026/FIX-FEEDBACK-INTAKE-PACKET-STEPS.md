<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "FIX-FEEDBACK-INTAKE-PACKET-STEPS",
    "title":  "Fix intake packet steps from feedback",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/feedback/intake-packet-steps",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\intake-packet-steps",
    "claimId":  "c12b2ead-510f-48a9-9756-8d05397b341e",
    "startedAt":  "2026-09-22T15:36:55.6610837+05:00",
    "updatedAt":  "2026-09-24T10:30:42Z",
    "completedAt":  "2026-09-24T10:30:42Z",
    "fixCount":  5,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Possible overlaps are the sdev-228 intake packet generation and retrieval branches and worktrees, which are merged feature work already on dev. This task is a distinct post-feedback fix to the intake packet steps and branches from current dev.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "89",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/89",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "fix/feedback/intake-packet-steps",
                          "title":  "fix(intake): act on SDEV-305 clinic feedback for the intake packet",
                          "updatedAt":  "2026-09-24T10:30:42Z",
                          "mergedAt":  "2026-09-24T10:30:42Z",
                          "closedAt":  "2026-09-24T10:30:42Z"
                      }
}
engineering-memory:metadata:end -->

# FIX-FEEDBACK-INTAKE-PACKET-STEPS: Fix intake packet steps from feedback

## Summary
<!-- engineering-memory:summary:start -->
Post-feedback fix to the intake packet steps. Scope and plan to be supplied by Himesh; local worktree and branch prepared 2026-09-22.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
SDEV-305 client feedback on the intake packet (reference recording https://cap.so/s/73t9qc4y47j1dhx): consent signing step shows all PDF pages in a grid and needs a two-column default with a reader on click plus a working back button; insurance step asks for Rx Group and Payer ID, does not auto-fill subscriber details from demographics, and extraction UI is off; payer id must be looked up automatically (Stedi) and eligibility fails because of payer id; patient ID card upload is needed and uploaded documents must appear in the patient record; documents tab images are broken on the post-intake detail page.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Eligibility: the CUSTOM payer marker is persisted as payerId and sent to Stedi as tradingPartnerServiceId; guards only cover the AI-extracted intake branch and the auto-run scheduler (convex/eligibility.ts 649-678, 739-746, 1983-1988), and payer search falls back to stediId which is not a trading partner id. Documents tab: intakes/[sessionId]/page.tsx CAPTURE_TYPES lists insurance_front/back while the wizard writes insurance_primary_front/back, and thumbnails load only on click. Patient linkage: documents.createByToken inserts sessionId only, never patientId. Insurance UX: payer id and Rx fields are asked directly, subscriber fields are not auto-filled although publicSession.patient is available in DocumentStep, extraction blocks the wizard synchronously and errors are swallowed. Signing: agreement-viewer renders every page with no visible-page state; Back to consent overview leaves navigationBlockedReason set.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- 2026-09-22: Plan written at docs/superpowers/plans/2026-09-22-sdev-305-intake-packet-feedback.md with 8 work items split into 4 stacked PRs targeting stage. Scope limited to the client feedback list; adjacent issues listed as out of scope. Awaiting Himesh self-review before implementation.
- 2026-09-22: Commits on this branch use author himesh@summit-ehr.com (Himeshz360) with trailer Co-authored-by: Himesh Dua <himeshdua22@gmail.com>, per Himesh. Gmail display name to be confirmed before the first commit.
- 2026-09-22: Himesh decided all eight work items ship on the single branch fix/feedback/intake-packet-steps as ONE pull request into stage. No stacked or separate PRs. The four parallel tracks are execution-only file-ownership lanes inside one worktree, not separate branches. One patch changeset for the whole PR.
- Two claims from the implementing agent were disproved on investigation and are recorded so they are not repeated: Radix components render fine in the happy-dom test harness (a bare Popover and Select both mount cleanly), and document-step.tsx was not the trigger for the hanging test. The real cause was a stale assertion that genuinely failed, whose failure path serialised the live DOM into the diff and exhausted memory. Rule learned: in this suite assert on booleans, never pass a happy-dom node to expect.
- Regression found in this branch, not yet fixed: src/lib/ai/schemas.ts dropped rxBin, rxPcn, rxGroup, copay and effectiveDate from the insurance card extraction schema and prompt, and field-matcher.ts dropped the copay matcher. The justification (nothing downstream reads them) was wrong: it only checked the coverage record. The staff Extracted Data tab on intakes/[sessionId]/page.tsx renders all five from session.extractedData, and field-matcher auto-filled clinic form copay questions. The client only asked to hide Rx Group from the patient form. Recommended fix: restore all five to the schema and prompt and restore the copay matcher, keeping them off the patient form. Awaiting Himesh go-ahead. Lesson: before removing a field, trace raw extracted data consumers, not just the persisted record.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Staff Documents tab (be4c8e3f6): document type label maps covered all 12 schema literals including insurance_primary/secondary sides, which the tab previously filtered out entirely; thumbnails render from an optional fileUrl; HEIC/HEIF get an icon tile instead of a blank image; convex.site added to CSP img-src. 2. Consent signing (776aba83e): two-page default with Show all toggle, in-app reader dialog reusing already-rasterised pages, field taps layered above the reader trigger so they do not open it, Back to consent overview now clears the navigation block, kiosk branch gets the same back affordance, four console.error lines removed.
2. 5. Removed the intake link bar from the session detail page (a93e33bc3), which also removed the brand gradient Himesh had flagged. 6. Intake document upload CORS (39b3dd722): the endpoint only accepted NEXT_PUBLIC_APP_URL as an origin, so a dev server on any other port got an opaque Failed to fetch; the dev allowlist naming ports 3000/3001 never ran because Convex executes functions with NODE_ENV=production. Added INTAKE_UPLOAD_ALLOWED_ORIGINS support mirroring REFERRAL_UPLOAD_ALLOWED_ORIGINS, set it to https://localhost:3003 on the dev deployment, and replaced the stale port list with a loopback host check. Changeset added. All 6 commits pushed.
3. 7. Browser-found fixes (2e889dec2, 3cf34d987): extraction-review header claimed the document could not be read while reading was still in flight; the subscriber relationship rendered a dead disabled "Self" box when the patient is the subscriber; the Edit control unmounted on click leaving fields editable with no way back, now an Edit/Done toggle; subscriber middle name rendered after date of birth, now ordered first, middle, last, date of birth.
4. 8. Payer address removed from the patient form (b1e8d5adc): it is the insurer claims address, not the patient address, yet choosing "subscriber is the patient" copied the patient home address into it and that wrong value reached the practice-data integration. Eligibility never reads it and the integration treats every part as optional. Subscriber Edit/Done toggle dropped, fields now plainly editable, date picker sized to match neighbouring inputs. 9. Consent overview removed (3eb3b1542): registration opens straight into the signing view; Back and Skip consent moved to the step navigation; a half-filled draft no longer blocks the step rail; the signing set is frozen when it loads; the unreachable reader dialog and its constants deleted. Kiosk branch keeps its overview.
5. 10. Registration header, sidebar and page frame matched to Himesh's design (summit-frisco-registration preview): design literals mapped to existing tokens by role; progress moved from sidebar to the existing IntakeProgressBar desktop row; sidebar scrolls with the page via a content-sized wrapper. Completed and left-for-staff step states omitted because the wizard has no step-completion data. 11. Subscriber block: heading and question merged so it no longer repeats three times per policy. 12. White band bug: Radix hidden native radio and checkbox inputs are position:absolute and the SidebarProvider scroll container was position:static, so they escaped its clipping and stretched the document to 1477px on a 1033px window; scroll then chained to the document and pulled the header off. Fixed by making the scroll container relative.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Patient intake wizard: document-step.tsx, insurance-coverage-step.tsx, signing-step.tsx, document-capture-flow.tsx, extraction-review.tsx, document-preview-tile.tsx, agreement-viewer.tsx, signing-flow.tsx. New pure helpers src/lib/intake/resolve-payer.ts and extracted-values.ts. AI extraction: src/lib/ai/schemas.ts, field-matcher.ts, src/app/api/ai/extract/route.ts.
- Staff dashboard: intakes/[sessionId]/page.tsx, patients/[patientId]/page.tsx, patients/_components/detail/payer-search.tsx. Backend: convex/eligibility.ts, convex/documents.ts, convex/lib/publicUploadCors.ts, convex/intakeUploadHttp.ts, convex/intakeEntryUploadHttp.ts, new convex/migrations/backfillDocumentPatientIds.ts. Config: next.config.ts CSP img-src, .env.example.
- Behaviour changed for patients completing an intake, for staff reviewing intake documents and eligibility, and for developers running a dev server on a non-default port.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- lint clean, typecheck clean, production build passed, 36 upload/CORS tests plus per-area suites passing, CORS preflight verified live: localhost:3003 and 3001 return 204 and an untrusted origin returns 403. Browser: intake detail page renders without the link bar. Outstanding: full browser verification of the four feature areas by Himesh.
- Browser verification 2026-09-22 on https://localhost:3003 as Dr. Sarah Chen. Patient intake: ID upload succeeds (was Failed to fetch before the CORS fix); extraction runs in the background with the form usable immediately and fills six fields marked green "Read from your card"; insurance step shows no Payer ID and no Rx fields; payer combobox returns Stedi results, selecting Blue Cross and Blue Shield of Texas sets provider, payerId 84980 and payerName together, and an unsupported payer renders aria-disabled with "Eligibility not supported"; subscriber auto-fills from demographics, Edit/Done toggles read-only correctly, relationship picker appears only for Someone else. Consent: two pages shown, reader dialog opens per page with live signature fields, Back to consent overview clears the navigation block. Staff: patient chart lists four linked documents with correct Identification and Consent labels and images load; intake Documents tab shows ID Card (combined) with images and no link bar; eligibility correctly refuses to run before submission. Production build passed.
- Pre-existing issue found and NOT caused by this branch: on the Re-sign path the consent document stays on "Loading document..." indefinitely with no error. Confirmed by A/B - the committed pre-change signing-step.tsx hangs identically after clicking Review consent documents from Re-sign. First-time signing rendered fine earlier in the same session. Needs its own investigation. Tests after the consent change: signing-retry 23 pass, agreement-viewer 6 pass, signing-identity 5 pass, lint and typecheck clean, production build compiled successfully.
- Process miss owned: commit b1e8d5adc (payer address and Edit/Done removal) was pushed after lint and typecheck only, without running the insurance suites, and left two failing tests on the branch (insurance-coverage-defaults and insurance-coverage-state). Both fixed locally with a third (patient-step-controls) updated for the sidebar redesign. Now passing: coverage-state 16, defaults 8, step-selection 16, patient-step-controls 9, wizard 2, signing 23, intake lib 83; lint and typecheck clean; production build compiled. These fixes are uncommitted pending Himesh approval.
- Commit 28a5e83 pushed to PR 89; worktree clean. Focused intake coverage, upload CORS, and migration tests passed (33 total); edited-file Biome check and git diff check passed. No typecheck, build, or browser validation run for this follow-up.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-22T15:36:55.6610837+05:00 — Task claimed.
- 2026-09-22T15:37:13.3253138+05:00 — 2026-09-22: Created worktree .worktrees/intake-packet-steps on branch fix/feedback/intake-packet-steps from origin/dev (baa46bca3). Copied .env.local and certs/ from the main checkout, ran bun run setup and bun install. Awaiting plan from Himesh before any code changes.
- 2026-09-22T15:53:13.0699058+05:00 — 2026-09-22: Rebased branch base from dev to origin/stage (fbbbd0ebf) per Himesh; branch now tracks origin/stage. Planning phase: curating code map and implementation plan for review before any code change.
- 2026-09-22T16:05:01.9265942+05:00 — 2026-09-22: Implementation started on Opus 5. Four teammates running in parallel with file ownership: A=convex/eligibility.ts+documents.ts (items 1,6), B=intake insurance components (items 2-5), C=dashboard documents tab (item 7), D=signing components (item 8). Worktree git identity set to Himeshz360 <himesh@summit-ehr.com>. No commits authorized yet.
- 2026-09-22T18:50:24.2141250+05:00 — 2026-09-22: Pushed 4 commits to origin/fix/feedback/intake-packet-steps. IMPORTANT: the local branch had upstream origin/stage (created with git worktree add -b from origin/stage), so a bare git push would have pushed directly into stage; pushed explicitly with HEAD:refs/heads/fix/feedback/intake-packet-steps and upstream is now the correct remote branch. No PR created. Changeset and browser verification still outstanding.
- 2026-09-22T19:28:46.4376871+05:00 — 2026-09-22: Handoff state. Six commits on fix/feedback/intake-packet-steps, all pushed, working tree clean, changeset added, no PR opened (Himesh opens it explicitly). Dev servers left running: Next on https://localhost:3003 and convex dev against dev:beloved-reindeer-818. Outstanding for Himesh: browser verification of the four feature areas; rotate credentials he pasted into chat; check whether anything else in .env.local was reset (CONVEX_DEPLOYMENT had been overwritten with the placeholder "add your own" and was restored). Not run anywhere: the backfillDocumentPatientIds migration.
- 2026-09-22T23:39:28.9956122+05:00 — 2026-09-22: Draft PR opened against stage: https://github.com/Summit-EHR/summit-poc/pull/89 (draft because the pushed head still carried two failing tests). Pre-ship cleanup in progress: all 380 comment lines added by this branch removed across 28 files (functional biome-ignore directives kept), lint and typecheck clean after; a teammate is trimming redundant tests and duplicated code. Per Himesh, .changeset/sdev-305-intake-packet-feedback.md removed and .env.example and next.config.ts reverted to stage (the INTAKE_UPLOAD_ALLOWED_ORIGINS env var is still read by code but no longer documented; convex.site dropped from CSP img-src, no visible effect because storage URLs are served from convex.cloud). Local cleanup not yet committed or pushed.
- 2026-09-23T14:13:23.4776211+05:00 — Task resumed.
- 2026-09-23T14:20:42.1604441+05:00 — Reviewing PR 89 scope and reviewer findings; focused fixes and checks are complete locally, awaiting commit and push.
- 2026-09-24T10:30:42Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Acts on the SDEV-305 clinic feedback about the patient intake packet: what patients are asked for, how consent signing works, and what staff can see afterwards.

## For patients

- **Insurance asks for much less.** The payer id and pharmacy fields are gone, and so is the payer address, which is the insurer's claims address that patients cannot know. The insurer is matched from the card photo, subscriber details come from the patient record, and card reading runs in the background so the form is usable immediately. Values read from the card are marked so patients know what to check. Review waits for the card read before saving, with an explicit manual-entry option.
- **Consent opens straight into the document.** The overview card in front of it is removed. Two pages show by default with a control for the rest, a page can be opened full size and signed from there, and a half-finished signature no longer traps the patient in the step.
- **Registration layout matches the new design.** New header, sidebar and page frame, with progress moved above the form card. Every colour maps to existing tokens, so clinic theming still applies.
- **Uploads fail loudly instead of silently,** with a retry that does not force a retake.

## For staff

- **Uploaded insurance cards now appear on the intake Documents tab.** The tab filtered on `insurance_front` while the wizard writes `insurance_primary_front`, so every card was dropped. Thumbnails render on load, and iPhone HEIC photos show an icon instead of a blank tile.
- **Eligibility no longer fails on the payer id.** Typing an insurer name stored the literal `CUSTOM` marker as the payer id and sent it to Stedi, which rejected it. The id is now normalised on every path, and readiness reports "select a payer" before any call is made.
- **Intake documents are linked to the patient** on insert, matching the QR and staff upload paths.

## Deploy notes

- **Backfill.** `convex/migrations/backfillDocumentPatientIds` links existing intake documents to their patient. It is paginated and idempotent. `dryRun` scans all pages and reports the total pending count; run it before `run`. It has not been run anywhere yet.
- **New optional env var `INTAKE_UPLOAD_ALLOWED_ORIGINS`** (Convex). A comma-separated list of extra browser origins allowed to upload intake documents. Configure it explicitly for a dev server whose origin differs from `NEXT_PUBLIC_APP_URL`. The shared upload origin policy remains unchanged; production uses the app URL as before.

## Not in this PR

- **Completed and "left for staff" step states** from the design. The wizard does not record which steps are finished, and inferring it could mark a skipped step as done.
- **Removing plan name, plan type and payer phone from the patient form.** Proposed and agreed in principle, pending billing confirmation that the practice system does not expect them from intake.
- **Pre-existing:** on the consent Re-sign path the document can stay on "Loading document". Reproduced on the pre-change code too, so it is not introduced here.

## Testing

Earlier branch verification passed lint, typecheck, production build, affected suites and browser checks. For the latest follow-up commit, focused intake coverage, upload CORS and migration tests pass, as do edited-file Biome and diff checks. PR CI is the next check for the pushed head.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/89?ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792693993&installation_model_id=432349&pr_number=89&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F89&signature=9c9cde7223c6597a7d39cfcb1a1c4525533eb3ea21d49cb79091a9ce9f6d858f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
