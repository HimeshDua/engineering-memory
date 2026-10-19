<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-PHONE-RULE",
  "title": "Align consent phone validation with intake and clarify the error; format phones in consent PDF",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-phone-rule",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-phone-rule",
  "claimId": "db05519d-7f65-4787-931c-22fbff360764",
  "startedAt": "2026-10-19T17:19:52.2684277+05:00",
  "updatedAt": "2026-10-19T17:45:23.5412012+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New finding from stage review: consent phone rule differs from intake; no open PR changes digital-consent-questions phone rule",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# CONSENT-PHONE-RULE: Align consent phone validation with intake and clarify the error; format phones in consent PDF

## Summary
<!-- engineering-memory:summary:start -->
Consent recipient phone errors now say why a 10-digit number is invalid, and the signed PDF prints phones as (555) 555-0199.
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
- None recorded.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:19:52.2684277+05:00 — Task claimed.
- 2026-10-19T17:29:46.2039783+05:00 — Tester saw 'Enter a 10-digit US phone number' for (555) 019-0199 on staging; it has 10 digits but exchange 019 fails NANP.,Decision: keep strict NANP for consent (deliberate, tested; consent numbers go on a legal release); only clarify the message. Intake wizard still uses looser toE164 - noted as follow-up.,PDF printed stored +15555550199; renderPdf now uses formatPhone for phone-format answers. Commit 9063a53d.,Checks: digital-consent-questions, digital-consent-artifact, digitalConsent tests 71 pass; biome; typecheck pass.
- 2026-10-19T17:45:23.5412012+05:00 — Codex Sol review (commit 9063a53d): no findings; 103 targeted tests plus legacy/N-A/boolean PDF checks passed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
