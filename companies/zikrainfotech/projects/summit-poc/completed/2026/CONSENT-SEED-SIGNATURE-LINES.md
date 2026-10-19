<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-SEED-SIGNATURE-LINES",
  "title": "Remove blank signature/date/witness lines from seeded consent wording",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-seed-signature-lines",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-seed-signature-lines",
  "claimId": "30cab153-c90b-4623-9dbb-867843759371",
  "startedAt": "2026-10-19T17:36:19.9693466+05:00",
  "updatedAt": "2026-10-19T17:10:01Z",
  "completedAt": "2026-10-19T17:10:01Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Stage review finding; user chose to edit seed wording only; no open PR edits seeded consent wording",
  "changeRequest": {
    "provider": "github",
    "id": "148",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/148",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/consent-seed-signature-lines",
    "title": "fix(consents): drop paper signature lines from seeded consent wording",
    "updatedAt": "2026-10-19T17:10:01Z",
    "mergedAt": "2026-10-19T17:10:01Z",
    "closedAt": "2026-10-19T17:10:01Z"
  }
}
engineering-memory:metadata:end -->

# CONSENT-SEED-SIGNATURE-LINES: Remove blank signature/date/witness lines from seeded consent wording

## Summary
<!-- engineering-memory:summary:start -->
Signed seeded consents no longer print empty paper signature, date and witness lines above the real digital signature.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Signed Financial responsibility PDF on staging showed empty paper lines (patient signature, date, relationship, staff witness, staff date) above the real digital signature, so the form looked unsigned.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Seeded consent wording in convex/lib/defaultLibrary.ts was written for paper; the digital signer prints signature, time and relationship in its own footer.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- User chose to edit seed wording only, not hide lines at render time (no silent edits to clinic-owned legal text).
- Existing clinics on old wording get the standard update-default-consent offer; signed snapshots keep their saved wording.
- HIPAA NPP staff 'declined to sign' lines removed: the digital flow never captured them (staff none, no decline flow, no blank print). Documenting a declined acknowledgement (45 CFR 164.520(c)(2)(ii)) is an open product question for the product owner.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Removed paper signature blocks from 7 seeded consents; 'By signing below' sentence kept.
2. 2. Guard test in convex/lib/defaultLibrary.test.ts.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Seeded consent templates and their signed PDFs; update offer for clinics on old wording.
- convex/lib/defaultLibrary.ts, convex/lib/defaultLibrary.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Seed and consent template tests: 301 pass; guard test fails on old text and passes on new.
- Biome and typecheck pass.
- Codex gpt-6.1-sol review: no findings.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:36:19.9693466+05:00 — Task claimed.
- 2026-10-19T17:45:30.0173965+05:00 — Found on staging Financial responsibility PDF; user chose to edit seed wording only.,Removed blank Patient/Date/Relationship/Staff witness/Staff date lines from 7 seed bodies in convex/lib/defaultLibrary.ts; existing clinics get the update-default-consent offer. Guard test convex/lib/defaultLibrary.test.ts fails on old text. Commit f88c7f59.,Checks: 301 seed/consent tests + guard test pass; biome; typecheck pass.,Follow-up: Psychotherapy notes seed still has fill-in blanks (recipient, purpose, expiry) that need real questions like consent-roi.
- 2026-10-19T17:46:15.8182514+05:00 — Codex Sol review f88c7f59: no findings (ROI unchanged, update offer intact, signed snapshots keep saved wording).
- 2026-10-19T18:31:40.7690178+05:00 — Handoff: PR 148 open into dev; PR 150 is stacked on it, so merge 148 first.
- 2026-10-19T18:31:41.2335367+05:00 — Pending: after screenshot of a signed Financial responsibility PDF once on staging.
- 2026-10-19T17:10:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/16XkbT8Ny5mWyK8EkRRjG0vCTUj410sQhPNDIapdjF88/play?usp=sharing

## Summary

Found on staging. The signed **Financial responsibility** PDF showed empty paper lines ("Patient or legal representative signature: ____", "Date: ____", "Staff / witness signature: ____") **above** the real digital signature. So a signed form looked unsigned. Seeded consents are signed digitally: the PDF footer already prints the signature, the signing time and the representative's relationship. This PR removes the paper lines from all 7 seeded consents.

## Real-life scenario

A mother signs the Financial responsibility agreement for her son, on her phone, in the waiting room.

- **Before:** the front desk opens the signed PDF. Halfway down, they see "Patient or legal representative signature: ______" and "Date: ______", both blank. They think she skipped it and ask her to sign again. An auditor reading the file later would think the same.
- **After:** the PDF shows the agreement text, then one signature block: "Patient confirmation by Deni · Signed: 2026-10-19 11:55 UTC · Representative relationship: Friend", with the drawn signature. Nothing looks missing.

## What changed

| # | Change | Where |
|---|---|---|
| 1 | Removed the paper signature block (patient signature, date, relationship, staff/witness signature, staff date) from 7 seeded consents. The "By signing below, I…" sentence stays | `convex/lib/defaultLibrary.ts` |
| 2 | HIPAA acknowledgement: also removed "Staff use only if patient declines or is unable to sign" and "Reason acknowledgement was not signed" (see Notes) | same |
| 3 | Guard test: seeded consent wording can't contain blank signature or date lines again | `convex/lib/defaultLibrary.test.ts` |

Consents changed: Consent for Treatment, Payment and Assignment of Benefits, HIPAA acknowledgement, Telehealth, AI Scribe, Financial responsibility, Psychotherapy notes. Medical records release is unchanged; it had no blank lines.

## How to test

1. On a fresh seed (or after accepting the update offer), open Settings → Consent templates → Financial responsibility. The paper lines are gone.
2. Sign it in an intake and open the signed PDF. You should see one signature block, at the footer.
3. In an org on the **old** wording, the template list should offer "update default consent".

## Notes for review

- **Existing clinics:** a template on the old wording gets the usual "update default consent" offer (`needsDefaultConsentBodyUpdate`). Nothing changes until an admin accepts. Already-signed consents and published definitions keep their saved wording.
- **Product question (HIPAA, not a blocker):** the HIPAA lines for "patient declined to sign" were dead text. The digital flow never captured them: the page has `staff: "none"`, there is no decline flow and no blank-print option. So nothing that worked before breaks. But HIPAA (45 CFR 164.520(c)(2)(ii)) expects clinics to record a declined acknowledgement somewhere. **Product owner: where should that live?**
- **Stacked PR:** #150 builds on this branch. Please merge this PR first.

## Checks

- Seed and consent template tests: 301 pass. The guard test fails on the old text and passes on the new. Biome and typecheck pass. CI passes.
- Independent Codex review: no findings. It checked that the update offer, published definitions and signed snapshots are unaffected.
- Not done: a browser check on staging.

<!-- engineering-memory:change-description:end -->
