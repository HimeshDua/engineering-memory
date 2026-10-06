<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-361",
  "title": "Org Icon Change",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-361-org-logo",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-361-org-logo",
  "claimId": "a863b0c7-18c3-42e4-a3be-fe9409864670",
  "startedAt": "2026-10-06T19:32:46.1275330+05:00",
  "updatedAt": "2026-10-06T19:56:01.5025613+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Flagged PRs/branches cover intake, chart and sidebar nav; none touch the clinic logo or OrganizationMark",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-361: Org Icon Change

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Clinic icon in the sidebar always showed initials; ClinicOption.logoUrl existed but nothing filled it, and there was no way to set a clinic logo.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Store the logo as an Attachment in Organization extension urn:summit:organization-logo; FHIR R4 Organization has no logo field and Medplum has no branding setting.,File is a Binary with securityContext Organization/<id> in the existing Medplum S3 bucket (Garage locally); Medplum signs the link per reader.,Clinic admins only read Organization, so writes go through new API routes PUT/DELETE /v1/organizations/:id/logo using the management identity after a canManageClinic scope check.,Binary + Organization PUT (If-Match) + AuditEvent in one atomic transaction, so a conflict leaves no stray file.,Clinic writes normalize the logo URL back to Binary/<id> because reads return expiring signed links.,PNG/JPEG only, 1 MB, reusing decodeDocumentUpload; no SVG. Public booking page logo left out because it needs public read.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added organization-logo contract in packages/core and PUT/DELETE /v1/organizations/:id/logo (one atomic transaction, service identity, meta.accounts on the Binary).,Added organizationForWrite and applied it at all five Organization writers (management, scheduling, consent templates, intake packets, intake assign) so a signed logo link is never stored.,Web: logo shown in sidebar and switcher via a cached signed-link fetch; new Settings > Clinic page; review fixes for flicker, 409 copy, focus after remove, hidden input.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck (tsc --build) clean; biome lint/format clean on edited files; targeted tests pass (core logo, api management/app/scheduling/consent/intake, web settings/layout: 360 pass). Local stack rebuilt on the branch, all services READY. Browser upload not yet checked.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T19:32:46.1275330+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
