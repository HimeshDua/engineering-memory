<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "DIGITAL-CONSENTS-STACKED",
    "title":  "Digital consents feature, stacked on font bundling",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "feat/digital-consents",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\digital-consents",
    "claimId":  "50f164cf-fb16-4e2b-8d15-a553a677b713",
    "startedAt":  "2026-09-25T21:36:07.5208819+05:00",
    "updatedAt":  "2026-09-25T17:41:54Z",
    "completedAt":  "2026-09-25T17:41:54Z",
    "fixCount":  2,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Replaces PR 90 (DIGITAL-INTAKE-CONSENT) at user request: same digital consent feature split from font bundling (BUNDLE-WORKTREE-FONTS, PR 91) and legacy PDF removal (REMOVE-LEGACY-PDF-CONSENTS). User chose a new PR stacked on 91 instead of rewriting PR 90.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "92",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/92",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "feat/digital-consents",
                          "title":  "Replace PDF consent templates with digital consents",
                          "updatedAt":  "2026-09-25T17:41:54Z",
                          "mergedAt":  "2026-09-25T17:41:54Z",
                          "closedAt":  "2026-09-25T17:41:54Z"
                      }
}
engineering-memory:metadata:end -->

# DIGITAL-CONSENTS-STACKED: Digital consents feature, stacked on font bundling

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- 2026-09-25 review triage (abdullahz360, from PR 90). (1) Patient submission not waiting for the signed PDF is intended: the artifact is generated right after patient pages complete, and packets exclude it until complete. Add a lock-in test only. (2) Seeded consents have no digital definition: dev-seed only, same gap on stage. Fix by seeding a published one-page definition. (3) Legacy v1 or no-version snapshot sessions: genuine. Signing and cosign crash, and re-prepared packets drop legacy signed PDFs. Fix with a soft-fail empty source map for non-v2 sessions and a legacy evidence fallback for non-v2 sessions only. The plan-file and orphaned-module comments are already addressed by the split (plan removed; PR 93 removes the legacy modules).
- 2026-09-25: User will delete all old PDF consents and PDF-era data from production before release, so no legacy compatibility is needed. That rules out a v1 or no-version session fallback and a PDF-to-digital conversion path; the Greptile P1s on legacy sessions and PDF-only templates get an explanation instead. In scope: seeded dev consents get published digital definitions, a lock-in test that submission does not wait for the signed PDF, and marking superseded signed copies as Replaced in the intake Consents tab.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 2026-09-25: Commit 2a648d2cf. Consents tab marks replaced signed copies (consentCopyStatus helper; Replaced badge, current copies first). Seeded consents published as one-page digital definitions (seedConsentDigitalDefinition helper, backfill, updateDefaultSeededConsent rebuild). Lock-in test: submit does not wait for the signed PDF. Merged PR 91 into 92 (4e9e84814) and 92 into 93 (c601d4251); all pushed. Replied on the Greptile threads. Not browser-verified: the Replaced badge.
2. 2026-09-25: Commit 61003b880. Accept all keeps explicit answers and fills only signing-date entries (label-based isSigningDateQuestion). A minor without a guardian can accept optional-signature sections. Patient and org purge plus offboarding export now cover digitalConsentResponses and mark images (by_org index added). Commit e83321284 adds a minor changeset and moves the docs out to PR 94. PR 91 merged by abdullahz360, and PR 92 now targets stage. Replied to the Greptile and abdullahz360 threads. Open follow-ups: an explicit signing-date flag, and retention of consent data when a single intake is removed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-25T21:36:07.5208819+05:00 — Task claimed.
- 2026-09-25T17:41:54Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

Consent templates used to be uploaded PDFs with signature boxes placed on the page. This PR replaces them with digital consents written directly in Summit.

**Writing a consent.** Clinic admins write each section in an editor, choose who has to sign it (patient, provider, or staff), and add fields such as date, initials, checkbox, or full name. They can save a draft, preview what the patient will see, and publish. Publishing creates a new version, so intakes that already have a consent assigned keep the version they started with.

**Signing during intake.** Patients read each section and select **Accept all**. It fills their name, today's date, and their signature or initials into any empty fields, then saves the consent. The patient draws their signature once and it is reused. Questions that need a personal answer still have to be answered by hand and are highlighted if missed. Entering a date fills the other empty date fields in that consent, and if the patient later changes that date, the copied dates follow. Checking one checkbox does not check the others; only Accept all does that.

**Clinic signing.** After the patient finishes, providers or staff sign the sections assigned to them from the intake's cosign page.

**Signed copy.** Once everyone has signed, Summit generates a signed PDF for the patient record and the intake packet export.

The intake registration sidebar, progress bar, step navigation, and review step are also updated to fit consent signing.

## How this PR is split

This work is split into three stacked PRs so each one is easier to review:

1. #91: bundles the app fonts so worktrees and offline builds render correctly. This PR is stacked on it.
2. **This PR:** the digital consent feature.
3. #93: removes the old PDF consent code, which this PR stops using. Stacked on this one.

The old PDF consent files are still present in this PR on purpose, so this diff shows only the new feature.

## How it was checked

- Lint, typecheck, and the production build pass.
- 658 tests pass across the consent, intake, document, packet, PDF, and security audit suites.
- Checked in the browser against a dev deployment, before the split. The feature code is identical here; only the unused old files differ.
  - Creating a consent, saving a draft, editing it, publishing, and previewing it.
  - Completing patient signing with a drawn signature and Accept all.
  - Date autofill across a multi-section consent.
  - Signing a section from the clinic cosign page.

## Known issue, not from this PR

The cosign page logs a React warning about a link nested inside another link. It comes from the dashboard breadcrumb, which this PR does not touch.


<!-- engineering-memory:change-description:end -->
