<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-514",
  "title": "Clinic Settings and Organization Logos: show staff photos",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-514-staff-photos",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-514-staff-photos",
  "claimId": "f6bc99f0-1df4-4411-8b8e-95b0841b6cf1",
  "startedAt": "2026-11-06T19:06:13.1341763+05:00",
  "updatedAt": "2026-11-09T11:12:39Z",
  "completedAt": "2026-11-09T11:12:39Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR adds staff photos; matches are keyword hits on provider and logo. PR 579 touches team-table only for staff profiles.",
  "changeRequest": {
    "provider": "github",
    "id": "626",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/626",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-514-staff-photos",
    "title": "SDEV-514: Show staff photos across the staff app",
    "updatedAt": "2026-11-09T11:12:42Z",
    "mergedAt": "2026-11-09T11:12:39Z",
    "closedAt": "2026-11-09T11:12:39Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-514: Clinic Settings and Organization Logos: show staff photos

## Summary
<!-- engineering-memory:summary:start -->
Staff now see colleagues' real photos instead of initials across the staff app, and staff with no phone can save their account again.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff photos showed as initials almost everywhere in the staff app, even when the person had uploaded one.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Most staff access policies can read only their own Practitioner, so the browser could not read a colleague's photo. Most avatar components also had no photo input at all.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Photos come from a new clinic-checked API route, not wider access policies, so staff gain no other read access to colleagues' Practitioner records.
- The route uses the scheduling clinic check so a verified platform admin acting in a clinic sees that clinic's photos.
- The reader lives only in the staff shell, so public and patient pages read nothing and keep initials; patient-side photos need their own safe route in a later PR.
- The work is split in three: staff photos here, patient-side pages next, then the Public links move.
- Kept useOrganizationLogo as an alias and read auth in staff-shell, so this PR adds no conflicts to PR 620; the rename can follow after 620 lands.
- The phone fix sits in parseAccountDetails rather than the form, so it survives PR 579, which keeps the old FormData line.
- The photo hook keeps only a type import of auth, because ProviderAvatar also runs on public pages and must not pull auth code into them.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Added a batched staff photo route and reader, then passed practitioner references through schedule, calendar, team, clinic info, messages and video.
2. Fixed account saving for staff with no phone: the field's fixed +1 prefix was read as a number and failed validation.
3. Matched displayed photos to the person and file, so a picker never shows the previous person's face while a new photo loads.
4. Moved the photo cache reset onto the long-lived reader, so a change on a page with no avatars is not lost.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- New route /v1/staff-photos; hooks use-staff-photo and use-stored-image (renamed from use-organization-logo); avatars in scheduling, team, messages and video call.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- On commit b7be27ffb rebased on dev: typecheck passed, lint passed on 34 edited files, 13 API tests and 1000 targeted web tests passed.
- Browser on port 3002 at the final commit, no workaround: 25 photos on Schedule, 2 on Team, none broken, no console errors; the user confirmed both pages in their own browser.
- Astra xhigh review found two real medium issues, both fixed with failing tests first; its recheck of those two fixes found no defects. The later reshaping for PR 620 and the parser phone fix were not re-reviewed by Astra.
- Not browser tested: a real staff message photo, the video call tile, and live refresh after a photo change, which has DOM test cover only.
- Also not browser tested: the provider avatar in the booking picker.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T19:06:13.1341763+05:00 — Task claimed.
- 2026-11-06T20:13:40.0134454+05:00 — Local side stack on port 3002 shows photos in a normal browser through a test-only proxy; the proxy is not part of the product change.
- 2026-11-06T20:13:45.5541128+05:00 — A test portrait stays on the seeded provider account in local Medplum at the user's request.
- 2026-11-06T20:14:20.5786166+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-514-after.png
- 2026-11-06T20:14:24.9223650+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-514-after-2.png
- 2026-11-06T20:43:03.8577004+05:00 — PR 626 is open and mergeable into dev. It adds conflicts only to teammate PRs 578 and 579, which already conflict with dev: today-workspace.tsx, and team-table.tsx for 579.
- 2026-11-06T20:43:06.2706977+05:00 — Follow-ups: staging needs NEXT_PUBLIC_MEDPLUM_STORAGE_URL checked; part 2 is patient-side photos; part 3 is the Public links move, where the Online booking location is still undecided.
- 2026-11-06T20:43:50.7138700+05:00 — PR 626 has no screenshots: the upload to GitHub was blocked by a permission check, so the user decides whether to add them by hand.
- 2026-11-06T21:20:23.0723566+05:00 — Live check 6 Nov 21:20: PR 626 is mergeable, CI passes and nobody has reviewed it.
- 2026-11-06T21:20:26.7012377+05:00 — User chose to keep PR 626 as one PR. A three-part split was started and stopped; branches feat/sdev-514-photos-1-api, -2-reader and -3-avatars exist only on this machine, and nothing from them was pushed.
- 2026-11-06T22:04:18.7644711+05:00 — Ready for review: PR 626 is open, mergeable and green in CI. The user decided to keep one PR, so the split into three was dropped and nothing from it was pushed.
- 2026-11-06T22:05:11.4269033+05:00 — Reviewer expected to review PR 626 in the week of 2026-11-09.
- 2026-11-09T11:12:39Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Staff now see their colleagues' real photos instead of initials across the staff app. This is the first of three parts of SDEV-514. Patient pages and the Public links move come next.

It also fixes a separate bug: staff with no phone number could not save any change to their account.

## What changed

- **Photos show on** Schedule (list, calendar filter and visit sheet), booking, Settings > Team, Clinic info, Provider schedules, Inbox messages, and your own tile in a video call.
- **New route.** `GET /v1/staff-photos` returns photos only for people who work at the acting clinic. Your own photo is always allowed.
- **One reader for the staff app.** Avatars drawn together share one request, up to 50 people per read. Signed links are reused for 30 minutes, and each image file is fetched once.
- **Changing your photo** updates the page without a reload.
- **Phone fix.** The phone field always shows a fixed `+1`, so a form with no number posted that text and failed validation. `parseAccountDetails` now reads it as empty.

## Review order

1. `apps/api/src/staff-photos/routes.ts`, for who can read what.
2. `use-staff-photo.ts` and `use-stored-image.ts`, for batching and caching.
3. `staff-shell.tsx`, then the components that pass a practitioner reference to an avatar.

## Review notes

- **Why a route, not wider access.** Most staff policies can read only their own `Practitioner`. Widening them would expose whole records, not only photos. The route reads as the service, and checks each person's clinic role first.
- **Platform admins.** The route uses `validateSchedulingClinic`, so a verified platform admin acting in a clinic sees that clinic's photos. `validateActingClinic` refused them.
- **Patient pages are unchanged.** `StaffPhotoContext` exists only in `StaffShell`, so public and portal pages read nothing and keep initials. Keep `use-staff-photo.ts` free of runtime auth imports: `ProviderAvatar` also runs on public pages.
- **A stale result never shows the wrong person.** Results are matched to the person and the file, so a picker shows initials until the right photo is ready. The same person keeps their photo during a re-read, because the reader rebuilds on every session change and initials would flash across the page.
- **`useOrganizationLogo` stays as an alias** of `useStoredImage`. Renaming its six callers would conflict with #620, so the rename can follow after that lands.
- **Limits.** A colleague's new photo can take up to 30 minutes to reach other people's open tabs. In a video call, only your own tile shows a photo.

## Before release

Photos load from storage in the browser, so staging needs `NEXT_PUBLIC_MEDPLUM_STORAGE_URL` set. It was missing at last check, and without it photos stay as initials.

## Overlap with open PRs

This PR is clean against `dev` and #620. It adds conflicts to #578 and #579, which already conflict with `dev`:

- `today-workspace.tsx`: keep their `showProvider` line and this PR's `providerPractitioner` line.
- `team-table.tsx` (#579 only): #579 reads `entry.photo` from its Team directory, while this PR reads through `useStaffPhoto`. One of the two should win when they meet.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796571708&installation_model_id=432349&pr_number=626&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F626&signature=5727f1e49731a111a2f257e46d4d5a107e097dc508db9acb77eb3a04cf335c0d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/626?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
