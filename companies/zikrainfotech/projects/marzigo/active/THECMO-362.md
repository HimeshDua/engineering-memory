<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-362",
  "title": "Sami asked: ask the owner to keep or remove accounts when a person leaves a business",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-362-leaver-accounts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-362",
  "claimId": "43de86e3-4647-47da-9f4b-f99a85c50b94",
  "startedAt": "2026-12-30T17:07:58.7601829+05:00",
  "updatedAt": "2026-12-30T12:35:56Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Name matches only: THECMO-383 is a sticker skill, REPLY-DELETE-GOOGLE-LINK changes the review reply link. No record, branch or open PR handles a leaving person's connected accounts.",
  "changeRequest": {
    "provider": "github",
    "id": "926",
    "url": "https://github.com/marzigo/marzigo/pull/926",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-362-leaver-accounts",
    "title": "THECMO-362: ask about a person's accounts when they leave a business",
    "updatedAt": "2026-12-30T12:35:56Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-362: Sami asked: ask the owner to keep or remove accounts when a person leaves a business

## Summary
<!-- engineering-memory:summary:start -->
When a person leaves a business, the owner will choose which of their connected accounts to keep, so the business stops paying for accounts nobody wants.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
When a person leaves a business, the accounts they connected stay connected and the business keeps paying for them, and nobody is asked.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Sami decided this feature on 2026-12-28 (point 5 of the 12 product fixes).
- Proposed, waiting for Himesh: business accounts start on Keep, the person own mailbox starts on Remove, and accounts missing from the request are kept.
- Proposed, waiting for Himesh: a person who leaves alone triggers one email to the owners, with no pop-up.
- Scope, 2026-12-30: this covers a person whom an owner or admin removes, and a person who leaves by themselves. Marzigo cannot know that somebody quit when nobody removed them.
- Out of scope, 2026-12-30: an owner who works alone and stops using Marzigo. Unpaid accounts already pause and later disconnect, and THECMO-368 will email about unused accounts that are still paid for.
- Approved by Himesh on 2026-12-30: the two proposed points above, built as D1455.,A removal the supplier is still running counts as not done, also on the Connections page, so a paid account never drops out of sight.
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
- 2026-12-30T17:07:58.7601829+05:00 — Task claimed.
- 2026-12-30T17:08:02.9476859+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T17:12:46.4717585+05:00 — Interactive mock-up of the pop-up and the owner email made for review. No product code written; waiting for the go-ahead.
- 2026-12-30T17:19:58.0896025+05:00 — Ticket set to In Progress in Project OS. Before and after screenshots of removing a person on the Team page are owed for the weekly demo.
- 2026-12-30T17:26:08.8872858+05:00 — Himesh approved the plan and mock-up. Built the list and removal routes, the Team page pop-up, the owner email for leavers and their tests (D1455). Committed locally, not pushed. No tests run yet: they run in CI.
- 2026-12-30T17:32:34.5750941+05:00 — Independent high-risk review found five issues, all fixed in a second local commit: retry replayed the old refusal, a clean-up error dropped the choices, a reconnected account kept its first owner, a closed tab could stop the work, and the help article was out of date. The fixes were not reviewed again. Waiting for Himesh before the first push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When a person leaves a business, the accounts they connected stayed connected and kept their daily charge, and nobody was asked. Now the owner decides.

- **Remove on the Team page** lists each account the person connected, with its monthly cost and a keep or remove choice.
  - Business accounts (Facebook, Instagram, ads, store) start on Keep. The pop-up says how many scheduled posts stop if one is removed.
  - The person's own Gmail or Outlook starts on Remove. The pop-up says that its calendar and files stop too.
  - A person who connected nothing gets today's plain question.
- **A person who leaves by themselves:** the owners get one email with the list. Nothing is disconnected.
- **The server reads the list itself (D1455).** An id that is not one of this person's accounts in this business refuses the whole request, and nothing changes.
- **A platform that refuses never keeps the person in.** The pop-up names what is still connected and offers Try again.

## Changes outside the pop-up

- **Disconnect on the Connections page:** when the supplier is still working on a removal after about 8 seconds, the account now stays listed and can be tried again. Before, it was marked removed at once, so a removal that failed later left a paid account nobody could see.
- **A failed removal is sent once more with a new key.** The supplier replays its first answer for the same key, so a second try repeated the old refusal for up to 10 minutes.
- **An account that is removed and connected again** now belongs to the person who connected it again.
- The help article about teams describes the new choice.

No migration.

## How to test

1. Invite a teammate, and connect an account while signed in as them.
2. As the owner, open Settings, Team and press Remove next to their name. Check the choices and the total, then confirm.
3. Open Connections: only the accounts you kept are there.
4. As another teammate with a connected account, leave the business. The owners get the email.

Tests cover keep, remove, a mix, a refusal and a second try, a removal still running, another business's id, an admin, a member, and a person who leaves by themselves. The e2e test `tests/settings/remove-person.e2e.ts` covers 375 px, light and dark, the keyboard and axe.

An independent high-risk review ran on the first commit, and its five findings are fixed. A short review of those fixes is still running. Tests, types and lint run in CI only.

## Screenshots

- [ ] Before and after of the Remove pop-up, still to be added.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+failed+account+removal+can+be+retried&expires=1801226156&installation_model_id=444514&pr_number=926&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F926&variant=claim&signature=61d1541f7710a3fbb3dbea23592b0a182a5158c74c4bae8d3c696517098870e9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgZmFpbGVkIGFjY291bnQgcmVtb3ZhbCBjYW4gYmUgcmV0cmllZCIsbnVsbF0.0ef5d6b024d78f1b3946675f57c59bd6/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgZmFpbGVkIGFjY291bnQgcmVtb3ZhbCBjYW4gYmUgcmV0cmllZCIsbnVsbF0.0ef5d6b024d78f1b3946675f57c59bd6/light.svg"><img alt="Prove that a failed account removal can be retried" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgZmFpbGVkIGFjY291bnQgcmVtb3ZhbCBjYW4gYmUgcmV0cmllZCIsbnVsbF0.0ef5d6b024d78f1b3946675f57c59bd6/dark.svg" width="353" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/926?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
