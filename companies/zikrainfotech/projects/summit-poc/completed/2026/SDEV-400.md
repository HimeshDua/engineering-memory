<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-400",
  "title": "Frisco consent layout: drop duplicate body signature in packet",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-400-consent-signature-layout",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-400-consent-signature-layout",
  "claimId": "f2e18e87-e451-4d2f-87d0-c91cf706fe7a",
  "startedAt": "2026-10-16T21:07:44.8753991+05:00",
  "updatedAt": "2026-10-19T11:18:01Z",
  "completedAt": "2026-10-19T11:18:01Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Different scope: removes duplicate body signature from packet consent pages; earlier consent tasks are historical/merged",
  "changeRequest": {
    "provider": "github",
    "id": "143",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/143",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-400-consent-signature-layout",
    "title": "fix(consents): show signatures once in intake packet consent pages (SDEV-400)",
    "updatedAt": "2026-10-19T11:18:01Z",
    "mergedAt": "2026-10-19T11:18:01Z",
    "closedAt": "2026-10-19T11:18:01Z"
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
- test
- Renderer picks the footer signer once (footerSigner); evidence carries only that signature and initials, so body skip and footer cannot drift
- Page sharing checks only the open flowed page; its footer must show the same name and signature image for every moved signature
- A moved body signature is replaced by the note "Signed, shown in the page footer" (Abdullah review)
- Generated-page consents and stored PDFs keep their body signature; initials stay in the body by design
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fixes (680e68cb): single footer-signer choice, body note for moved signature, per-page footer check, generated pages keep body signature
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test src/lib/pdf 144 pass; Convex consent/packet tests 154 pass; Biome and typecheck clean; sample packet rendered to PNG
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
- 2026-10-19T15:43:26.8672718+05:00 — Task resumed.
- 2026-10-19T16:01:25.6692594+05:00 — Codex gpt-6-astra/high second opinion on review fixes: no real issues found
- 2026-10-19T16:01:28.7353724+05:00 — Pushed review fixes to PR 143 and updated the PR description; stray 'test' line in decisions came from a CLI probe
- 2026-10-19T11:18:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What
Intake packet consent pages showed the patient and clinic signature twice: in the page footer and again in the consent body. The body now shows a short note, "Signed, shown in the page footer", in place of the signature that the footer draws. Initials stay on the consent page.

## How
- `createDigitalConsentArtifact` takes a new option, `signaturesInFooter`.
- The renderer picks each role's footer signer once: the latest signing with a drawn mark, and its first signature and first initials. The signing evidence now holds only those marks. So the footer cannot pick a different signature from the one the body left out.
- `mergePacket` turns the option on for consents redrawn from signing data. Consents drawn as generated pages keep their body signature, because those pages have no signature footer.
- A flowed packet page has one footer for all consents on it. Before a consent joins the open page, the merger checks that page's footer. For each moved signature, the footer must show the same signer name and signature image. If not, the consent starts a new page.

## Signatures that stay in the body
Covered by tests:
- A later section with initials only. The footer has no signature to show.
- A second signer with the same role, for example a patient and then a guardian.
- A second signature field in the same signing.
- A consent drawn as a generated page.
- A stored signed copy (see below).

## Page sharing
Consents share a page when their footer signatures match. Different initials, a clinic cosign on only one consent, or a consent with nothing moved no longer force a new page. Only a different signer name or signature image does.

## Not changed
- The standalone signed consent copy has no signature footer, so its body signature stays.
- Consents stored as PDFs before this change, and the stored-copy fallback, still show the signature in the body and the footer. That is a duplicate, but no signature is lost.

## Checks
- `bun test src/lib/pdf`: 144 pass. The new sharing tests fail on the previous commit.
- Convex consent and packet tests: 154 pass (`intakePacketPreparation`, `intakePackets`, `digitalConsentArtifact.batch`, `digitalConsents`).
- Biome and typecheck are clean.
- A sample packet was rendered to an image: one footer signature, two consents on one page, each with the body note.
- Review: Codex (gpt-6-astra, high) found no issues. It also checked tied timestamps, continuation pages, whole-page fallback and malformed signing data.
- Not checked: a real packet opened in the running app.

<!-- engineering-memory:change-description:end -->
