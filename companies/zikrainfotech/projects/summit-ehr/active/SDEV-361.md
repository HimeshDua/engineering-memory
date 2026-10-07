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
  "updatedAt": "2026-10-07T11:15:17Z",
  "completedAt": null,
  "fixCount": 4,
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
    "updatedAt": "2026-10-07T11:15:17Z",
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
- Old logo files are kept: the management policy allows Binary create/read only and is not widened (user chose this 2026-10-07); Medplum soft delete would keep the bytes anyway.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added organization-logo contract in packages/core and PUT/DELETE /v1/organizations/:id/logo (one atomic transaction, service identity, meta.accounts on the Binary).,Added organizationForWrite and applied it at all five Organization writers (management, scheduling, consent templates, intake packets, intake assign) so a signed logo link is never stored.,Web: logo shown in sidebar and switcher via a cached signed-link fetch; new Settings > Clinic page; review fixes for flicker, 409 copy, focus after remove, hidden input.
2. Settings nav grouped (Clinic / Booking / Patients); Clinic page uses ClinicIcon and was slimmed after user feedback.,Added PUT /v1/organizations/:id/profile (version check, atomic transaction with audit, service identity) and the Details/Address/Identifiers form reusing PhoneInput and ZIP autofill.
3. 3. Raw-bytes logo upload with 2 MB limit and cleanup on refused transaction; clinic email placeholder now contact@yourclinic.com.
4. 4. Clinic details save edits only the first phone/email/website and keeps the rest; removed non-working Binary delete/rollback code; updated 3 stale stack tests for grouped settings; trimmed restating comments.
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
- Full bun run lint, typecheck and test:unit pass (2779 pass, 31 skip, 0 fail); no new lint warnings in branch files. Live: replace-logo cleanup found Forbidden for management identity, which led to keeping old files.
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

- **Clinic logo.** Settings > Clinic uploads or removes a PNG/JPEG logo of up to 2 MB. The sidebar and clinic switcher show it in place of the initials, and the assistant page (`/ai`) shows it in place of Summit's mark, which stays as the fallback.
- **Clinic details.** The same page edits name, phone, email, website, address, NPI and EIN, with a version check so a save never overwrites a newer change. Only the first phone, email and website are edited; any others are kept.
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

Commands run after merging the latest `dev` (the same three CI runs):

- `bun run lint`: pass, with no new warnings in files this PR touches
- `bun run typecheck`: pass
- `bun run test:unit`: 2779 pass, 31 skip, 0 fail
- Live check on the local stack, signed in as the seeded clinic admin: a 1.5 MB PNG saved, and its signed link returned the same bytes; a 2.3 MB file was refused with 413.

Not done: a browser check of the Settings > Clinic page.

## Architecture and security impact

- **Storage.** FHIR R4 Organization has no logo field, so the logo is an `Attachment` in the `urn:summit:organization-logo` extension. The file is a `Binary` whose `securityContext` is the clinic. Under Medplum's default Binary rule, anyone who can read the clinic can read its logo. No access policy changed.
- **Upload path.** Medplum's default `maxJsonSize` is 1 MB, so the API uploads the file with `createBinary` as raw bytes. It then writes the Organization (`If-Match`) and an audit event in one transaction. Medplum's config is unchanged.
- **Old logo files are kept.** The management identity's access policy allows Binary create and read, not delete, and this PR does not widen it. A replaced logo, or a file left by a refused write, stays stored and is readable only by people who can read that clinic. Even Medplum's own delete would keep the bytes as history.
- **Writes through the service identity.** Clinic administrators can only read their Organization, so `PUT /v1/organizations/:id/logo`, `DELETE /v1/organizations/:id/logo` and `PUT /v1/organizations/:id/profile` check the caller's clinic scope, then write as the management identity.
- **No expiring links stored.** Reads return the logo as a signed link that expires. `organizationForWrite` puts back the plain `Binary/<id>` at all five places the API writes an Organization.


<!-- engineering-memory:change-description:end -->
