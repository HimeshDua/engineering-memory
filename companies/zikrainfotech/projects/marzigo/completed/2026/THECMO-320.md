<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-320",
  "title": "Several accounts per connector: keep, name, switch, turn off",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-320-several-accounts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-320",
  "claimId": "fcd65107-4232-4775-b8dd-9b549b618fea",
  "startedAt": "2026-12-22T22:45:06.8060597+05:00",
  "updatedAt": "2026-12-23T09:37:07Z",
  "completedAt": "2026-12-23T09:37:07Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Owner approved this 8-fix plan on 2026-12-22; the earlier connection tasks are finished work it builds on, and no open pull request touches these paths",
  "changeRequest": {
    "provider": "github",
    "id": "844",
    "url": "https://github.com/marzigo/marzigo/pull/844",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-320-several-accounts",
    "title": "THECMO-320: Let a business connect several accounts of one app",
    "updatedAt": "2026-12-23T09:37:09Z",
    "mergedAt": "2026-12-23T09:37:07Z",
    "closedAt": "2026-12-23T09:37:07Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-320: Several accounts per connector: keep, name, switch, turn off

## Summary
<!-- engineering-memory:summary:start -->
A business can now keep several accounts of one connector (Slack, Google, Cloudflare, GitHub), name them, pick a main one and turn one off for the AI, and connecting a new account no longer silently removes the old one. On everywhere except production, where each connector opens with a release_flag row.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Agencies and owners with several properties could connect only one account per connector. A second sign-in was refused or replaced the first account, and the AI could not say which account it used.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The database already allowed several rows for most connectors. The limit was in the code: each connect flow ended the older account at the finish, and each tool took the newest or only account instead of one shared rule.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1360: one rule picks the account when none is named: the main one, then the only one that is on, else the AI asks (changes D258),D1361: a sign-in stores whether it adds, renews or replaces, and checks again at the finish,D1362: public actions, bulk post rows and timed jobs stay on the account they were approved for,D1363 to D1364: several Slack workspaces, several Google logins with the login stored on each pick,D1365: a second login of one ad network stays closed everywhere until a staging test,D1366 to D1367: several Cloudflare logins, several GitHub accounts (new table github_extra_link)
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Sign-in purpose and target account stored and checked twice, so no account disappears by surprise,Approved work locked to its account,Shared account picker and main account (connection_main),Several Slack workspaces,Several Google logins for Analytics and Search Console,Second ad network login built and kept off,Several Cloudflare logins,Several GitHub organizations or accounts
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Core migration 0104_several_accounts.sql: tables connection_main and github_extra_link, six nullable columns, nothing removed,packages/core/src/accounts, apps, google, connections, social, ads; apps/app/src connections, google, zernio, tools; apps/web connect screens,docs/briefs/thecmo-320-several-accounts.md lists every connector and the calls for the THECMO-318 screens
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Four independent high-risk reviews and one recheck; every finding fixed,CI run 51293158233 on 68f9d46d7: typecheck, lint, tests and build passed; Preview passed; MCP Inspector passed; e2e 435 passed, 0 failed, 21 skipped,No tests were run locally. Not tested against real accounts: two logins of one ad network, and disconnecting one of two Cloudflare logins of the same person
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T22:45:06.8060597+05:00 — Task claimed.
- 2026-12-22T22:45:07.7072371+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T23:15:20.5061736+05:00 — All eight fixes are committed on feat/thecmo-320-several-accounts; decisions moved to D1360 to D1367 after a clash with THECMO-328, 329 and 333,Server parts done: account rule, sign-in purpose, approval lock, Slack, Google, Cloudflare, GitHub; connect screens still in work; three independent high-risk reviews running
- 2026-12-22T23:35:36.1070173+05:00 — Fixed every finding of the four independent reviews: sign-ins check the account again at the finish, website work and approved calls stay on their account, screens name the account they act on,Rebased on origin/main, generated core migration 0104, opened draft PR 844; tests run in CI for the first time
- 2026-12-23T00:02:16.2306131+05:00 — Second CI run: 14 tests failed; two were real bugs (reconnect or a split ad sign-in moved the main account; the stock preview needed a second store lookup), the rest were test mistakes. Fixed and pushed as 0ad891270.
- 2026-12-23T14:03:27.5821757+05:00 — Draft CI green on 9483c8da3 (19 of 19 test tasks); PR 844 marked ready. Preview and MCP Inspector passed. e2e: 427 passed, 2 failed, both test-side (seed without its composio_links row; Reconnect link now names the account). Fixed in 68f9d46d7, CI running.
- 2026-12-23T14:36:45.2502315+05:00 — All checks green on 68f9d46d7. Owner asked in chat on 2026-12-23 to merge when green. After the merge, open PRs 843 and 845 must renumber their core migration 0104.
- 2026-12-23T09:37:07Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A business can keep several accounts of one connector, name them, pick a main one and turn one off for the AI. Connecting a new account never removes one that is already there without asking first.

Example: an agency connects Google Analytics for two shops. The first shop's property is the default. "How did the second shop do last month?" reads the second shop's numbers with its own Google login.

| # | Fix | Decision |
|---|---|---|
| 1 | A sign-in says whether it adds, renews or replaces an account, and checks again when the person comes back | D1361 |
| 2 | A public action, a bulk post row and a timed job stay on the account they were approved for | D1362 |
| 3 | One shared rule picks the account when a call names none: the main one, then the only one that is on, otherwise the AI asks. Changes D258 | D1360 |
| 4 | Several Slack workspaces | D1363 |
| 5 | Several Google logins for Analytics and Search Console. Each property or site keeps the login that reads it | D1364 |
| 6 | A second login of one ad network is built and stays closed everywhere until a staging test | D1365 |
| 7 | Several Cloudflare logins | D1366 |
| 8 | Several GitHub organizations or accounts | D1367 |

`docs/briefs/thecmo-320-several-accounts.md` has the table of every connector (can it hold several, and why) and the calls for the account screens in THECMO-318.

**No new charge.** Social, ad and store accounts keep the daily price they have today, shown before the connect.

**Database:** one core migration, `0104_several_accounts.sql`. It adds two tables and six nullable columns, and removes nothing. THECMO-328 (#843) also adds a 0104. Whichever merges second generates its number again.

## How to test

On the Preview, with an owner:

1. Slack in Connections: connect a workspace, then press "Connect another account" on the app's page. It asks for a name and keeps the first one.
2. Google Analytics: add a second Google login, pick a property from each, and ask the AI about the property that is not the default.
3. Start a reconnect, remove that account in another tab, then finish the sign-in. It says nothing changed.
4. Ask for a Slack message, change the main workspace, then approve it on the Approvals page. It goes to the workspace shown in the approval. A yes given in the chat is refused and asked again.
5. Turn a GitHub account off, then ask for a change to its website. The AI names the account and changes nothing.

Tests cover the four points of the ticket: two accounts on one connection, the main one when none is named, a named one when given, and another business's account refused.

## Release

- Slack, Google, Cloudflare and GitHub are on everywhere except production. Each opens there with a row in `release_flag`: `accounts.slack`, `accounts.google`, `accounts.cloudflare`, `accounts.github`.
- Add a row only after every Worker runs this release.
- After a row is added, do not roll the Workers back: the old code does not know that an account is off, and it does not know further GitHub accounts.
- `accounts.ads` stays off until a person with two logins of one ad network proves on staging that the first one keeps working.

## Known limits

- **Reconnect to the wrong account.** If someone reconnects one Slack workspace and picks another on Slack's page, Marzigo cannot tell yet. The screen asks for the same one by name.
- **Asked again once.** Approvals for "pause all ads", bulk posts by platform and app actions that were waiting during the deploy are asked again.
- **Website work can stop.** If an unrelated GitHub account is off and the website was never edited here, the AI stops and says so.
- **Ads:** creating, boosting and catalog calls always name the ad account, and they fix the ad account and not the login. Ad accounts chosen together in one sign-in get no main one, so other ad calls ask, as before.
- **Totals:** social totals can include an account that is off, and the reply says so.
- **Cloudflare:** two people whose logins reach exactly the same accounts count as one login.

## Plan updates

- D258: a write that names no account now runs on the main one (D1360).
- `plan/architecture/tool-contracts/`: `marzigo_start` answers `main` and `off` on each connection, and `workspace.slack_send` takes `account`.

## Follow-ups

- The account list screens: name, main and off (THECMO-318).
- Check on return that a reconnect came back from the same Slack workspace or HubSpot portal.
- Staging tests: two logins of one ad network, and disconnecting one of two Cloudflare logins of the same person.
- `apps.run` and the Google tools can list up to 10 sites the owner did not pick (since D261, before this change).

## Spec questions

- The ticket asks if an extra social account has a price. It keeps the same daily price as the first, shown before the connect. Is that right for launch?

<!-- engineering-memory:change-description:end -->
