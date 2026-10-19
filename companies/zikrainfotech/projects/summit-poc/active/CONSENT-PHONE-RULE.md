<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-PHONE-RULE",
  "title": "Align consent phone validation with intake and clarify the error; format phones in consent PDF",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-phone-rule",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-phone-rule",
  "claimId": "db05519d-7f65-4787-931c-22fbff360764",
  "startedAt": "2026-10-19T17:19:52.2684277+05:00",
  "updatedAt": "2026-10-19T18:52:16.9455498+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "New finding from stage review: consent phone rule differs from intake; no open PR changes digital-consent-questions phone rule",
  "changeRequest": {
    "provider": "github",
    "id": "147",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/147",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/consent-phone-rule",
    "title": "fix(consents): explain invalid recipient phone numbers; print them formatted",
    "updatedAt": "2026-10-19T12:56:56Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CONSENT-PHONE-RULE: Align consent phone validation with intake and clarify the error; format phones in consent PDF

## Summary
<!-- engineering-memory:summary:start -->
Consent recipient phone errors now say why a 10-digit number is invalid, and the signed PDF prints phones as (555) 555-0199.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Consent recipient phone (555) 019-0199 failed with 'Enter a 10-digit US phone number' although it has 10 digits; testers read it as a bug. Signed PDF printed phones as stored +15555550199.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
consentAnswerFormatError applies the NANP rule (area code and exchange start 2-9) but used one length message for every failure; renderPdf printed raw stored values.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Kept strict NANP for consent phones: deliberate and tested, real US numbers always pass, numbers go on a legal release. Task title says 'align'; final choice was to clarify the message, not loosen the rule.
- Intake wizard and submit still use looser toE164; one app-wide phone rule left as a follow-up decision.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Separate message for 10 digits failing NANP: area code and next 3 digits can't start with 0 or 1.
2. 2. renderPdf prints phone-format answers with formatPhone, e.g. (555) 555-0199.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Consent signing screen and server acceptance (shared validator); signed consent PDF.
- src/lib/digital-consent-questions.ts, convex/model/intakeSessions/digitalConsentArtifact/renderPdf.ts, tests
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Consent question, consent PDF and digitalConsent tests: 71 pass.
- Biome and typecheck pass.
- Codex gpt-6.1-sol review: no findings (103 tests plus legacy, N/A and boolean PDF checks).
- External AI review claim that pasted '+1 (214) 555-0110' is cut to 16 chars: false - phone questions use PhoneInput without maxLength; probe test stored +12145550110. Message split judged correct; no change.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:19:52.2684277+05:00 — Task claimed.
- 2026-10-19T17:29:46.2039783+05:00 — Tester saw 'Enter a 10-digit US phone number' for (555) 019-0199 on staging; it has 10 digits but exchange 019 fails NANP.,Decision: keep strict NANP for consent (deliberate, tested; consent numbers go on a legal release); only clarify the message. Intake wizard still uses looser toE164 - noted as follow-up.,PDF printed stored +15555550199; renderPdf now uses formatPhone for phone-format answers. Commit 9063a53d.,Checks: digital-consent-questions, digital-consent-artifact, digitalConsent tests 71 pass; biome; typecheck pass.
- 2026-10-19T17:45:23.5412012+05:00 — Codex Sol review (commit 9063a53d): no findings; 103 targeted tests plus legacy/N-A/boolean PDF checks passed.
- 2026-10-19T18:29:01.3157871+05:00 — Handoff: PR 147 open into dev, awaiting review.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Found on staging: in the Medical records release, the recipient phone `(555) 019-0199` failed with "Enter a 10-digit US phone number", although it has 10 digits. The real reason is the US numbering rule: the area code and the next 3 digits can't start with 0 or 1. The signed PDF also printed phones as the stored `+15555550199`.

## Changes

| # | Fix | Where |
|---|---|---|
| 1 | Wrong length or bad characters keep the old message. Ten digits that break the rule now say why | `src/lib/digital-consent-questions.ts` |
| 2 | Phone-format answers print as `(555) 555-0199` in the signed PDF | `convex/model/intakeSessions/digitalConsentArtifact/renderPdf.ts` |
| 3 | Tests for both messages and the PDF output | `src/lib/digital-consent-questions.test.ts`, `src/lib/pdf/digital-consent-artifact.test.ts` |

## Notes for review

- The strict rule stays on purpose: real US numbers always pass, and these numbers go on a legal release.
- Known gap, not in this PR: the intake wizard and submit check use the looser `toE164` rule, so they accept numbers the consent form rejects.
- Checks: consent question, consent PDF and digitalConsent tests (71 pass), Biome, typecheck. Independent Codex review: no findings.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/147?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795006615&installation_model_id=432349&pr_number=147&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F147&signature=d6cd4cd29de72198ba1ef38e7e9a7b06fce93fcd2d0bd06f9ffda632edff28df"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
