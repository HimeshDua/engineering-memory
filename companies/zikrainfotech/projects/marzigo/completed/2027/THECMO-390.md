<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-390",
  "title": "Support page, live chat and support@marzigo.com (asked by Sami)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-390-support-page",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-390-support",
  "claimId": "7e69163b-b3af-425b-a702-1705a8400fc9",
  "startedAt": "2027-01-01T17:54:53.6952701+05:00",
  "updatedAt": "2027-01-01T15:46:16Z",
  "completedAt": "2027-01-01T15:46:16Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or record adds a support page, website chat or changes the contact address; the matches are comments, ads and email work",
  "changeRequest": {
    "provider": "github",
    "id": "972",
    "url": "https://github.com/marzigo/marzigo/pull/972",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-390-support-page",
    "title": "THECMO-390: Support page, live chat and support@marzigo.com",
    "updatedAt": "2027-01-01T15:46:18Z",
    "mergedAt": "2027-01-01T15:46:16Z",
    "closedAt": "2027-01-01T15:46:16Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-390: Support page, live chat and support@marzigo.com (asked by Sami)

## Summary
<!-- engineering-memory:summary:start -->
Asked by Sami: visitors and customers can reach a person from a new Support page by live chat, email or phone, and one support address replaces the old one.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Suggested by Sami. The website had no Support page, no live chat and no phone number.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1523: support@marzigo.com replaces hello@marzigo.com everywhere; hello@ must keep receiving mail
- D1524: the chat loads from the site bundle on marzigo.com and staging only; Previews and tests never start a chat
- The chat widget has no open command, so the Support page points to its button and has no button of its own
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
- 2027-01-01T17:54:53.6952701+05:00 — Task claimed.
- 2027-01-01T17:54:57.6707118+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:55:38.7015415+05:00 — Task rebound: The worktree was made during a failed claim; same task
- 2027-01-01T17:58:20.7189239+05:00 — Project OS ticket THECMO-390 created, In Progress, assigned to Himesh. Page, chat, address change, tests and docs written; independent review running. No local tests or checks by rule: CI runs them.
- 2027-01-01T18:34:28.4587414+05:00 — PR 972 opened as a draft. Independent review by Claude Sonnet (Codex was out of quota) found 3 real issues, all fixed: chat loaded in nightly browser tests, old date on the terms, page missing from the screen checks.
- 2027-01-01T18:34:34.6629827+05:00 — Before release: Sami confirms Z360 organization 2773 and the chat address (beta or production), and one test chat is seen to arrive.
- 2027-01-01T19:06:41.3700735+05:00 — PR 972 is ready for review. CI check, Preview and e2e passed. Owed: a person tries the chat on the Preview with ?chat=1, Sami's answers on the Z360 account, the chat address and the legal text, and an after screenshot.
- 2027-01-01T19:58:46.8848902+05:00 — Support page redesigned at Himesh's request in another session (commit de25a8f99): one contact card with a Start a chat button and copy buttons for the email address and phone number.
- 2027-01-01T19:58:55.0702564+05:00 — The chat stays closed until the visitor opens it, and the white box behind it in dark mode is fixed. D1524, the page test and the PR description were updated. CI for this commit was still running when this was written.
- 2027-01-01T20:33:19.9389953+05:00 — CI check, Preview and e2e finished with a pass on commit de25a8f99.
- 2027-01-01T20:46:02.8616606+05:00 — Himesh asked for the merge of PR 972. Still owed before a production release: a test chat that arrives, and Sami's answers on the Z360 account, the chat address and the legal text. An after screenshot is owed too.
- 2027-01-01T15:46:16Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Sami asked for a place where visitors and customers can reach a person.

## What changed for people
| Before | Now |
|---|---|
| No Support page | `/support` has one card with live chat, email and phone, two links to the guides and help pages, and common questions. The footer links to it |
| No live chat | A chat button on every website page. It stays closed until the visitor opens it. It is not in the web app |
| No phone number | +1 (469) 202-0242 on the Support page |
| hello@marzigo.com | support@marzigo.com on the website, in the web app, in emails and in the legal pages |

The privacy policy has one new line about messages to our team, because the chat keeps an id in the visitor's browser. The privacy policy and the terms have a new date.

## How it works
- The chat is the Z360 widget. It loads after the page, on marzigo.com and staging.marzigo.com (D1524).
- On a Preview it shows only with `?chat=1` in the address. A browser run by a test never loads it.
- Left alone, the widget opens over the page on the first visit, then greets with a card and a sound. The page sets the widget's session values first, so the chat waits to be asked.
- **Start a chat** on `/support` opens the chat. The button shows only where the chat loads.
- In dark mode the browser painted a white box behind the chat. The chat's frame is now marked as light, so the box is gone.
- The website's script rules (CSP) allow one new host, beta.z360.biz. The web app's rules did not change.
- hello@marzigo.com must keep receiving mail, because emails already sent name it (D1523).

## How to test
1. Open `/support` on the Preview, on a phone and on a computer, in light and dark.
2. Open `/support?chat=1`, press **Start a chat** and send a test message. It reaches the real team inbox in Z360.
3. Check that the email and phone links open the right app.

New browser test: `tests/landing/support-page.e2e.ts`. `/support` is also in the screen checks (light, dark, phone, accessibility).

No checks were run locally; CI runs them. One independent review was done and its three findings are fixed.

## Before the release (a person)
- Approve the changed legal pages: the new contact address and date in both, and the new line in the privacy policy.
- Confirm with Sami that Z360 organization 2773 is the Marzigo account.
- Send one test chat and see it arrive.

## Good to know
- Opening the chat from our button uses the widget's own session value, because Z360 has no call for it. If Z360 renames that value, the chat goes back to opening by itself (D1524).
- The chat panel is always light. Its theme is set in Z360.
- beta.z360.biz is Z360's one address, for live use too (owner, D843).

Screenshots: to add from the Preview.



<!-- engineering-memory:change-description:end -->
