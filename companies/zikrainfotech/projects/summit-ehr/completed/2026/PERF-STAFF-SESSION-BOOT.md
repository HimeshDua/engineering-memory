<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-ehr",
    "taskId":  "PERF-STAFF-SESSION-BOOT",
    "title":  "Cut a round trip and a blank screen off staff session boot",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-ehr",
    "branch":  "perf/staff-session-boot",
    "worktree":  "\\\\wsl$\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\perf\\staff-session-boot",
    "claimId":  "4ae81255-0a14-421f-9757-49efe1ac8c4b",
    "startedAt":  "2026-09-21T20:35:27.5001239+05:00",
    "updatedAt":  "2026-09-21T16:23:04Z",
    "completedAt":  "2026-09-21T16:23:04Z",
    "fixCount":  4,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Adopted the pre-existing branch perf/staff-session-boot and PR 103, authored for this task. Possible matches (PRs 33, 78, 82, 100, 101, 102) touch other surfaces; this task owns only the shared staff auth boot path.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "103",
                          "url":  "https://github.com/Summit-EHR/summit-ehr/pull/103",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "perf/staff-session-boot",
                          "title":  "perf(web): cut a round trip and a blank screen off opening the app",
                          "updatedAt":  "2026-09-21T16:23:06Z",
                          "mergedAt":  "2026-09-21T16:23:04Z",
                          "closedAt":  "2026-09-21T16:23:04Z"
                      }
}
engineering-memory:metadata:end -->

# PERF-STAFF-SESSION-BOOT: Cut a round trip and a blank screen off staff session boot

