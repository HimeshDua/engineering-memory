<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "DM-BUTTON",
  "title": "Comment rules: a link button in the DM with counted clicks",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/dm-button",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/dm-button",
  "claimId": "0072f16c-ac71-490a-91a6-e895f2b012cc",
  "startedAt": "2027-01-01T20:24:38.1466053+05:00",
  "updatedAt": "2027-01-01T22:26:17.8091686+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Next part of the comments plan, stacked on feat/rule-words. It builds the button only.",
  "changeRequest": {
    "provider": "github",
    "id": "981",
    "url": "https://github.com/marzigo/marzigo/pull/981",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/dm-button",
    "title": "Let a comment rule end its message with a button, and count the clicks",
    "updatedAt": "2027-01-01T17:21:35Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# DM-BUTTON: Comment rules: a link button in the DM with counted clicks

## Summary
<!-- engineering-memory:summary:start -->
A comment rule's private message can now end with one button that opens a link, and the owner sees how many people clicked. It is switched off until a person turns it on for a business.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
An automatic private message could only hold a bare link, and the owner could not see whether anyone opened it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
No bug: the message builder sent text only, and rules had no short link of their own.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1536: on Instagram only known followers get the button, the others get the link in the text, and a refused button is never tried again without it.
- D1537: the rule has a short link that counts clicks, and the approved address always wins when that link moved or is gone.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- social.automation (button), packages/core/src/social/rule-button.ts, short links, the Automations page, migration 0126. Off by the switch social.dm_button.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI on 64175e04c: typecheck, lint, all tests and build passed.
- Not checked yet: the button on a real phone as a follower and as a non-follower. That needs the switch on for our own business after a release.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T20:24:38.1466053+05:00 — Task claimed.
- 2027-01-01T20:24:39.3702087+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T21:29:32.0839581+05:00 — An independent GPT review of the button found seven problems (three serious). All seven are fixed with tests: the account network decides the form, an unknown choice stays safe, addresses are compared as written, timed jobs cannot make a rule, only the rule own links count as automatic, the clicks line says what really happens, and the word check reads styled letters.,The rule words branch is merged into this one: a first name and a button work in one message, and the length limits count the longest name. The migration is now 0126.
- 2027-01-01T21:43:11.1009035+05:00 — Part 1 with its review fixes is merged in. Draft PR 981 opened on top of PR 980. A second review by GPT of the joined code is running.
- 2027-01-01T21:57:58.2863227+05:00 — The second review found a name placeholder that went out with its braces in a button label or address, and a label of characters that cannot be seen. Both are refused now, with tests.,First CI run: 2 tests of this part failed, both by what the tests expected. Corrected and pushed.
- 2027-01-01T22:26:17.8091686+05:00 — PR 980 merged as f6cf6584e. This branch now has main in it (1a4c835cf) and its base is main. Himesh said to merge PR 981 when every check is green. The switch social.dm_button stays off. Next: one real comment as a follower and one as a non-follower on our own business after a release.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A comment rule can now end its private message with one button that opens a link, such as "See the menu". The owner sees how many people clicked. It sits on top of #980.

**It is off.** Nothing changes for a business until a person turns on `social.dm_button` for it.

## Who gets the button (D1536)
- **Facebook:** everyone who gets the message.
- **Instagram:** only people Instagram says follow the account. Everyone else gets the same text with the link below it.

Why: Instagram can refuse a button for a person who does not follow the account, and that refusal uses up the one private message a comment can get.

## The link and its clicks (D1537)
- The approved call makes one short link for the rule. Its clicks show in the rule's list and on the Automations page.
- The address the owner approved always wins. If the short link is retired or moved later, the message goes with the approved address, and that click is not counted.
- Before the yes, the owner sees the whole address, who gets the button and whether clicks are counted.

## How to test
Unit, race and route tests cover an unknown follower, a refused button, a moved link, a second try, two workers at once, the switch off and another business's link. An e2e test covers the Automations page. One migration: two new columns only.

## Before it goes on for a customer
On our own business, in production: comment on Instagram as a follower and as a person who does not follow, and once on Facebook. Check the three messages, and that the clicks show after about 10 minutes.

## Plan updates
`social_automation` takes one new field: `button`, with `label` and `url`.

## Not known yet
Whether Instagram really fills in the follower answer on comments. If it never does, everyone on Instagram gets the link in the text.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+non-follower+gets+the+link+below+the+text&expires=1801413639&installation_model_id=444514&pr_number=981&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F981&variant=claim&signature=ddd59f4852f801405dde7a6223d78cf172108a0b244beb56d5bea6ef2ff3380f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgbm9uLWZvbGxvd2VyIGdldHMgdGhlIGxpbmsgYmVsb3cgdGhlIHRleHQiLCJhIG5vbi1mb2xsb3dlciJd.abca305694ad47d0dd4de31f6a252700/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgbm9uLWZvbGxvd2VyIGdldHMgdGhlIGxpbmsgYmVsb3cgdGhlIHRleHQiLCJhIG5vbi1mb2xsb3dlciJd.abca305694ad47d0dd4de31f6a252700/light.svg"><img alt="Prove that a non-follower gets the link below the text" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgbm9uLWZvbGxvd2VyIGdldHMgdGhlIGxpbmsgYmVsb3cgdGhlIHRleHQiLCJhIG5vbi1mb2xsb3dlciJd.abca305694ad47d0dd4de31f6a252700/dark.svg" width="374" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/981?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
