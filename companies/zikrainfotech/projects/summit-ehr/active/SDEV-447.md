<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-447",
  "title": "MSG-07: Messages view in the Inbox (patient conversation)",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-447-inbox-messages",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-447-inbox-messages",
  "claimId": "7c495039-5ada-494e-a5a3-a6757454c704",
  "startedAt": "2026-10-27T16:13:08.8732112+05:00",
  "updatedAt": "2026-10-30T19:48:19.6839139+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical keyword matches (inbox/messages words); SDEV-403 inbox is the base, not overlapping work",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-447: MSG-07: Messages view in the Inbox (patient conversation)

## Summary
<!-- engineering-memory:summary:start -->
Staff get a Messages tab in the Inbox to read and answer real patient portal conversations, and patients get a redesigned portal on desktop and mobile.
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
- 2026-10-27T16:13:08.8732112+05:00 — Task claimed.
- 2026-10-27T16:23:42.1464568+05:00 — Branch feat/sdev-447-inbox-messages: origin/dev plus merge of feat/sdev-403-fax-inbox (nav.ts conflict: dropped Fax, Referrals, Encounters nav items). One feature commit c2645e149, not pushed, no PR.
- 2026-10-27T16:23:46.7984678+05:00 — Data shape (for Atika): PortalConversation and PortalMessage in packages/core/src/messages/conversation.ts; message kinds patient, staff, summit, note; staff has readAt and alert (sent, delivered, failed+reason); conversation has flagged, textsOff, staffReadAt. Source interface PortalMessagesSource in apps/web/src/lib/messages.
- 2026-10-27T16:23:50.4962577+05:00 — Checks run: typecheck, biome on edited files, core + source + messages-view DOM tests, existing inbox/nav/ui-policy suites (all pass). Codex second opinion found one real issue (no Back on unknown conversation id), fixed. No browser check run.
- 2026-10-27T17:29:04.5907243+05:00 — Round 2: merged new feat/sdev-403-fax-inbox then origin/dev (nav.ts took umbrella side); fixed onSigned type from the dev merge (64ddb9446). Commit 884d1a595: reusable components/messages (thread, composer, panel, hooks), browser fake API behind PortalMessagesSource, Unread/STAT filters, tab unread badge, Retry failed text, Ctrl/Cmd+Enter.
- 2026-10-27T17:29:13.3958559+05:00 — Fake data must be removed before any PR; local audit at .tmp/sdev-447/fake-data-audit.md in the worktree lists files, the empty-source replacement and a grep check.
- 2026-10-27T17:29:19.4898485+05:00 — Codex review round 2 found 3 real issues (fake overwrote other tabs, failed send lost with newer draft, held row bypassed STAT filter); all fixed with tests. 290 related tests, typecheck and lint pass; no browser check.
- 2026-10-27T17:47:22.6313109+05:00 — Commit a9f44922f: Inbox tabs get their own full-width row (equal columns), actions moved beside search in all four views; single composer with Reply/Team note modes and per-mode drafts. 292 related tests, typecheck, lint pass. Branch web runs on :3002 (.tmp/msg-web).
- 2026-10-27T22:27:39.2279187+05:00 — Since the last note, 15 commits on feat/sdev-447-inbox-messages: avatars and New messages line, day dividers, STAT and Notifications-off explanations, rose Messages section colour, clearer list, thread topics and whole-thread search, safer writes, guardian senders, more alert states, paged long threads, Enter sends and Shift+Enter makes a new line
- 2026-10-27T22:27:43.0339541+05:00 — Branch is local only (no origin copy, no PR) and 63 commits behind origin/dev; fake data still must be removed before any PR
- 2026-10-28T22:04:11.0577538+05:00 — Refresh verified a clean Messages worktree at 3a87141a9 on feat/sdev-447-inbox-messages. Live remote branch lookup returned no matching branch and the live open PR list has no Messages PR. Work remains local; the recorded requirement to remove fake data before a PR still applies. No new application verification was performed.
- 2026-10-29T16:36:48.0242497+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-447-after.png
- 2026-10-29T16:37:22.3587187+05:00 — Branch pushed to origin at 3a87141a9; no PR yet, fake data still in the branch
- 2026-10-29T17:01:47.3057786+05:00 — Merged PR #508 (origin/patient-portal) into the branch; backend taken unchanged
- 2026-10-29T17:01:50.2411561+05:00 — Messages view rewired to PR #508 hooks; fake source, STAT, team notes, text status, Notifications off and patient Read removed (no backend data)
- 2026-10-29T17:01:53.4438188+05:00 — Codex review found 4 real issues (unconfirmed send lost on navigation, draft write order, late draft load, read before messages load); all fixed with tests
- 2026-10-29T17:12:05.2142057+05:00 — Merged origin/dev (f864d50ef): dev 0033_patient_number_counters clashes with PR #508 0033-0038 numbering; kept both lists unchanged, PR #508 should renumber. Local stack seeded and rebuilt from this branch; migrations through 0038 applied
- 2026-10-29T17:28:28.3832143+05:00 — Pushed f864d50ef (PR #508 merge, Messages rewire, review fixes, dev merge); no PR yet
- 2026-10-29T18:47:24.7613712+05:00 — Messages UI/UX pass plus Codex audit fixes (double send, draft order, unseen-message send, Take rule, read timing, attachments as one list); pushed bf4325e3e
- 2026-10-30T14:26:38.1854764+05:00 — Merged origin/dev and PR 513 (portal-appointments, unmerged) into the branch; check-in on Home and Appointments now handles its new answers (paperwork hold with Check in now, early/late/Telehealth refusals); stack rebuilt
- 2026-10-30T16:35:01.2939775+05:00 — Inbox edit/withdraw moved into the reply box like the portal; Codex review found 1 real bug (cancelled change text came back on reopen), fixed in 6945dded3
- 2026-10-30T17:15:37.6682613+05:00 — Pushed 20 UI commits (02808e288..d18e5202f): inline images and photo stack, Inbox reply-box edit/withdraw, Take hover card, away quick choices, recipient list, file previews; no PR yet
- 2026-10-30T19:48:19.6839139+05:00 — Status check 2026-10-30: patient portal PR 508 merged into dev on 2026-10-29, so the backend this branch uses is now in dev. Branch has no PR; remote head b514101fe is 119 commits ahead and 13 behind dev; 3 local portal UI commits (23798e02f..f1dc4c720) not pushed yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
