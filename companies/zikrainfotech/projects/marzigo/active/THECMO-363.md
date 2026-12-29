<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-363",
  "title": "Warn about patient privacy in replies, and never block the owner",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-363-privacy-warning",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-363",
  "claimId": "65a9008e-bac3-42d5-ab34-b8656d1676ba",
  "startedAt": "2026-12-28T23:00:35.1238377+05:00",
  "updatedAt": "2026-12-29T16:54:27.7659804+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket from the 28 December product fixes list. Open PRs 884, 883, 870, 599 and 537 were checked by hand with gh and none touch these files; the other matches are finished work.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-363: Warn about patient privacy in replies, and never block the owner

## Summary
<!-- engineering-memory:summary:start -->
A clinic owner is now warned, with the exact words, when a reply may show someone is a patient, and their yes posts the reply as they wrote it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
For clinics, a review reply that hinted the person is a patient was refused and the owner could not go ahead. Public comment replies and automatic comment rules were not checked at all, and customer, client and no-record wording passed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Card 34 put the clinic check in validateReply, which refuses before the approval preview and again after the yes, so the owner had no point to decide. The word rules covered patient and care words only.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1421: warn in the approval preview and never refuse, before the yes, after it, or when a timed job runs (decided by Sami)
- D1421: the warning covers review replies, public comment replies, and comment rules (keyword and welcome) when made or turned back on
- D1421: private replies, direct messages and the first-message rule show no warning, since they reach one person in private
- D1421: no new table; the approval row keeps the warning words and the yes, and the usage row says shown or accepted
- The warning is the first preview field and a timed job lifts it to the top, so no cut of a long preview hides it
- The decision is now D1437: main took D1421 for another decision (PR 893), so every D1421 line above means D1437
- The warning words leave a social reply approval 30 days after the ask, by D1424 in PR 898 (not merged on 2026-12-29); nothing removes them yet from a review reply or a comment rule
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The clinic refusal is gone: the approval preview shows a warning with the exact words, and a yes posts the original
2. Public comment replies and automatic comment rules show the same warning
3. Customer, client and no-record wording is caught, and the checked line never shows beside a warning
4. The approval and usage log keep that the warning was shown and accepted
5. The healthcare, reviews, social inbox and comment automation skills tell the AI to warn and then do what the owner says
6. Review findings fixed: more customer wording, and a failed second read of the review or comment no longer drops the warning
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/business-profile/privacy.ts: wider wording, exact original words, privacyWarning
- apps/app/src/tools/business-profile.ts, zernio-inbox.ts and schedule.ts: previews carry privacy_warning
- packages/core/src/approvals/gate.ts: usage row note shown or accepted
- skills marzigo-pack-healthcare 1.3.0, marzigo-reviews 1.4.3, marzigo-social-inbox 1.2.5, marzigo-comment-automation 1.2.1
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent read-only review (Opus): no path still refuses; its two findings were fixed
- A small node script compared the 66 wording rows of the unit test with the real check: 0 mismatches
- Skill index rebuilt with node skills/build/cli.ts; edited files formatted with biome
- Not run: tests, typecheck and lint. They run in GitHub CI after the push
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T23:00:35.1238377+05:00 — Task claimed.
- 2026-12-28T23:00:36.3734726+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T23:26:10.6383458+05:00 — Built, reviewed and committed locally in two commits. Next: Himesh says yes to the push and the draft PR, then CI runs the checks.
- 2026-12-29T16:54:27.7659804+05:00 — Decision renumbered to D1437 and its text corrected, in a third local commit. Still not pushed. Before the push: merge main and solve one conflict in apps/app/src/tools/schedule.ts (D1428 changed the same lines).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned draft PR, THECMO-363: Warn about patient privacy in replies, and never block the owner. A clinic reply that may show a patient gets a warning with the exact words in the approval preview, and a yes posts it as written. Covers review replies, public comment replies and automatic comment rules (D1437).
<!-- engineering-memory:change-description:end -->
