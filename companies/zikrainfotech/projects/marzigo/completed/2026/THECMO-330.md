<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-330",
  "title": "Ask about email consent when a contact list is imported",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-330-import-consent",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/import-consent",
  "claimId": "38760803-8896-4357-b200-0b9f6fb5412f",
  "startedAt": "2026-12-22T20:22:45.9125789+05:00",
  "updatedAt": "2026-12-22T16:44:43Z",
  "completedAt": "2026-12-22T16:44:43Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword only. FORMS-CONSENT-DEFAULT did the form checkbox and lists this import question as a follow-up; no open branch changes the contacts import.",
  "changeRequest": {
    "provider": "github",
    "id": "838",
    "url": "https://github.com/marzigo/marzigo/pull/838",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-330-import-consent",
    "title": "THECMO-330: Ask the owner about email consent when they import a contact list",
    "updatedAt": "2026-12-22T16:44:47Z",
    "mergedAt": "2026-12-22T16:44:43Z",
    "closedAt": "2026-12-22T16:44:44Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-330: Ask about email consent when a contact list is imported

## Summary
<!-- engineering-memory:summary:start -->
When an owner imports a contact list that does not say who agreed to marketing emails, their AI must ask before anyone is saved, and only a yes subscribes people who have no answer yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
contacts.import saved lists with no consent column without asking, so every new person stayed unknown and nobody told the owner.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1337: the owner yes counts as the missing consent column. It fills blanks and never lifts an opt-out, a bounce or do not contact. Himesh agreed on 2026-12-22.
- The guard sits in core commitImport, so the AI tool, web routes and commit without preview share it. No migration: the proof goes in import_job.options_json.
- No and not sure leave people unknown. An AI must send the owner words with a yes.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/contacts: import.ts, upsert.ts, types.ts; apps/app contacts tool and routes; contacts catalog schema and contract; marzigo-contacts skill 1.2.0
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Core contacts tests (119), app contacts tool and route tests (41), catalog tests (1921), core skills tests (56), core and app typecheck, Biome, contract drift and compat, skill static evals and routing all passed locally.
- Not run: skill openers eval (Claude weekly limit until 2026-12-23) and the full pnpm check.
- PR 838 at 42485b0ba: full CI check job, Preview, MCP Inspector and e2e (120 passed, 9 skipped) all green
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T20:22:45.9125789+05:00 — Task claimed.
- 2026-12-22T20:22:46.7636110+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T21:16:28.6998804+05:00 — Independent review: three rounds found consent columns that slipped past, a mid-import opt-out overwrite and a tick read as no; all fixed with tests
- 2026-12-22T21:16:31.8502608+05:00 — PR 838 opened as a draft; merge approved by the owner once every check is green
- 2026-12-22T21:44:39.2486100+05:00 — Merged with a merge commit on the owner's request after every check was green; not released yet
- 2026-12-22T16:44:43Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When an owner asks their AI to import a contact list that does not say who agreed to marketing emails, the AI now has to ask first: "Did these people agree to get marketing emails from you?"

| Answer | What happens |
|---|---|
| Yes | People with an email and no earlier answer become subscribed |
| No, or not sure | People are saved, and nobody new is subscribed |
| No answer | Nobody is saved, and the question comes back |
| Already unsubscribed, bounced or do not contact | Stays that way, even on a yes |

- The check is in core `commitImport`, so the AI tool, the web routes and a commit with no preview all follow it.
- The import keeps who answered, when, for which file, and the owner's words. A retry cannot change the answer. An AI must send the owner's words with a yes.
- An "Unsubscribed" style column is now read as opt-outs (`email_opt_out`). The preview says how many people the file opts out.
- A yes is refused while a column that looks like consent is not mapped, so it never passes over what the file says.
- A list with an email consent column gets no question, as before.
- No migration: the answer is kept in `import_job.options_json`.

The rule "an import never raises consent" stands: a yes fills in blanks and never lifts an opt-out (D1345).

## How to test

1. Save a CSV with only names and emails to the Library, then ask the AI to import it. It shows the preview and asks the question.
2. Commit with no answer: nobody is saved. Commit with a yes: the reply says how many people can get marketing emails and how many were left out.
3. Unsubscribe one person, import the same file again with a yes: they stay unsubscribed.

Tests cover yes, no, not sure, no answer, already unsubscribed, bounced, do not contact, the suppression list, retries, two commits at once, and an opt-out that lands mid-import.

## Screenshots

Not needed: no screen changed.

## Known limits

- Marzigo trusts the AI to pass on what the owner said, as `contacts.consent` does today.
- Consent is kept per person, so a yes also covers an older address of the same person.
- A tag or note that says "unsubscribed" is not read as consent.

## Not run

The skill openers eval needs live model runs and hit a usage limit. The skill's static and routing cases pass.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/838?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
