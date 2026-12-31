<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-361",
  "title": "Org Icon Change",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-361-org-logo",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-361-org-logo",
  "claimId": "a863b0c7-18c3-42e4-a3be-fe9409864670",
  "startedAt": "2026-10-06T19:32:46.1275330+05:00",
  "updatedAt": "2026-12-31T23:30:46.0017854+05:00",
  "completedAt": "2026-10-07T15:39:45Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Flagged PRs/branches cover intake, chart and sidebar nav; none touch the clinic logo or OrganizationMark",
  "changeRequest": {
    "provider": "github",
    "id": "248",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/248",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-361-org-logo",
    "title": "feat: clinic logo and clinic details in Settings (SDEV-361)",
    "updatedAt": "2026-10-07T15:39:48Z",
    "mergedAt": "2026-10-07T15:39:45Z",
    "closedAt": "2026-10-07T15:39:45Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-361: Org Icon Change

## Summary
<!-- engineering-memory:summary:start -->
A clinic can upload its own logo in Settings, and the sidebar and the clinic switcher show it instead of initials.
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
5. 5. Review fixes (abdullahz360): logo hook retries a failed load on the next read and clears/revokes cached logos on sign-out; failed clinic re-read keeps the last good list; doc notes refused-upload files are kept (delete is Forbidden for the management identity).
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
- 2026-10-07T17:02:19.8596212+05:00 — Handed off for lead review: PR #248 against dev, CI green (check, validate), merges cleanly; logo limit 2 MB; /ai shows the clinic logo with Summit fallback.
- 2026-10-07T17:46:54.2537124+05:00 — Merged origin/dev (20 commits); resolved nav.ts conflict by keeping settingsItems from groups and dev assistantNavigationItem; typecheck and 853 affected tests pass; pushed, PR mergeable.
- 2026-10-07T15:39:45Z — Change request merged.
- 2026-12-31T23:30:46.0017854+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording: new /settings/clinic page - used all the editable fields which would suit this page. added nav buttons with their respective groups.  

https://www.loom.com/share/fbec77a09562438ab2be29ee5aa796fe

Claude's Wording:

## Blueprint milestone

SDEV-361: clinic administrators can set their clinic's logo and edit its details.

- **Clinic logo.** Settings > Clinic uploads or removes a PNG/JPEG logo of up to 2 MB. The sidebar and clinic switcher show it in place of the initials, and the assistant page (`/ai`) shows it in place of Summit's mark, which stays as the fallback.
- **Clinic details.** The same page edits name, phone, email, website, address, NPI and EIN, with a version check so a save never overwrites a newer change. Only the first phone, email and website are edited; any others are kept.
- **Settings overview** is grouped into Clinic, Booking and Patients.
- Archiving or restoring a clinic now needs a platform administrator. Before this, clinic administrators could archive their own clinic.

<!-- engineering-memory:change-description:end -->
