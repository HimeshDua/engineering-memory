<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-400",
  "title": "Frisco consent layout: drop duplicate body signature in packet",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-400-consent-signature-layout",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-400-consent-signature-layout",
  "claimId": "f2e18e87-e451-4d2f-87d0-c91cf706fe7a",
  "startedAt": "2026-10-16T21:07:44.8753991+05:00",
  "updatedAt": "2026-10-16T17:09:31Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Different scope: removes duplicate body signature from packet consent pages; earlier consent tasks are historical/merged",
  "changeRequest": {
    "provider": "github",
    "id": "143",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/143",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-400-consent-signature-layout",
    "title": "fix(consents): show signatures once in intake packet consent pages (SDEV-400)",
    "updatedAt": "2026-10-16T17:09:31Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-400: Frisco consent layout: drop duplicate body signature in packet

## Summary
<!-- engineering-memory:summary:start -->
Intake packet consent pages now show each signature once, in the footer, instead of also in the body.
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
- 2026-10-16T21:07:44.8753991+05:00 — Task claimed.
- 2026-10-16T21:08:25.8384933+05:00 — Committed 2c6d413c and pushed fix/sdev-400-consent-signature-layout; no PR yet
- 2026-10-16T21:08:30.5553311+05:00 — Checks run: bun test src/lib/pdf (135 pass), biome, typecheck
- 2026-10-16T21:08:35.8824243+05:00 — Gap: standalone consent copy and legacy stored consent PDFs unchanged
- 2026-10-16T21:33:01.3839360+05:00 — Self-review (2 Opus + Codex) found real issue: body signatures lost when footer showed a different acceptance/signer; fixed in 50cafe3f
- 2026-10-16T21:33:04.6851808+05:00 — Fix: body drops only the exact footer signature mark; footer-signed consents start a new page when footer signers differ
- 2026-10-16T21:33:07.9769536+05:00 — Checks run: bun test src/lib/pdf 140 pass, convex consent tests 42 pass, biome, tsc; Opus re-review no issues
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What
Intake packet consent pages showed the patient and clinic signature twice: in the page footer and again in the consent body. The body copy is removed where the footer shows that same signature. Initials stay on the consent page.

## How
- `createDigitalConsentArtifact` takes a new option, `signaturesInFooter`. With it on, the body skips only the exact signature mark the packet footer draws: the first signature in the latest signing for that signer role. Every other signature stays in the body.
- `mergePacket` turns the option on for redrawn digital consents.
- A packet page has one footer for all consents on it. A consent whose signature moved to the footer now starts a new page instead of sharing a footer that would show a different signer.

## Signatures that stay in the body
These cases were found in self-review and are covered by tests:
- A later section that has initials only. The footer has no signature to show.
- A second signer with the same role, for example a patient and then a guardian.
- A second signature field in the same signing.

## Trade-off
Digital consents share a flowed page only when their footer details match exactly. Real consents usually have their own signature drawing, so most consents now start on a new page. Packets can be a few pages longer.

## Not changed
- The standalone consent copy has no signature footer, so its body signature stays.
- Consents stored as PDFs before this change, and the stored-copy fallback, still show the signature in the body and the footer. That is a duplicate, but no signature is lost.

## Checks
- `bun test src/lib/pdf`: 140 pass. This includes 5 new packet tests; 3 of them fail on the first commit and pass now.
- Convex consent tests: 42 pass (`intakePacketPreparation`, `digitalConsentArtifact.batch`, `digitalConsents`).
- Biome and tsc are clean.
- Reviews: two Opus reviewers and one Codex review found the signature-loss cases. The fix was re-reviewed with no issues found.
- Not checked: a real packet opened in the running app.
<!-- engineering-memory:change-description:end -->
