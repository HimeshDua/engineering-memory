<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-613",
  "title": "Upload patient profile picture",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "dev",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "bc3d1086-3c7e-4690-8af8-acd4fb79eea4",
  "startedAt": "2026-11-19T15:33:37.7268699+05:00",
  "updatedAt": "2026-11-19T22:33:01.6104489+05:00",
  "completedAt": "2026-11-19T22:33:01.6104489+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or branch sets Patient.photo; matches are keyword hits (inbox, booking, release notes) and the merged ID/card photo work, which files DocumentReferences, not the patient's own photo.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-613: Upload patient profile picture

## Summary
<!-- engineering-memory:summary:start -->
Staff can add, change and remove a patient's photo from the chart, and patients or guardians can do the same in the portal; the photo shows on cards, the patient table and the visit header.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff cannot add a patient's photo anywhere: nothing sets Patient.photo. The chart banner shows one only if it is already on file; lists and the visit header show initials.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Artifact prototype first (user, 2026-11-19); code only when asked.
- Front desk will see and set patient photos (user, 2026-11-19): lift the photo hide/readonly from the front-desk Patient rule from PR 40.
- File upload only; desktop webcam capture is a follow-up (user, 2026-11-19).
- Upload goes through the Summit API: staff roles may create Binary only for their own Practitioner, so the API stores the image with the patient as securityContext, like the clinic logo.
- Medplum 5.1.36 rewrites signed attachment links back to Binary/<id> on update, so Edit patient saves keep the photo intact.
- Planned API: PUT and DELETE /v1/patients/:id/photo; checks clinic and patient as the staff member, raw createBinary with Patient securityContext, then Patient update with If-Match plus an AuditEvent in one transaction; patient expunge must also remove photo Binaries.
- Direction A only (user, 2026-11-19): the chart banner avatar is the photo control; no photo row in Edit patient.
- Patient-side upload kept out of SDEV-613: paperwork selfie recommended as a follow-up reusing the same API save; portal upload deferred (patients' own Patient is read only today).
- Scope (user, 2026-11-19): SDEV-613 is the single ticket for staff upload (A), patient upload in paperwork, and patient upload in the portal. Supersedes the earlier follow-up/deferral split.
- Photo writes go through apps/api as the service identity: one transaction with a tagged Binary, the Patient (If-Match) and an AuditEvent; a 512 KB JPEG cap keeps it under Medplum's 1 MB JSON body.
- Front desk now reads Patient.photo (dropped from hiddenFields); photo stays readonly for direct FHIR writes so only the API writes it.
- Staff upload stays full (summit-poc does the same); patients and guardians can add, replace and remove; last change wins.
- Paperwork photo deferred: summit-poc removed its paperwork photo question in Frisco feedback round 2 (a74a54ce); ask the team why before building it.
- Portal desktop: no Profile photo dialog (user, 2026-11-19). The sidebar row opens the file picker, or a Change/Remove menu once a photo is set.
- E2E finding fixed: photo refusals threw plain Error, so the portal toast said Choose a different photo. validateProfilePhoto now throws UserFacingError.
- E2E finding fixed: guardian desktop row read as the guardian own photo; it now names the child (Riley photo), like the home page.
- E2E finding fixed: a guardian upload was saved with source patient; source is now guardian and staff see Added by a parent or guardian.
- Paperwork photo upload waits for a team answer on why summit-poc dropped it (Frisco feedback round 2). If built: fourth PR, photo applies to the chart only after staff review.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 2. Patients and guardians add, change and remove the photo in the portal (phone Account sheet, desktop sidebar row and menu).
2. 3. API photo routes write a tagged Binary, the Patient (If-Match) and an AuditEvent in one transaction; JPEG cap 512 KB; source staff, patient or guardian.
3. 4. Front desk reads photos; every staff Patient rule keeps photo read only, so only the API writes it.
4. 5. Permanent delete erases every photo file: pages all history and reads a Binary history when Medplum answers 410.
5. 6. Review fixes: one readClinicPatient check; failed saves shown in toasts; stored image cache capped at 200; portal photo calls via shared portalSend with 401 sign-out and 429 Retry-After.
6. Staff add, change and remove a patient photo from the chart banner avatar (all 5 staff roles in the patient clinic).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Portal Account sheet and desktop sidebar row add, change or remove the selected patient photo; guardian rows name the child.
- Files: packages/core (photo contract, role policies), apps/api/src/patients (photo, photo-routes, clinic-patient, deletion/expunge), apps/api/src/portal/records/photo.ts, apps/web chart-photo, patient-avatar, use-stored-image, portal-api, portal-context, portal-photo, portal-photo-controls, shared photo editor.
- Staff chart banner avatar becomes the photo control; photo shows on patient cards, patient table and visit header.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted tests: API 55 (photo, photo routes, portal photo, deletion, documents), core 26, seed policy 23, web 162 isolated; tsc api/core/web clean; biome check and ui-policy clean on changed files.
- Codex deep review (gpt-6-astra high) found one real issue: expunge read only the newest 100 history versions; fixed with paging and a test with a photo on page two.
- After review fixes: API photo tests 82, portal 119 plus portal photo 12, chart photo 7, stored image cache 1, tests/stack patients-ui 15 pass; bun run typecheck clean on splits 1-3; biome clean on changed files.
- CI green on 967, 968, 969 and 970 (validate, check, release-notes) on 2026-11-19 after the review fixes.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-19T15:33:37.7268699+05:00 — Task claimed.
- 2026-11-19T15:41:15.8709187+05:00 — Design canvas prototype for review: https://claude.ai/artifact/GpGRiEjVmwd4Lh4Rajsphs (A chart banner avatar, recommended; B Edit patient photo row; shared crop dialog; where photos show). Source in .tmp/sdev-613-canvas.
- 2026-11-19T15:41:20.7726591+05:00 — Before screenshot not taken: starting the local stack was refused by the permission check; the chart banner is unchanged until code lands.
- 2026-11-19T16:13:32.2811531+05:00 — Canvas row 3 added: paperwork photo on the Photo ID step (phone, with crop) and portal Account sheet (self and guardian); staff photo menu shows who added the photo.
- 2026-11-19T17:30:53.0021956+05:00 — Task rebound: Code phase starts in the planned worktree after the prototype phase in the main checkout
- 2026-11-19T17:47:19.0638418+05:00 — Before screenshot not taken: the user said not to run checks on the :3000 stack; a side web on :3002 needs the user's OK.
- 2026-11-19T17:56:47.6262128+05:00 — Branch feat/sdev-613-patient-photo has 5 local commits (core contract, API, staff web, portal web, expunge fix); not pushed; no browser check yet.
- 2026-11-19T18:06:48.2814701+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-613-before.png
- 2026-11-19T18:19:56.2528881+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-613-after.png
- 2026-11-19T18:20:00.6389066+05:00 — Browser checks on the local :3000 stack with branch code: staff add, menu provenance, patient list photo and remove; portal phone add and desktop Profile photo dialog with remove; staff sees Added by the patient. No 5xx.
- 2026-11-19T18:20:04.5358539+05:00 — Not checked in a browser: guardian upload (seeded guardian email is sealed), front desk view (stored access policies need a reseed or super-admin patch).
- 2026-11-19T18:24:35.3669061+05:00 — Desktop sidebar dialog replaced by a direct picker and menu; DOM tests, lint and web typecheck pass. Not browser-checked: the :3000 web container was stopped outside this session.
- 2026-11-19T19:08:46.0811069+05:00 — Merged origin/dev (33 commits); local stack now runs from this worktree, reseeded so the front-desk and service photo rules are live.
- 2026-11-19T19:08:49.2309201+05:00 — E2E: 7 browser scenarios with cursor videos, 47/47 checks pass (staff add/change/list, front desk change/remove, portal phone and desktop, guardian, staff views of patient and guardian photos). Harness and videos in .tmp/e2e-sdev-613; videos archived under this task.
- 2026-11-19T19:09:01.8677441+05:00 — Checks: portal photo, portal shell, chart photo, core contract and API photo tests pass; biome on changed files; tsc for core, api and web clean. No new cross-family review for these small fixes.
- 2026-11-19T20:05:54.8501887+05:00 — PRs opened: umbrella 967 (do not merge), splits 968 [1/3] API, 969 [2/3] staff chart, 970 [3/3] portal; stacked, merge in order with regular merge commits. set-change refused: the task is bound to the main checkout on dev, so no PR is linked in this record.
- 2026-11-19T20:05:57.8629025+05:00 — Split check found a real gap: tests/stack/patients-ui.test.ts (Door 1) did not list chart-photo.tsx as an API caller. Fixed on 969 and the umbrella. Docs line now names a guardian as a photo source.
- 2026-11-19T20:06:01.0820431+05:00 — Seven e2e videos (WebM) uploaded as GitHub attachments and embedded: all 7 on 967, 4 staff videos on 969, 3 portal videos on 970.
- 2026-11-19T20:06:04.2205305+05:00 — Checks per split branch: tsc --build 0 errors, biome lint clean on changed files; tests 1938 pass (part 1 areas), 3016 of 3019 (part 2, the 2 schedule list fails pass alone 61/61 with a 60 s timeout, Door 1 fixed after), 675 pass (part 3 areas); tests/stack 535 pass on parts 1 and 2; merge-tree clean against dev.
- 2026-11-19T20:34:11.5172141+05:00 — Role check (user asked): API matrix run live for all 5 staff roles (save, show, edit-save, direct write, remove, other patient, other clinic) plus browser checks for provider and support staff; portal self and guardian covered by the e2e videos.
- 2026-11-19T20:34:14.4407152+05:00 — Fix: admins, providers and support staff could change or remove Patient.photo by a direct FHIR write, skipping the API checks and audit event. Every staff Patient rule now keeps photo read only (withReadOnlyPhoto in role-policies.ts); verified live after a local policy reconcile.
- 2026-11-19T20:34:17.3318638+05:00 — Fix (found by Codex deep role review, reproduced live): permanent delete left photo files stored, because Medplum 5.1.36 reads a Binary securityContext on read and the soft-deleted patient answers 410. Expunge now reads the newest Binary version on 410 to check the owner; live probe erases current and replaced photos.
- 2026-11-19T20:34:20.3812829+05:00 — Staging needs no manual policy step: the deploy runs migrate-staging-roles.mjs, which reconciles every role policy and the service policy. Platform admin opens charts only after picking a clinic (unchanged code), so the chart photo control is not reachable without that.
- 2026-11-19T20:34:23.3909722+05:00 — Pushed to 967-970 as forward merges (no force-push). Checks: core 1117 pass, API patients 132 pass, stack tip 1874 pass (api patients, portal, core, tests/stack), tsc and biome lint clean, merge-tree clean against dev.
- 2026-11-19T21:17:20.2072635+05:00 — CI fixed on 967-970: photo routes added to route-table snapshots; settings-archive fixture opens the packet Picker from its chevron (a dev break from #954 plus the Picker combobox change, not caused by SDEV-613). All four PRs green; 968 needed one rerun of a flaky today-list timeout.
- 2026-11-19T21:29:04.7135044+05:00 — Task resumed.
- 2026-11-19T22:14:30.5884012+05:00 — Review fixes for abdullahz360 (6 threads, all resolved): one readClinicPatient check (968); chart save failure as toast, stored image cache capped at 200, unused cn removed (969); portal photo calls via shared portalSend and session send with 401 sign-out and 429 Retry-After, save failure as toast (970). Dev merged into the stack, keeping dev own settings-archive fixture fix.
- 2026-11-19T22:28:02.7206824+05:00 — Handoff: all four PRs green and review threads resolved; merge 968, 969, 970 in order with regular merge commits; 967 never merges. Open: paperwork photo and patient-replaces-staff-photo questions for the team. All local containers stopped at the user request; the stack still points at the umbrella worktree.
- 2026-11-19T22:32:55.1171221+05:00 — Live status 2026-11-19: split PRs #968, #969 and #970 merged; umbrella #967 stays open and never merges.
- 2026-11-19T22:33:01.6104489+05:00 — Task closed as completed: All three split PRs (#968, #969, #970) merged on 2026-11-19.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Umbrella PR 967 (do not merge) plus 3 stacked splits to merge in order with regular merge commits: 968 [1/3] API saves and removes patient photos (base dev), 969 [2/3] staff chart photo (base 968), 970 [3/3] portal photo for patients and guardians (base 969). Each body has the relevant e2e videos; the umbrella has all 7.
<!-- engineering-memory:change-description:end -->
