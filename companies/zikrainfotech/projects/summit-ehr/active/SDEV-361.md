<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-361",
  "title": "Org Icon Change",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-361-org-logo",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-361-org-logo",
  "claimId": "a863b0c7-18c3-42e4-a3be-fe9409864670",
  "startedAt": "2026-10-06T19:32:46.1275330+05:00",
  "updatedAt": "2026-10-07T15:31:34.6837191+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Flagged PRs/branches cover intake, chart and sidebar nav; none touch the clinic logo or OrganizationMark",
  "changeRequest": {
    "provider": "github",
    "id": "248",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/248",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-361-org-logo",
    "title": "feat: clinic logo and clinic details in Settings (SDEV-361)",
    "updatedAt": "2026-10-07T10:31:10Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- Clinic profile uses standard Organization fields only: name, telecom (phone/email/url), first address, identifier (NPI us-npi, EIN oid 2.16.840.1.113883.4.4); alias/type/contact/partOf left out as nothing uses them.,Archiving/restoring a clinic now requires platform admin; clinic admins could archive their own clinic via the existing routes.
- Logo limit raised to 2 MB; Medplum maxJsonSize stays at its 1 MB default (user: follow Medplum defaults), so the API uploads the logo with createBinary (raw bytes, securityContext = clinic) and then writes Organization + AuditEvent in one transaction, deleting the Binary if that fails. Binary read relies on Medplum default: Binary skips policy filters, reader must read the securityContext Organization.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added organization-logo contract in packages/core and PUT/DELETE /v1/organizations/:id/logo (one atomic transaction, service identity, meta.accounts on the Binary).,Added organizationForWrite and applied it at all five Organization writers (management, scheduling, consent templates, intake packets, intake assign) so a signed logo link is never stored.,Web: logo shown in sidebar and switcher via a cached signed-link fetch; new Settings > Clinic page; review fixes for flicker, 409 copy, focus after remove, hidden input.
2. Settings nav grouped (Clinic / Booking / Patients); Clinic page uses ClinicIcon and was slimmed after user feedback.,Added PUT /v1/organizations/:id/profile (version check, atomic transaction with audit, service identity) and the Details/Address/Identifiers form reusing PhoneInput and ZIP autofill.
3. 3. Raw-bytes logo upload with 2 MB limit and cleanup on refused transaction; clinic email placeholder now contact@yourclinic.com.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck (tsc --build) clean; biome lint/format clean on edited files; targeted tests pass (core logo, api management/app/scheduling/consent/intake, web settings/layout: 360 pass). Local stack rebuilt on the branch, all services READY. Browser upload not yet checked.
- Self-review fixed non-atomic profile save and blank-field validation. Typecheck and lint clean; targeted tests 121 pass. Stack: API was unhealthy (new file created mid-rebuild not synced); synced and restarted summit-api, now healthy.
- Stack restarted with make up; compose watch had stopped so summit-api ran pre-branch code; touched branch files to resync, api/web now match HEAD and all services READY.,origin/dev is 25 commits ahead with no merge conflicts and adds no new Organization writers, so organizationForWrite coverage holds.
- Biome, tsc --build, api service/app tests (43 pass) and core logo test pass. Live local API check as seeded clinic admin: 1.5 MB PNG saved, signed link returned the same bytes, 2.3 MB refused with 413, logo removed afterwards.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T19:32:46.1275330+05:00 — Task claimed.
- 2026-10-07T14:36:46.3770567+05:00 — Task resumed.
- 2026-10-07T15:31:34.6837191+05:00 — Merged origin/dev (clean), tsc and targeted tests pass, pushed, opened PR #248 against dev; telecom-drop and orphaned logo files deferred as follow-ups.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-361: clinic administrators can set their clinic's logo and edit its details.

- **Clinic logo.** Settings > Clinic uploads or removes a PNG/JPEG logo of up to 2 MB. The sidebar and clinic switcher show it in place of the initials.
- **Clinic details.** The same page edits name, phone, email, website, address, NPI and EIN, with a version check so a save never overwrites a newer change.
- **Settings overview** is grouped into Clinic, Booking and Patients.
- Archiving or restoring a clinic now needs a platform administrator. Before this, clinic administrators could archive their own clinic.

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (not run locally; CI runs the full suite)
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [ ] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (no lifted code)

Commands run after merging the latest `dev`:

- `bunx tsc --build`: clean
- `bun test tests/management/service.test.ts tests/app.test.ts` in `apps/api`: 43 pass, 0 fail
- `bun test tests/contracts/organization-logo.test.ts tests/contracts/clinic-profile.test.ts` in `packages/core`: 3 pass, 0 fail
- Biome on the edited files: clean
- Live check on the local stack, signed in as the seeded clinic admin: a 1.5 MB PNG saved, and its signed link returned the same bytes; a 2.3 MB file was refused with 413; the test logo was then removed.

Not done: a browser check of the Settings > Clinic page.

## Architecture and security impact

- **Storage.** FHIR R4 Organization has no logo field, so the logo is an `Attachment` in the `urn:summit:organization-logo` extension. The file is a `Binary` whose `securityContext` is the clinic. Under Medplum's default Binary rule, anyone who can read the clinic can read its logo. No access policy changed.
- **Upload path.** Medplum's default `maxJsonSize` is 1 MB, so the API uploads the file with `createBinary` as raw bytes. It then writes the Organization (`If-Match`) and an audit event in one transaction, and deletes the file if that write is refused. Medplum's config is unchanged.
- **Writes through the service identity.** Clinic administrators can only read their Organization, so `PUT /v1/organizations/:id/logo`, `DELETE /v1/organizations/:id/logo` and `PUT /v1/organizations/:id/profile` check the caller's clinic scope, then write as the management identity.
- **No expiring links stored.** Reads return the logo as a signed link that expires. `organizationForWrite` puts back the plain `Binary/<id>` at all five places the API writes an Organization.

## Known follow-ups (deferred)

- Saving clinic details replaces every phone, email and website entry, not just the first of each, so a second phone would be dropped.
- A replaced or removed logo's file is not deleted from storage.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/248?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793961070&installation_model_id=432349&pr_number=248&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F248&signature=31f90a84df0b3a5dccd5e2eacda09b3e04696536c3410b06d7207f6c9606a78e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
