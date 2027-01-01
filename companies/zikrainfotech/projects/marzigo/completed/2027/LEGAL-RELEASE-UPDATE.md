<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LEGAL-RELEASE-UPDATE",
  "title": "Terms and Privacy match the next release",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/legal-release-update",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/legal-release-update",
  "claimId": "c22c6865-c1dd-45ce-9996-d62bf586ff10",
  "startedAt": "2027-01-01T20:17:39.6714763+05:00",
  "updatedAt": "2027-01-01T16:42:26Z",
  "completedAt": "2027-01-01T16:42:26Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 972 changes only the contact address, the chat line and the date in the legal pages. This task changes other sentences, so that they match what the next release does. The older records are finished.",
  "changeRequest": {
    "provider": "github",
    "id": "978",
    "url": "https://github.com/marzigo/marzigo/pull/978",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "docs/legal-release-update",
    "title": "Terms and Privacy match the next release",
    "updatedAt": "2027-01-01T16:42:29Z",
    "mergedAt": "2027-01-01T16:42:26Z",
    "closedAt": "2027-01-01T16:42:26Z"
  }
}
engineering-memory:metadata:end -->

# LEGAL-RELEASE-UPDATE: Terms and Privacy match the next release

## Summary
<!-- engineering-memory:summary:start -->
The Terms and the Privacy policy now say what the next release really does, so customers are not told something false about charges and data. Asked for by Himesh.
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
- 2027-01-01T20:17:39.6714763+05:00 — Task claimed.
- 2027-01-01T20:17:40.7259653+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T20:22:14.1942672+05:00 — Draft PR 978 opened. Codex had no quota, so a Claude Sonnet reviewer checked each sentence against the code: six findings, all fixed.,Owed: a person approves the text, then the user email and its linked page take this version before they go out. No local tests ran.
- 2027-01-01T21:35:37.4997548+05:00 — Merged main after PR 972; one comment conflict in the sign-in test. The draft check passed and the PR is ready. Himesh approved the merge once every check is green.,The user email and its linked page have the same text as the PR. Sending, sharing and the production release still wait for Himesh.
- 2027-01-01T21:42:10.9167093+05:00 — All checks passed on the final commit: main check, Preview, MCP Inspector, e2e (151 passed, 1 skipped).
- 2027-01-01T16:42:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Himesh asked for this. The Terms and the Privacy policy now match what the next release does. They were last edited on 29 and 30 December, and more changes merged after that.

## What changed in the text

**Terms**
- **Auto top-up:** you choose the level, the amount and the monthly most. It can charge at once when the balance is already below the level, and Billing shows the amount first. It pauses after three declines in a row.
- **Daily account fee:** it stops while an account's platform connection is lost. It goes on when the account only asks for a new sign-in.
- **Balance at zero:** scheduled posts can become drafts.
- **People who leave:** accounts they connected can stay connected, with their fee, until you remove them.
- **AI apps:** a connection ends one year after the app last renewed it.

**Privacy**
- We save the date each AI app last used Marzigo in each business, and who can see it.
- Pictures in campaign emails are copied to public addresses, and when those copies are deleted.
- OpenAI's pixel does not load at all in Europe. Before, the text said only that it sets no cookies.
- Emails about your account and alerts are now two lines. Alerts are on until you turn them off.
- GitHub and website hosting are named as accounts you can connect.

Both pages have the date 1 January 2027. The support address and the chat line from https://github.com/marzigo/marzigo/pull/972 are merged in here and kept.

**Runbook:** the business delete list was missing the new table `ai_app_use`, so "last used" dates would have stayed after a delete. It is on the list now.

## Left out on purpose
These are off in production, so the text does not mention them: ad accounts paid through Marzigo, review requests, the weekly owner report, lost events, and the new comment and message answers (D1531).

## How to test
Open `/terms` and `/privacy` on the Preview and read the sections above.

One independent review compared each new sentence with the code. Its six findings are fixed here. No tests ran on the laptop; CI runs them.

## Before the release (a person)
- [ ] Approve the new text.
- [ ] Send the email to users, and share the page it links to first. Both now have this text. The email gives 7 January as the start date, so the release waits for it.

## Follow-ups
- Disconnecting email deletes our list of copied pictures, so we can no longer find those copies. The text asks people to contact us first. A code fix would keep the list.

## Spec questions
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/978?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
