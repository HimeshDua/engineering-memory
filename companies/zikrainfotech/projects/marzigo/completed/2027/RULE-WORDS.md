<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RULE-WORDS",
  "title": "Comment rules: first name, every post and approved spellings",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/rule-words",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/rule-words",
  "claimId": "9a6c2ffc-a312-4e44-a943-3a9626fd870a",
  "startedAt": "2027-01-01T20:24:09.1865353+05:00",
  "updatedAt": "2027-01-01T17:21:33Z",
  "completedAt": "2027-01-01T17:21:33Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Next part of the comments plan, on top of the merged PRs 962 to 975. New branch and files of its own.",
  "changeRequest": {
    "provider": "github",
    "id": "980",
    "url": "https://github.com/marzigo/marzigo/pull/980",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/rule-words",
    "title": "Let one comment rule watch every post, count other spellings and say a first name",
    "updatedAt": "2027-01-01T17:21:36Z",
    "mergedAt": "2027-01-01T17:21:33Z",
    "closedAt": "2027-01-01T17:21:33Z"
  }
}
engineering-memory:metadata:end -->

# RULE-WORDS: Comment rules: first name, every post and approved spellings

## Summary
<!-- engineering-memory:summary:start -->
An owner's comment rule can now watch every post, count other spellings the owner approved and greet people by first name. It is switched off until a person turns it on for a business.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A comment rule answered under one post only, missed people who mistyped the keyword, and sent everyone the same impersonal words.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
No bug: the rule engine matched one post id and the exact keyword, and sent one fixed text.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1532: a rule is signed with the switches it needs, so an older version sends nothing for a rule it does not know.
- D1533: a rule for every post answers one person once in 24 hours and leaves ads alone.
- D1534: other spellings are approved one by one, one slip away, and never a common word, a short word or another number.
- D1535: a first name stands only in the greeting of a private message, and only a cleaned first name is kept until the message ends.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- social.automation (all_posts, spellings, {first_name}), packages/core/src/social, the Automations page, migration 0125. Off by the switch social.rule_words.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI on a0c3dfa52: typecheck, lint, all tests and build passed. By hand: 118 name and spelling cases run against the real functions, and the once-a-day query proved in SQLite.
- Not checked yet: a real Instagram or Facebook comment. That needs the switch on for our own business after a release.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T20:24:09.1865353+05:00 — Task claimed.
- 2027-01-01T20:24:10.3514484+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T21:42:22.9507157+05:00 — Independent review by GPT Astra (xhigh) found 4 P1, 5 P2 and 1 P3. All real ones are fixed with tests: the day is held under every key of a person, a tried reply that ran out of time uses up the day, a name stands only in the greeting, our own reply is known behind any number of old rules, and a resume checks the spellings again.,Draft PR 980 opened. Part 2 (feat/dm-button, PR 981) sits on top of it.
- 2027-01-01T21:57:53.6528771+05:00 — Second review by two Opus reviewers (GPT had reached its usage limit) found 2 P2 and 5 P3 in this part. Fixed with tests: an edit that comes before its comment, short words and numbers in phrases, a tried reply that held the day too long, names that cannot be seen, and wide marks after a name. One rare double public reply is left and named in the PR.,First CI run: 8 tests failed, all by the clock or the order in the tests. Corrected and pushed.
- 2027-01-01T22:20:37.7809971+05:00 — Every check passed on a0c3dfa52: main check, Preview, MCP Inspector and e2e. Himesh said to merge PR 980. The switch social.rule_words stays off. Next: PR 981, then one real comment on our own business after a release.
- 2027-01-01T17:21:33Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
One keyword rule can now watch every post of an account, count other spellings the owner approved, and say a person's first name in the private message.

**It is off.** Nothing changes for a business until a person turns on `social.rule_words` for it.

## What a rule can do
- **Every post (D1533):** the rule answers under every post, new ones too. One person gets one answer in 24 hours, however many posts they comment on. Comments on ads are left alone.
- **Other spellings (D1534):** "mneu" can count as "menu". The owner reads and approves each spelling. Nothing is guessed when a comment comes. A paused rule stays off while a newer rule has one of its spellings.
- **First name (D1535):** "Hi Sara, here is the menu." The name goes only in the greeting that opens the text, so a made-up name can change the meaning of nothing. When the network gives no name that is safe to say, the person reads "Hi, here is the menu." A public reply never says a name.

## One safety change for later rules (D1532)
A rule is signed with the switches it needs. An older version of the code then sends nothing for a rule it does not know, instead of half of it. Rules from before keep the signature they have.

A timed job can no longer make a comment rule. It never worked: the job was refused when its time came, after the owner had said yes. Now it is refused before the yes.

## How to test
Unit, race and route tests cover two comments at the same moment, an answer that fails, a person with no id, an opt-out, unsafe names, common words, words of another rule, and the switch off. An e2e test covers the Automations page. One migration: a new table and a new column.

## Before it goes on for a customer
On our own business, in production: one comment on Instagram and one on Facebook, to see if a name arrives, and one on a boosted post, to see that it gets no answer.

## Plan updates
`social_automation` takes two new fields: `all_posts` and `spellings`. The text of `dm_text` names `{first_name}`.

## Follow-ups
A waiting answer keeps the person's keys for the opt-out check after it ends, for every rule, as today. One of them holds the full name. Shorten how long they stay.

One rare case is left. A person who said "stop" can get a second public reply on the same day when three things happen together: the network's answer to the first one was lost, the person then takes the keyword out of their comment, and then writes it again. A fix needs a mark on the message that an earlier try may have gone.

## Not known yet
Whether Instagram gives a name with a comment. Zernio's sample event has only a handle. Without a name, people get the text without one.

<!-- engineering-memory:change-description:end -->
