<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-574",
  "title": "Fix the clinic is ready email message",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-574-invite-email-message",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-574",
  "claimId": "5b31b540-915d-4e07-a45f-664a670d18ff",
  "startedAt": "2026-11-17T19:32:03.6049471+05:00",
  "updatedAt": "2026-12-29T22:26:20.3790396+05:00",
  "completedAt": "2026-11-17T22:25:16.8158377+05:00",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only; open PRs checked by diff: #868 edits a template step label in the same dialog, none touches the invite link gating",
  "changeRequest": {
    "provider": "github",
    "id": "873",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/873",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "fix/sdev-574-invite-email-message",
    "title": "SDEV-574: The clinic-ready dialog says the invite was emailed when it was (umbrella, do not merge)",
    "updatedAt": "2026-11-19T17:37:08Z",
    "mergedAt": null,
    "closedAt": "2026-11-19T17:37:08Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-574: Fix the clinic is ready email message

## Summary
<!-- engineering-memory:summary:start -->
On staging, the clinic-ready dialog now says the invite is on its way when the email went out, and offers the link only when the email failed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After creating a clinic on staging, the dialog said staging sends no email and offered Copy invite link, but the invite email arrived within a minute.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
inviteFirstAdmin and resendClinicInvitation in service.ts returned invitationLink whenever SUMMIT_ENV=staging, skipping deliverInvitation's emailSent check; the dialog reads a link as no email.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Fix the API, not only the dialog copy: the API signalled no email when the email had gone out.
- Replace ClinicSetupResult.invitationLink with invite: FirstAdminInvite (emailed, link, joined), because a missing link cannot tell emailed from sent nothing.
- Keep the rule that a retry after the admin has joined emails nobody; report joined instead of resending.
- invitationFor follows invitationLinkState: the newest unused invite or reset request is the live link; SETS_PASSWORD now lives in invitation-email.ts.
- Split umbrella 873 into two independent PRs off dev by cherry-pick, unsquashed.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. inviteFirstAdmin and resendClinicInvitation return delivery.invitationLink (service.ts).
2. 2. invitationFor emails the newest live password link (invitation-email.ts, invitations.ts).
3. 3. FirstAdminInvite outcome drives the clinic-ready dialog and toast (core contract, clinic-setup.ts, use-clinic-create.ts, clinic-create-dialog.tsx).
4. 4. Staff tab resend warns Email not sent with Copy link on staging, and closes a stale warning on the next resend (staff-tab.tsx).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Admin console clinic create dialog and its closing toast (staging wording; joined outcome everywhere).
- Admin console clinic Staff tab resend toast.
- First admin and Team invite emails after a fresh link: the retry now carries a working link (production too).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Each fix has a failing test committed before it.
- Split 879: 658 pass of 661 with --isolate, tsc clean; split 880: 651 pass of 654, tsc and biome clean.
- Reviews: Codex gpt-6.1-sol medium (no defects); two Astra xhigh scoped reviews (four older defects, fixed); Astra xhigh recheck (one defect in a fix, fixed).
- Not run: staging or browser checks; CI on 879 and 880 pending at handoff.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T19:32:03.6049471+05:00 — Task claimed.
- 2026-11-17T19:35:16.5071265+05:00 — Failing API tests committed first: staging plus sent email must return no link (create and resend).
- 2026-11-17T19:35:22.5278181+05:00 — Fix: both functions use delivery.invitationLink; dialog copy now says the email didn't go out; stale comments corrected.
- 2026-11-17T19:35:27.1836709+05:00 — Checks: clinic-setup.test.ts 52 pass; service + invitations tests 131 pass (--isolate); web clinic-create.test.tsx 23 pass; biome check on edited files and tsc build for api and web clean.
- 2026-11-17T19:37:20.3181815+05:00 — Codex gpt-6.1-sol review: no defects found.
- 2026-11-17T19:37:24.3410201+05:00 — PR 873 opened against dev.
- 2026-11-17T19:52:03.0732074+05:00 — Two Astra xhigh reviews (API scope, UI scope): no defect in the original diff; found three older defects and one test gap, all fixed.
- 2026-11-17T19:52:06.2560364+05:00 — Fix 2: invitationFor emails the newest unused invite-or-reset link, so a retry after a fresh link no longer emails a replaced one (also Team's fresh:false invites).
- 2026-11-17T19:52:09.3408271+05:00 — Fix 3: ClinicSetupResult.invitationLink became invite: FirstAdminInvite (emailed, link, joined); a retry for someone already joined no longer claims an invite is on its way.
- 2026-11-17T19:52:12.5130432+05:00 — Fix 4: the admin Staff tab resend warns and offers Copy link when staging's email fails, instead of saying Invite sent again.
- 2026-11-17T19:52:15.6188776+05:00 — Checks: affected API and web tests with --isolate 457 pass of 460; tsc for core, api, web clean; biome check on changed files clean; core tests 1078 pass.
- 2026-11-17T19:59:48.4806802+05:00 — Astra xhigh recheck of the fixes found one defect: a stale Staff tab warning kept a replaced link; fixed by closing it on the next resend, test first.
- 2026-11-17T20:15:45.5836940+05:00 — Split from umbrella 873 (kept, never merges): 879 [1/2] invite messages (branch fix/sdev-574-1-invite-message), 880 [2/2] live invite link (fix/sdev-574-2-live-invite-link); both base dev, independent, cherry-picked unsquashed.
- 2026-11-17T20:15:48.7451558+05:00 — Split checks per branch: 879 tests 658 pass of 661 with --isolate, tsc clean; 880 tests 651 pass of 654, tsc and biome clean; splits merge pairwise and with 868 and 804; combined splits equal the umbrella apart from dev's changes.
- 2026-11-17T20:20:59.7268582+05:00 — Vercel React best-practices pass on the 879 React diff: no changes needed (refs for toast ids, logic in handlers, type-only core import).
- 2026-11-17T20:21:02.6393902+05:00 — Shared PRs 879, 880 and umbrella 873 for review; all three branches pushed with no local changes.
- 2026-11-17T20:21:20.0868196+05:00 — Handoff: awaiting review and CI on 879 and 880 (independent, base dev, either order); 873 is the umbrella and never merges. After a split reaches staging, take the after screenshot of the clinic-ready window. The record links 873, so close it by hand once both splits merge.
- 2026-11-17T20:23:10.8667871+05:00 — Status: needs review. PRs 879 and 880 wait for reviewer approval; umbrella 873 is for reading the whole diff.
- 2026-11-17T22:17:41.4341586+05:00 — PR 879 [1/2] merged 2026-11-17 (merge cf08fad72); the ticket's wrong staging message is fixed on dev.
- 2026-11-17T22:17:51.8013226+05:00 — PR 880 [2/2] still open at completion, CI green, merges cleanly with dev after 879; umbrella 873 stays open by design.
- 2026-11-17T22:18:02.4388904+05:00 — Archived the four review reports (Sol medium, Astra API, Astra UI, Astra recheck) to this task.
- 2026-11-17T22:25:08.1092077+05:00 — Closed as completed at the user's request, without an after screenshot (fix shows only on staging after deploy).
- 2026-11-17T22:25:16.8158377+05:00 — Task closed as completed: Ticket fix merged in PR 879; PR 880 (dead-link fix) open and green; closed at the user's request.
- 2026-12-29T22:26:20.3790396+05:00 — Change request state refreshed: open to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
**Umbrella for review, do not merge.** It merges through its split PRs:

1. #879 [1/2] The first admin's invite messages say what really happened
2. #880 [2/2] A retried invite emails the link that still works

---

On staging, a Summit admin who creates a clinic now sees "The invite is on its way to …" when the invite email goes out. Before, the dialog always said staging sends no email and offered **Copy invite link**, even though the email arrived within a minute.

Two reviews of this PR also found older bugs on the same path. They are fixed here too, so every message about the first admin's invite now says what really happened.

## What changed

- **Staging link only when needed.** `inviteFirstAdmin` and `resendClinicInvitation` in `apps/api/src/management/service.ts` now use the link `deliverInvitation` returns. It comes back only when the email failed on staging. Before, both rebuilt it from `SUMMIT_ENV` alone.
- **The result says what happened.** `ClinicSetupResult.invitationLink` is now `invite: FirstAdminInvite`, with outcome `emailed`, `link` or `joined`. `joined` means the admin had already signed up, so nothing was sent. Before, a retry for someone who had joined emailed nobody, yet the dialog said "The invite is on its way".
- **Dialog and toast.** The finished dialog speaks from the outcome:
  - emailed: "The invite is on its way to …"
  - link: "The invite email didn't go out. Copy the invite link and send it to the first admin."
  - joined: "No email went out. … can sign in now."
  
  The closing toast says "Invite sent to …" only for `emailed`.
- **No dead links on retry.** `invitationFor` in `invitation-email.ts` now emails the newest unused invite or reset link. That is the one `invitationLinkState` accepts. Before, a retry after a fresh link emailed the older invite, and the set-password page refused it as replaced. This also covers Team invites that resend an existing link.
- **Staff tab resend.** On the admin console's Staff tab, a resend whose email fails on staging now says "Email not sent" and offers **Copy link**, as Team does. Before, it said "Invite sent again". A second resend closes the earlier warning, because its link no longer works.

## Review notes

- Each fix has its own failing-test commit first, then the fix commit.
- `SETS_PASSWORD` moved from `invitations.ts` to `invitation-email.ts`, so `invitationFor` and `invitationLinkState` share one rule for which link is live.
- Production never gets a link back, so the `link` outcome and the Staff tab warning appear only on staging.
- The contract field is renamed, not kept beside the old one. During a deploy where the web app is ahead of the API, the dialog shows "… is the first admin." until the API catches up.
- Umbrella PRs #730 and #574 touch `use-clinic-create.ts` and the dialog. They don't merge, but anyone rebasing them will need `invite` in place of `invitationLink`.

<!-- engineering-memory:change-description:end -->
