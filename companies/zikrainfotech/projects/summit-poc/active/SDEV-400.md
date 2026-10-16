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
  "updatedAt": "2026-10-16T16:09:13Z",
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
    "updatedAt": "2026-10-16T16:09:13Z",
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What
Intake packet consent pages showed the patient and clinic signature twice: in the page footer and again in the consent body. The body copy is removed. Initials stay on the consent page, where they were.

## How
- `createDigitalConsentArtifact` takes a new option, `signaturesInFooter`. When it is on, the body leaves out signature images. Initials, "Signed:" timestamps and the hidden signing evidence are unchanged.
- `mergePacket` turns it on for every consent in the packet, because the packet footer already shows the signatures.

## Not changed
- The standalone consent copy has no signature footer, so its body signature stays. Removing it would leave no signature at all.
- Consents already stored as PDFs before this change are not regenerated and can still show the signature twice in a packet. New packets are fine.
- The footer shows the latest signature per signer, so a consent with several signed pages now shows one signature, not one per page.

## Checks
- `bun test src/lib/pdf`: 135 pass, including a new test for the option.
- Biome and typecheck are clean.
- Not checked: a real packet opened in the running app.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/143?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794758952&installation_model_id=432349&pr_number=143&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F143&signature=b817ae725751dfc8676141e90a3a81a894b8089cb3e52f87832c6f2bb782ecba"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