## Summary
<!-- engineering-memory:summary:start -->
Self-review and correction of PR 103 on perf/staff-session-boot, which removes a serial round trip and a blank screen from the staff session boot.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Opening any staff page showed a centred Checking your session line for one to two seconds, then replaced it with the app shell a layout later. The auth provider read the clinician profile from Medplum, awaited it, and only then asked Summit API for the session, so two network calls ran back to back before anything usable was drawn.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Two independent causes. First, the two verification calls were serialised by an await although Summit API verifies the bearer token itself and never needed the profile read, which is a client-side guard rather than an authority. Second, the AuthGuard loading state drew a line of text instead of the shell geometry it was about to become, so the content edge moved when the app arrived.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Keep every endpoint and failure path unchanged: no check is cached, skipped or weakened, and the server still decides whether a session is real.
- Rejected caching the /v1/session payload in browser storage. Fastest option and the least safe: it puts membership, clinic list and role data at rest and invites action on stale authorization after a role change or revocation.
- Rejected Promise.all for the two boot calls, because it lets a failed session request preempt the missing-profile decision and strand a signed-out visitor on the retry screen.
- Left server-side session-hint middleware out of scope: it lives on feat/ai-chat and bringing it to dev separately would collide with that branch.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Start the Medplum profile read and the /v1/session request together, then await the profile first so a missing profile still decides sign-out even when the session request fails for a non-401 reason. A no-op catch on the abandoned session promise keeps the signed-out path free of unhandled rejections.
2. Replace the centred loading text with SessionSkeleton, built to the real shell geometry (h-svh, 16rem rail, h-14 header gap, top-left rounded surface) so the content edge does not move on arrival. It names no clinic, person or record and carries role=status with aria-busy.
3. Replace the source-grep concurrency test with one that slices the restore callback and asserts both calls appear before the first await, so any reserialisation fails regardless of spelling.
4. Remove every comment the branch added, including the component doc block.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/auth/auth-provider.tsx: the restore callback now starts both round trips before awaiting either.
- apps/web/src/components/auth/auth-guard.tsx: the loading branch renders SessionSkeleton instead of a centred paragraph.
- apps/web/src/components/auth/session-skeleton.tsx: new placeholder component matching the app shell geometry.
- apps/web/src/components/auth/__tests__/auth-experience.test.tsx: two tests, one pinning the placeholder to placeholders only, one pinning the two calls to starting together.
- Behaviour: a cold staff boot loses one serial round trip and draws the shell immediately, and a signed-out visitor makes no session network call at all because the API client short-circuits a missing bearer.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- typecheck, lint, lint:css and build:web pass; 639 of 639 unit tests pass.
- Confirmed in @medplum/core 5.1.36 that the default browser ClientStorage is synchronous, so the MedplumClient constructor restores the access token and issues /auth/me before getBrowserMedplum() returns. That is what makes reading the token one line later safe, and it is the undocumented assumption the parallel start rests on. An async storage init would break it into spurious sign-outs.
- Browser verification was waived by the user for this change.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-21T20:35:27.5001239+05:00 — Task claimed.
- 2026-09-21T20:37:03.0688627+05:00 — Self-reviewed PR 103, corrected two defects that Greptile independently raised the same hour (a failed session request masking the signed-out outcome, and a concurrency test that a serial rewrite would still pass), matched the placeholder to the real shell geometry, removed the comments the branch added, and force-pushed the amended single commit 002ab9df. Greptile threads are not yet replied to.
- 2026-09-21T20:37:07.7618158+05:00 — Out of scope but found while reviewing the boot path: verifyMedplumBearer costs four plus N sequential Medplum round trips on every /v1/* request, because managementClient re-mints a client-credentials login and re-reads /auth/me per request and resolveRoleContext reads each AccessPolicy serially with a per-request cache. It also collapses any unexpected error into 401, so a transient Medplum or management failure signs staff out instead of showing the retry screen. Worth its own task.
- 2026-09-21T21:29:36.1870505+05:00 — PR 103 merged into dev on 2026-09-21 as merge commit f57e73ce. The branch perf/staff-session-boot and its worktree still exist locally and can be removed when convenient. The Greptile threads on the pre-amend commit were never replied to; both findings were already fixed in 002ab9df before the merge.
- 2026-09-21T16:23:04Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What this changes

Opening a staff page meant watching `Checking your sessionΓÇª` for a second or two. Two things caused that, and neither was the verification itself.

**The two checks ran one behind the other.** The auth provider read the clinician's profile from Medplum, waited, then asked Summit API for the session. Summit API verifies the bearer token on its own, so it never needed the profile read to finish first. That read is a client-side guard, not an authority. They now run together, which removes a full round trip.

**The app drew nothing while it waited.** It now draws the shell it is about to become, at the shell's own width, so the app arrives in place instead of replacing a centred line of text a layout later.

## Measured

Traced against staging with a headless browser, from navigation to the page being usable:

| Step | Before |
| --- | --- |
| First request fires | 3.0s (bundle and hydration) |
| `/auth/me` returns | 4.4s |
| `/v1/session` returns | 5.3s |

The two calls are the serial pair this removes. The hydration gap before them is untouched here.

## Why this is safe

- **No check is weakened, skipped, or cached.** The same endpoints are called and the same failures still redirect.
- **The placeholder makes no claim.** No name, no clinic, no record, nothing that would be wrong if the check then failed. It is `role="status"` with `aria-busy`, so assistive technology still hears the wait.
- **Running the calls together makes the server more authoritative, not less.** Previously a client-side profile read could short-circuit before the API was asked. Now the API answers every time. Signed out, that costs one 401 that is thrown away.
- **Deliberately not done:** caching the `/v1/session` payload in browser storage. It is the fastest option and the least safe, putting membership, clinic list and role data at rest and inviting action on stale authorization after a role change or revocation.

## Scope

Only the shared staff auth path. No chat, no `feat/ai-chat` work, nothing that conflicts with it.

A further improvement exists but is not here: deciding on the server, from a session-hint cookie, so the skeleton is in the HTML before any JavaScript runs. That needs middleware and the cookie, which live on `feat/ai-chat` today. Bringing it to `dev` separately would collide with that branch.

## Verification

`typecheck`, `lint`, `lint:css`, `ui-policy`, `build` and 639 unit tests all pass. Two tests added: one pins the placeholder to placeholders only, the other pins the two checks to running together.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/103?ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1792594616&installation_model_id=432349&pr_number=103&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F103&signature=0a16951d3c01b0b50ca2d59f195cc087790b20da1a0855d81995c0d98f7030bd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
