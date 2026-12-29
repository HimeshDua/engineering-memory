<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-363",
  "title": "Warn about patient privacy in replies, and never block the owner",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-363-privacy-warning",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-363",
  "claimId": "65a9008e-bac3-42d5-ab34-b8656d1676ba",
  "startedAt": "2026-12-28T23:00:35.1238377+05:00",
  "updatedAt": "2026-12-29T18:34:19.9368616+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket from the 28 December product fixes list. Open PRs 884, 883, 870, 599 and 537 were checked by hand with gh and none touch these files; the other matches are finished work.",
  "changeRequest": {
    "provider": "github",
    "id": "909",
    "url": "https://github.com/marzigo/marzigo/pull/909",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-363-privacy-warning",
    "title": "THECMO-363: Warn about patient privacy in replies, and never block the owner",
    "updatedAt": "2026-12-29T13:33:30Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- GitHub CI on PR 909: the required check job passed on commit 8e6ac19c5. The first run failed on one test, because the new clinic tests reused reviewer names; each now has its own name.
- GitHub CI on PR 909, ready run on commit 8e6ac19c5: the check job, Preview, MCP Inspector and e2e passed. No person has tried the warning in an AI chat yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T23:00:35.1238377+05:00 — Task claimed.
- 2026-12-28T23:00:36.3734726+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T23:26:10.6383458+05:00 — Built, reviewed and committed locally in two commits. Next: Himesh says yes to the push and the draft PR, then CI runs the checks.
- 2026-12-29T16:54:27.7659804+05:00 — Decision renumbered to D1437 and its text corrected, in a third local commit. Still not pushed. Before the push: merge main and solve one conflict in apps/app/src/tools/schedule.ts (D1428 changed the same lines).
- 2026-12-29T17:31:57.9282342+05:00 — Himesh said to share the PR. Main merged in, the schedule.ts conflict fixed by keeping both changes, branch pushed, draft PR 909 open. PR 898 (D1424) is merged, so the words leave a social reply approval after 30 days. CI is the first run of tests, typecheck and lint.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

For a clinic, Marzigo refused a review reply that hinted the person is a patient, and the owner could not go ahead. Now it warns, asks, and does what the owner says. Decided by Sami, point 6 of the 28 December product fixes.

- **A warning in place of the refusal.** The approval preview starts with: "This reply may show that this person is or was a patient. That can break health privacy rules. The words: "...". Post it anyway?" A yes posts the original. Nothing refuses it after the yes, or when a timed job runs.
- **Public comment replies** show the same warning. They were not checked before.
- **Automatic comment replies** show it once, when the rule is made or turned back on.
- **More wording is caught:** "You were never a customer of ours", "You have never been a client here", "Thanks for being a loyal customer", "no record of you" and similar. "Our customer service team" and "we care about our clients" pass.
- **The line "Checked against the clinic rule"** never shows beside a warning.
- **A record is kept.** The usage log says the warning was `shown`, then `accepted`. The exact words are in the approval's preview. On a social reply they go after 30 days with the rest of the reply (D1424).
- **Skills:** healthcare, reviews, social inbox and comment automation tell the AI to show the warning, offer a safer version, and post the original after a yes to it.

No migration and no price change. Decision: D1437.

The memory review uses the same word check to keep patient details out of a clinic's notes. It still skips those notes, now with the wider wording.

## How to test

CI runs the new tests. The main ones:

- `packages/core/test/business-profile.test.ts`: which words are found, quoted as written, and which general replies pass.
- `apps/app/test/tools/business-profile.test.ts`: a yes posts the original, a safer text needs its own yes, the confirm link, and a timed reply.
- `apps/app/test/tools/social-inbox.test.ts`: public comment replies and comment rules.
- `packages/core/test/approvals/approvals.test.ts` and `prompt.test.ts`: the `shown` and `accepted` record, and the warning in the AI app's own prompt.

By hand, with a clinic business: ask the AI to reply "You were never a customer of ours" to a review. The preview shows the warning and the words. Say yes, and that exact reply is posted.

## Screenshots

None: no screen changed. The warning shows in the AI chat.

## Follow-ups

- The check reads English only. The healthcare skill tells the AI to read replies in other languages itself.
- Nothing removes the quoted words yet from the preview of a review reply or a comment rule.

## Spec questions

- Private replies, direct messages and the first-message rule show no warning, because the ticket names public comment replies and automatic comment replies. Should they?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+long+reply+keeps+its+privacy+warning+whole&expires=1801139499&installation_model_id=444514&pr_number=909&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F909&variant=claim&signature=f3e25b358da116c181e774a3a40c502d89269dd19bc3a7691e11657f6ec23d31"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgbG9uZyByZXBseSBrZWVwcyBpdHMgcHJpdmFjeSB3YXJuaW5nIHdob2xlIiwia2VlcHMgaXRzIHByaXZhY3kgd2FybmluZyB3aG9sZSJd.fab6513ebef9f412eabaffb2aff476b8/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgbG9uZyByZXBseSBrZWVwcyBpdHMgcHJpdmFjeSB3YXJuaW5nIHdob2xlIiwia2VlcHMgaXRzIHByaXZhY3kgd2FybmluZyB3aG9sZSJd.fab6513ebef9f412eabaffb2aff476b8/light.svg"><img alt="Prove that a long reply keeps its privacy warning whole" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgbG9uZyByZXBseSBrZWVwcyBpdHMgcHJpdmFjeSB3YXJuaW5nIHdob2xlIiwia2VlcHMgaXRzIHByaXZhY3kgd2FybmluZyB3aG9sZSJd.fab6513ebef9f412eabaffb2aff476b8/dark.svg" width="391" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/909?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
