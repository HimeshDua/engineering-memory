<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "CONSENT-SIGNATURE-PAGE-BREAKS",
  "title": "Keep consent signatures with their section in intake packet PDFs",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-signature-page-breaks",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/consent-signature-page-breaks",
  "claimId": "1235affa-e99d-4e2f-a793-388734835784",
  "startedAt": "2026-10-06T16:43:01.8953145+05:00",
  "updatedAt": "2026-12-29T22:27:01.0313155+05:00",
  "completedAt": "2026-10-07T16:27:03.1652812+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only. Open PRs 111 (accident payment paths) and 90 (digital consents feature, ignored) do not change consent flow page breaking; this hotfix targets consent-slices/consent-flow-placement/merge page-break rules on main.",
  "changeRequest": {
    "provider": "github",
    "id": "113",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/113",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/consent-signature-page-breaks",
    "title": "[SDEV-366] Consent Form Spacing Feedback from Frisco",
    "updatedAt": "2026-10-07T11:06:04Z",
    "mergedAt": "2026-10-07T11:05:47Z",
    "closedAt": "2026-10-07T11:05:47Z"
  }
}
engineering-memory:metadata:end -->

# CONSENT-SIGNATURE-PAGE-BREAKS: Keep consent signatures with their section in intake packet PDFs

## Summary
<!-- engineering-memory:summary:start -->
Intake packet PDFs keep each consent section's signature with its heading and wording; one flow rule now serves both the v15 redraw and the stored-copy fallback.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Frisco ER packet (intake-packet-v15) put 5 of 18 consent signatures on the next page, away from their section; the last page held only the Medical Records Release signature.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The stored-copy flow (consent-slices buildBlocks + createConsentFlow) cut sections into line blocks and never tied signer blocks to the wording above. The v15 redraw failed silently for this session and fell back to that flow; had it worked, it started every section on a new page (20 pages for the same consent).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Section-aware mixed rule: keep a section whole; if it misses the space left, move it when at most 1/4 frame stays empty, otherwise split with the last 3 wording blocks kept with signers and a '<title> (continued)' label.,Route the v15 redraw through the same analyze+flow path and delete the unused DigitalConsentLayout frame option; signed copies stay byte-identical so no artifact version bump.,Threshold 1/4 chosen over 0.4/0.5: same page count on the Frisco-like consent, smaller gaps (183pt vs 296pt) at the cost of more continued splits.,Hotfix based on main because dev (v10) lacks the consent flow code.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/lib/pdf/consent-slices.ts (blocks carry section + signer, sectionTitles),src/lib/pdf/consent-flow-placement.ts (mixed rule, continued label),src/lib/pdf/merge.ts (redraw flows like stored copy),convex/model/intakeSessions/digitalConsentArtifact/renderPdf.ts (frame layout removed),convex/intakePacketPreparation.ts (logs redraw fallback reason code),src/lib/pdf/packet-version.ts (v16)
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New merge/slices tests failed before the fix (11 sweep cases) and pass after.,80 related tests across 8 files pass; Biome and typecheck clean.,Signed-copy renderer output byte-identical to main (3 fixtures, plus reviewer probe).,Two reviewer agents: no defects; 303-packet probe found no frame overflow, orphaned signers or empty pages.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T16:43:01.8953145+05:00 — Task claimed.
- 2026-10-06T17:56:04.1814183+05:00 — Ticket SDEV-366 'Consent Form Spacing Feedback from Frisco'. PR 113 opened against stage; it also carries #110 (v15) because stage lacks it. Before/after PDFs left in Windows Downloads/summit-consent-pdf-check for the user.
- 2026-10-07T15:16:10.1996588+05:00 — Task resumed.
- 2026-10-07T15:17:06.3645857+05:00 — PR description updated: retry-access fix stated, stale UNAUTHENTICATED claim removed, reviewer note that diff vs dev carries hotfix #110.
- 2026-10-07T16:26:59.8322738+05:00 — Handed off for lead review: AnsarUllahAnasZ360 reviewed PR 113.
- 2026-10-07T16:27:03.1652812+05:00 — Task closed as completed: PR 113 merged into dev on 2026-10-07 after lead review; verified live on GitHub.
- 2026-12-29T22:27:01.0313155+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Problem

Frisco ER reported that in the downloaded intake packet PDF, consent signatures land on a different page from the consent section they belong to. In their packet, 5 of 18 consent sections had the signature pushed to the next page, and the last page held only the Medical Records Release signature.

## Root cause

- The packet flows consents onto pages one line at a time. A heading stays with the line below it, but nothing tied a signer block (`Patient confirmation by …` + signature/initials) to the wording above it. When the signer block missed the space left on a page, it moved to the next page alone.
- Production (v15) tries to redraw each consent from its signing data, but that redraw failed on every packet: preparation runs as a scheduled action with no signed-in user, and loading the consent's signing data needed staff access (`UNAUTHENTICATED`). It fell back silently to the stored copy, which used the line-by-line flow above.

## Fix

- **Section-aware page breaks** (`consent-slices.ts`, `consent-flow-placement.ts`). Each consent section (title + wording + signers) is placed as a unit:
  - If it fits the space left, it stays on the page.
  - If not, it starts on the next page when at most a quarter of the page stays empty.
  - Otherwise it splits in place, keeps its last 3 lines of wording with its signers, and the next page opens with a grey "*Title* (continued)" label.
- **One path for both sources** (`merge.ts`). Consents redrawn from signing data now flow exactly like stored signed copies. The frame-layout option in `renderPdf.ts` is no longer needed and is removed.
- **Redraw works without a signed-in user** (`intakePacketPreparation.ts`, `currentAcceptance.ts`). Preparation now uses the internal retry access path, held to the session being prepared. A retry that names a different session is rejected with `STALE_ACCEPTANCE`.
- **Visible fallback** (`intakePacketPreparation.ts`). If a redraw still fails, the packet uses the stored copy and logs the session id and an error code (never the message, which can name the patient).
- **Packet producer v16**, so stored packets regenerate on the next download.

## Note for reviewers: this diff also carries #110

#110 was a hotfix merged into `main`, but it was never merged back into `dev`. This branch is built on `main`, so the diff against `dev` also shows #110's changes. These are already reviewed and live in production:

- Consent redraw inside the packet (`intakeSessions.ts`, `generateArtifact.ts`, `merge.ts`).
- Italic removed from the consent editor (`plate-editor.tsx`).
- Pasted line breaks normalised in consent wording (`consent-wording.ts`).
- Italic slant fix in signed copies and consent artifact version 3 (`renderPdf.ts`, `artifactVersion.ts`).

Merging this PR brings `dev` level with `main` for this area.

## Related

- #114 is stacked on this PR: the JPG export names consent pages from the packet instead of guessing from each page's first line. Merge this PR first.

<!-- engineering-memory:change-description:end -->
