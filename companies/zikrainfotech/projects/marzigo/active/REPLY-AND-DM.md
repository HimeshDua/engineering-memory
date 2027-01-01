<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "REPLY-AND-DM",
  "title": "One comment gets a public reply and a DM",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/reply-and-dm",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/reply-and-dm",
  "claimId": "0ab3b5f8-9398-4d90-84fa-475b73fb61be",
  "startedAt": "2027-01-01T15:51:25.6597021+05:00",
  "updatedAt": "2027-01-01T12:29:01Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "One part of the comments and messages plan; each part has its own files and branch",
  "changeRequest": {
    "provider": "github",
    "id": "966",
    "url": "https://github.com/marzigo/marzigo/pull/966",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/reply-and-dm",
    "title": "Let one comment rule send a private message and then reply in public",
    "updatedAt": "2027-01-01T12:29:01Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# REPLY-AND-DM: One comment gets a public reply and a DM

## Summary
<!-- engineering-memory:summary:start -->
One comment can now get a private message and then a public reply. Off until it is turned on. Asked by Sami.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A comment got either a public reply or a DM, never both.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The rule tool refused two kinds of answer on one rule, and a comment had one send row with one outcome.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1513: the DM goes first, the public reply follows only after it went, and a failed DM says nothing in public.
- D1514: up to 5 approved texts of each kind, used in turn. Long ones are approved on a Marzigo page.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Private message plus public reply on Instagram and Facebook, with the switch social.reply_and_dm.
2. The rule's list says in plain words why an answer did not go.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/social (rules, rule-run), apps/app zernio-inbox tool and confirm page, apps/web Automations, migration 0120.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, its findings fixed, then a recheck.
- The reviewers' and builders' own scripts ran the real modules. Formatter, generators and bundles are clean. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 966.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T15:51:25.6597021+05:00 — Task claimed.
- 2027-01-01T15:51:26.5363464+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:32:01.7477044+05:00 — Before it goes on for a customer: one real comment on Instagram and one on Facebook, on our own business.
- 2027-01-01T17:32:02.9985889+05:00 — A timed rule with a preview over 2,000 characters is refused now.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
One comment rule can now do both things Sami asked for: send the person a private message, and then reply in public under their comment. It sits on top of #964.

**It is off.** Nothing changes for a business until a person turns on `social.reply_and_dm` for it.

## What happens when somebody comments the keyword
1. They get the private message.
2. Once it has gone, they get a public reply under the comment, such as "Sent! Check your messages."
3. A person who said "stop" in private messages gets no message. They still get a public reply, in other words that do not speak of a message.
4. If the message fails, nothing is said in public.

## Several texts, used in turn (D1514)
A rule can hold up to 5 texts of each kind, so the replies under one post do not all read the same. One yes covers them all, and the preview shows every text. When they are too long for an AI app's approval box, the owner says yes on a Marzigo page that shows them whole.

## Good to know (D1513)
- At most 60 of these public replies an hour for one account. They never take a private message's turn.
- Our own reply never starts a rule.
- The rule's list says in plain words why a message did not go. This also works for the rules that run today.
- Instagram and Facebook only. The other apps keep their public replies.

## One thing that changes today
A timed job that holds a comment rule whose preview is over 2,000 characters is now refused. Before, the owner said yes to a cut preview.

## How to test
Unit, race and route tests cover the order, the limits, two workers at once, opt-outs, lost answers and the confirm page. An e2e test covers the Automations page. One migration, 0120: new columns and indexes only.

## Before it goes on for a customer
Write one real comment on Instagram and one on Facebook, on our own business.

## Plan updates
`social_automation` takes three new fields: `dm_texts`, `public_reply_texts` and `public_reply_texts_no_dm`.

## Follow-ups
- The Automations page does not yet show public replies that wait or were not posted. The rule's list in the AI app does.
- The check that a reply does not speak of a message knows English only. The preview asks the owner to check.
- Names in texts, rules for every post, and buttons.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+rule+with+5+texts+sends+them+in+turn&expires=1801398541&installation_model_id=444514&pr_number=966&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F966&variant=claim&signature=de2eeeef1bffa32af7a37f2e930175ee8c67c9f3884315f2d7da0c78a67086fb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgcnVsZSB3aXRoIDUgdGV4dHMgc2VuZHMgdGhlbSBpbiB0dXJuIiwiNSB0ZXh0cyBzZW5kcyB0aGVtIGluIHR1cm4iXQ.dadd2f83f71ddbd76d0c33c0f8ccde74/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgcnVsZSB3aXRoIDUgdGV4dHMgc2VuZHMgdGhlbSBpbiB0dXJuIiwiNSB0ZXh0cyBzZW5kcyB0aGVtIGluIHR1cm4iXQ.dadd2f83f71ddbd76d0c33c0f8ccde74/light.svg"><img alt="Prove that a rule with 5 texts sends them in turn" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgcnVsZSB3aXRoIDUgdGV4dHMgc2VuZHMgdGhlbSBpbiB0dXJuIiwiNSB0ZXh0cyBzZW5kcyB0aGVtIGluIHR1cm4iXQ.dadd2f83f71ddbd76d0c33c0f8ccde74/dark.svg" width="343" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/966?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
