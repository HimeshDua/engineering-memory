<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-352",
  "title": "Make a new owner's first chat finish one real job",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-352-first-job",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-352",
  "claimId": "be468632-fce5-4bca-a12d-36e94b53cc1c",
  "startedAt": "2026-12-28T18:11:03.2197423+05:00",
  "updatedAt": "2026-12-28T14:41:31Z",
  "completedAt": "2026-12-28T14:41:31Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Word matches only: PR 599 changes the web app shell, PR 883 changes legal text, skills/first-chat-intake is already in main. None edits the setup guide, audit guide or connection gate.",
  "changeRequest": {
    "provider": "github",
    "id": "886",
    "url": "https://github.com/marzigo/marzigo/pull/886",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-352-first-job",
    "title": "THECMO-352: Make a new owner's first chat finish one real job",
    "updatedAt": "2026-12-28T14:41:34Z",
    "mergedAt": "2026-12-28T14:41:31Z",
    "closedAt": "2026-12-28T14:41:31Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-352: Make a new owner's first chat finish one real job

## Summary
<!-- engineering-memory:summary:start -->
A new owner's first chat now fixes one real problem after the audit, with one account and one yes, instead of ending at a report.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A new owner asked for the marketing audit, got a report, and the chat stopped there. They left with a list of problems and nothing fixed. The audit also offered connect links for all accounts together.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The setup and audit guides ended at the report and named no next job. The start reply and the onboard prompt asked a new business for a plan first, and the connect link never named one account.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1412: the first chat ends with one finished job from the audit, on one account, after one clear yes; full setup is offered only after it.
- Messages in the first chat are 300 characters at most; links and text to approve or copy do not count.
- The chat finds its place by a saved note: First job waiting, First job done or First job declined. A second chat runs no second audit.
- An ask that only says to start (Help me set up Marzigo, get started) always names the setup guide, because the word ranking puts the router first and a waiting job would be lost.
- The first job never stops or changes an ad, because an ad pause runs with no yes until THECMO-351 passes.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. New guide file first-job.md: pick one checked finding, connect one account, show the change, ask once, make it, read it back, save the note.
2. Setup and audit guides hand over to the first job; the start reply and onboard prompt name the audit and one fix for a new business.
3. Connect links open the sign-in for one network and name the business, so a link in a timed job email cannot start a sign-in for another business.
4. A post to a network with no account now carries that connect link, and a missing location no longer gives two links that contradict each other.
5. The live guide suite checks message length and has two new first-chat cases.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-setup (SKILL.md, references/first-job.md), skills/marzigo-site-audit, and the generated skill index
- packages/core/src/start/service.ts and apps/app/src/connector/prompts.ts: what a new business is told to do first
- packages/core/src/tools/connections.ts, call.ts, types.ts; apps/app/src/tools/social.ts and business-profile.ts: connect links
- skills/build (live, evals, source, validate) and docs/runbooks/skills.md: guide checks
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local, on e67034287: typecheck for core, app and skills, Biome on the changed files, guide build check, 1179 of 1179 guide cases, routing 523 of 523. No unit tests run locally.
- Two independent read-only reviews by Claude Opus: eight findings before the push, then two must-fix and five smaller ones on the PR. All eight and both must-fix are fixed, plus four of the smaller ones.
- Not done: a real first chat on staging with a new account (THECMO-350), and the live model suite, where first-chat-empty-clinic may need a check.
- Full run on e67034287 passed: types, lint, unit tests, build, Preview, MCP Inspector and e2e.
- Third read-only review (Claude Opus) on e67034287 found nothing that must be fixed; seven small gaps were fixed in 4df7e3829. One is left for THECMO-350: whether the nightly review archives a waiting job note.
- Local on 4df7e3829: typecheck for core, app and skills, Biome, 1179 of 1179 guide cases, routing 523 of 523.
- Full run on 4df7e3829 green: types, lint, unit tests, build, Preview, MCP Inspector and e2e. MCP Inspector failed once at its sign-in step and passed on a rerun with no code change; e2e signed in on the same Preview.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:11:03.2197423+05:00 — Task claimed.
- 2026-12-28T18:11:04.2356881+05:00 — Serves goal G3: Improve the first business setup flow: a new owner's first chat finishes one real job
- 2026-12-28T18:19:39.8857091+05:00 — Built all parts: first job guide, both guide edits, one-account connect link, message length check; committed locally as 21db5bcb3,Types, lint, guide build check and 1179 guide cases pass; routing 523 of 523; unit tests left to CI
- 2026-12-28T18:26:56.0189481+05:00 — Independent review (one Claude Opus reviewer, read only) found eight gaps; all eight verified and fixed in the second local commit,Types, lint, guide build check, 1179 guide cases and routing 523 of 523 pass after the fixes; unit tests left to CI,Handoff: two local commits on feat/thecmo-352-first-job, not pushed; next is the owner yes to push and open a draft PR; text in .tmp/plans/thecmo-352/pr.md
- 2026-12-28T18:56:53.9598054+05:00 — The owner approved the push, the draft PR, a sub-agent review and the merge when every check is green.
- 2026-12-28T18:56:55.4179793+05:00 — First draft check failed on one test in skills/test/live.test.ts (an old rule that prompts never name Marzigo); fixed in e67034287.
- 2026-12-28T19:15:24.6325556+05:00 — The owner asked for a second review and approved the merge once the fixes are in and every check is green. Merge follows the full run on 4df7e3829.
- 2026-12-28T14:41:31Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-352. Decision: D1412. Unblocks: THECMO-350.

## Problem
A new owner types "Run my Marzigo marketing audit." and gets a report. The chat then stops, so they leave with a list of problems and nothing fixed. Before the audit even starts, it offers a connect link for every account at once.

## What changed
- **The first chat goes on after the audit.** It says one checked finding, asks for one account, shows the exact change, asks once, makes it, and says "Done" only after it reads the change back. The steps are in a new guide file, `skills/marzigo-setup/references/first-job.md`.
- **"Help me set up Marzigo" opens the same chat** for a business with no setup plan. A clear ask for the full setup works as before. The start reply and the `onboard` prompt now name the audit and one fix for a new business; they used to ask for a plan first. An ask that only says to start ("Help me set up Marzigo", "I'd like to get started") now leads to the setup guide, so a waiting job is not lost once one fact is saved. The `onboard` prompt gives that ask as its goal.
- **It carries on next time.** The chat saves a note ("First job waiting", then "First job done" or "First job declined"), so a second chat does not run a second audit.
- **Short messages.** 300 characters at most, one question at a time after the audit. Links and text to approve or copy do not count.
- **Connect links open one sign-in.** The Google listing tools, a review tool with a `platform`, and a post to one network link straight to that network. A post to a network with no account now carries that link too. These links name the business, so a link in a timed job's email never starts a sign-in for another one.

The audit still changes nothing. The first job never stops or changes an ad, because a pause runs with no yes (THECMO-351).

## How to test
- CI runs the new tests in `packages/core`, `apps/app` and `skills`.
- On staging, with a brand new account in Claude: type "Run my Marzigo marketing audit." and follow it until one thing is fixed. Then open a new chat and type it again: it should carry on, with no second audit. THECMO-350 has the three runs.

Checked locally: typecheck for core, app and skills; Biome on the changed files; the guide build; 1,179 guide cases; the routing score (523 of 523). No unit test suite and no live model run was done locally.

No screens changed.

**Follow-ups:** offer to stop a wasteful ad as a first job, after THECMO-351 passes.

**Spec questions:** none.

<!-- engineering-memory:change-description:end -->
