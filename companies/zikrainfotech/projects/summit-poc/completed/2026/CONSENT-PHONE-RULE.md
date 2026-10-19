<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-PHONE-RULE",
  "title": "Align consent phone validation with intake and clarify the error; format phones in consent PDF",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-phone-rule",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-phone-rule",
  "claimId": "db05519d-7f65-4787-931c-22fbff360764",
  "startedAt": "2026-10-19T17:19:52.2684277+05:00",
  "updatedAt": "2026-10-19T17:08:10Z",
  "completedAt": "2026-10-19T17:08:10Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "New finding from stage review: consent phone rule differs from intake; no open PR changes digital-consent-questions phone rule",
  "changeRequest": {
    "provider": "github",
    "id": "147",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/147",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/consent-phone-rule",
    "title": "fix(consents): explain invalid recipient phone numbers; print them formatted",
    "updatedAt": "2026-10-19T17:08:10Z",
    "mergedAt": "2026-10-19T17:08:10Z",
    "closedAt": "2026-10-19T17:08:10Z"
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
- 2026-10-19T17:08:10Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/16XkbT8Ny5mWyK8EkRRjG0vCTUj410sQhPNDIapdjF88/play?usp=sharing

## Summary

Found on staging. In the **Medical records release** consent, a tester typed the recipient phone `(555) 019-0199` and saw "Enter a 10-digit US phone number". The number *has* 10 digits, so it looked like a bug. The real reason is the US numbering rule: the area code and the next 3 digits (the exchange) can't start with 0 or 1. Here the exchange is `019`. This PR says that clearly. It also prints phone numbers in the signed PDF as `(555) 555-0199`, not the stored `+15555550199`.

## Real-life scenario

A patient signs the Medical records release. They enter their old clinic's phone and fax so the records can be sent there.

- **Before:** they type `(555) 019-0199` and see "Enter a 10-digit US phone number". They count 10 digits, think the form is broken, and call the clinic.
- **After:** they see "This isn't a valid US number. The area code and the next 3 digits can't start with 0 or 1." They check the number and fix the typo.

Then staff open the signed PDF to fax the records:
- **Before:** the PDF shows `+15555550199`, which is hard to read and to dial.
- **After:** the PDF shows `(555) 555-0199`.

## What changed

| # | Change | Where |
|---|---|---|
| 1 | Wrong length or bad characters keep the old message ("Enter a 10-digit US phone number, for example (214) 555-0110."). Ten digits that break the US rule now get their own message, which explains why | `src/lib/digital-consent-questions.ts` (`consentAnswerFormatError`) |
| 2 | Phone-format answers print with `formatPhone` in the signed PDF | `convex/model/intakeSessions/digitalConsentArtifact/renderPdf.ts` |
| 3 | Tests for both messages and for the PDF text | `src/lib/digital-consent-questions.test.ts`, `src/lib/pdf/digital-consent-artifact.test.ts` |

## How to test

1. Open an intake with the Medical records release.
2. Type `(555) 019-0199` as the recipient phone and leave the field. You should see the new "area code and the next 3 digits" message.
3. Type `(214) 555-0110` instead, sign and finish.
4. Open the signed PDF. Phone and fax should read `(214) 555-0110`.

## Notes for review

- **The strict rule stays on purpose.** Real US numbers always pass it. These numbers go on a legal release, and an existing test (`(114) 555-0110` → invalid) shows the rule was a deliberate choice. Only the message changes.
- The same validator runs on the signing screen and on the server, so both show the same message.
- **Known gap, not in this PR:** the intake wizard and submit check use the looser `toE164` rule. So they accept numbers the consent form rejects. One phone rule for the whole app is a separate decision.
- Checked and rejected: "pasting `+1 (214) 555-0110` gets cut off". Phone questions use `PhoneInput`, which has no 16-character limit. A probe test stored `+12145550110` correctly.

## Checks

- Consent question, consent PDF and `digitalConsent` tests: 71 pass. Biome and typecheck pass. CI passes.
- Independent Codex review: no findings. It also ran 103 tests, plus PDF checks with older stored values, "N/A" and booleans.
- Not done: a browser check on staging.

<!-- engineering-memory:change-description:end -->
