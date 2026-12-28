<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "EXACT-CONNECT-LINKS",
  "title": "Connect and reconnect links open the exact app, account and business",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/exact-connect-links",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/elastic-zhukovsky-bb1419",
  "claimId": "98d5bb48-bff7-4734-8704-f901ed20ca52",
  "startedAt": "2026-12-28T18:56:10.4241262+05:00",
  "updatedAt": "2026-12-28T15:24:24Z",
  "completedAt": "2026-12-28T15:24:24Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 870 and 884 and the past records touch connect screens; none changes the addresses that emails and AI replies hand out",
  "changeRequest": {
    "provider": "github",
    "id": "889",
    "url": "https://github.com/marzigo/marzigo/pull/889",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/reconnect-links",
    "title": "Connect links open the right app, account and business",
    "updatedAt": "2026-12-28T15:24:26Z",
    "mergedAt": "2026-12-28T15:24:24Z",
    "closedAt": "2026-12-28T15:24:24Z"
  }
}
engineering-memory:metadata:end -->

# EXACT-CONNECT-LINKS: Connect and reconnect links open the exact app, account and business

## Summary
<!-- engineering-memory:summary:start -->
Connect links in emails and AI replies now open the exact app, account and business that need the owner, instead of a general page.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Connect and reconnect links in emails and AI replies opened a page with every network, sometimes in the wrong business of an owner who has two. Some pointed at retired Gmail and Google Calendar screens, and a link with only the network connected a second account and left the ended one as it was.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Each place wrote its own address by hand and dropped the network, account or business it already knew. The connect screen also treated a named account that the business does not hold as a request for a new sign-in.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Merged main with PR 886 (D1412). One function, zernioConnectUrl, builds the links that name a network and the business; it also takes the account to connect again. D1415 changes two D1412 links: ad tools open the Ad accounts card, store tools open Shopify.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Emails open the account to connect again in the business that holds it, and the GitHub email names the business.,AI replies and the check before each tool name the network, and the account when one needs a new sign-in.,A failed app sign-in with an unreadable state opens the neutral result screen, and the ad accounts link scrolls to its card.
2. A link to an account the business does not hold says so and shows a Connect button; before, the page showed an endless spinner.,Wix and Klaviyo links open their own app pages; before, they opened Wix Blog and Klaviyo events, whose tiles use the same network names.,A catalog whose saved Meta account is gone starts a new Meta ads sign-in only when no Meta account is held.,An older email link to an app that was connected again points to the connected accounts, and the older Google address keeps the business.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Link builders: packages/core/src/connections/reconnect.ts, packages/core/src/tools/connections.ts, apps/app/src/apps/connect-path.ts
- Emails: packages/core/src/alerts/connections.ts and packages/core/src/notify/notifier.ts
- AI replies: social, inbox, listing, store, ads, calendar, drive, mail and app tools in apps/app/src and packages/core/src
- Web app: the social connect screen, the account page and the older Google address in apps/web/src
- Decision D1415 in docs/decisions/D1415.md, which changes two links of D1412
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for core, adapters, app, web and the e2e tests; Biome has no errors on the changed files. No tests run locally.,One independent read-only review: six findings, four fixed (a stale test, a link to an account the business does not hold, the trending sounds link, retired app links), one listed as a follow-up in PR 889, one left as old low-impact behavior.
- Second review by the parent session, two parts, nine points: eight fixed, one kept as a follow-up in PR 889. Typecheck and Biome pass on the changed files; CI runs the tests.
- Merge commit eb377e476: typecheck passes for core, app, web, adapters and tests; Biome shows no errors. No tests run locally; CI runs them.
- CI on eb377e476: check job passed, Preview passed, MCP Inspector passed, e2e passed with 386 tests passed, 14 skipped and none failed (68 files). The changed e2e files (business-profile, social-steps, item-links) ran with no skipped test.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:56:10.4241262+05:00 — Task claimed.
- 2026-12-28T18:56:19.7285029+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T18:56:56.7000278+05:00 — Task rebound: The session worktree holds the branch
- 2026-12-28T19:17:18.0311695+05:00 — Emails, AI replies and the failed app sign-in return now open the exact app, account and business; three local commits, not pushed.,Checks run: typecheck of core, adapters, app and web with tests, Biome on changed files, docs entries check. No tests run locally, CI runs them.
- 2026-12-28T19:19:12.6900608+05:00 — Decision id moved to D1415 (D1414 went to the Catalog fix) and the local branch renamed to fix/reconnect-links before the first push.,PR 599 checked: its shell fix is already in main, so nothing repeats or conflicts.
- 2026-12-28T19:24:43.0705444+05:00 — Change-request branch mismatch accepted: Local branch renamed before the first push so the pull request links to its session
- 2026-12-28T19:52:58.5704592+05:00 — Handoff: PR 889 is at eb377e476 with main merged in, and the parent session reviewed it clean. Left: green checks, then the parent session merges. After screenshots are owed.
- 2026-12-28T20:23:49.4440904+05:00 — The final review of the merge with PR 886 was clean. Not released. After screenshots are owed.
- 2026-12-28T15:24:24Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Connect and reconnect links now open the exact place that needs the owner (D1415). Before, many opened a page with every network, sometimes in the owner's other business. A link that named only the network connected a second account and left the ended one as it was.

- **Emails:** the "connect again" email and the GitHub "Pick repositories" email open the account's own page, in the business that holds it. Nothing points at the retired Gmail, Calendar, Drive or Outlook screens.
- **AI replies:** a refusal names the network, and the account when one needs a new sign-in. This covers social, inbox, listings, store, ads, calendar, drive, mail and app tools, and the check that runs before any tool. It works together with the connect links of D1412: one function, `zernioConnectUrl`, builds the links that name a network and the business.
- **Failed app sign-in:** a return whose state cannot be read opens the neutral result screen, never the old Gmail page.
- **Account not in this business:** a link to an account that was disconnected, or that another business holds, starts nothing. The page says the account is not connected to this business and shows the Connect button. Before, it started a sign-in for a new account.
- **App connected again:** an app signed in again gets a new account page, so an older email link opens a page that says so and points to the connected accounts.
- **Ad accounts link:** `#ad-accounts` scrolls to its card once the accounts have loaded, below the phone's header.
- **Older Google address:** `/connections/google` keeps the business the link names.

A link stays general where the code does not know the network, such as "Connect an Instagram or TikTok account".

## How to test
1. Let a connected account's sign-in end. The email's button opens that account's page in the right business.
2. Ask your AI for local results on a Google Business Profile account that needs a new sign-in. The link signs in to that account again and adds no second one.
3. Open `/connect/composio/return?status=success`. It says "The app is not connected", with a button back to Connections.
4. Open `/app/connections/social#ad-accounts`. The page opens at the Ad accounts card.
5. Open `/app/connections/social?network=instagram&account=conn_gone`. The page says the account is not connected, and nothing starts until you click Connect Instagram.

Tests: reconnect addresses for a social account, an app and an owner with two businesses, the GitHub email address, the unreadable sign-in return, the check before each tool, and the ad accounts scroll.

Checked locally: typecheck of the four packages and the e2e tests, and Biome on the changed files. No tests were run locally; CI runs them.

## Follow-ups
- When a network itself refuses a stored sign-in, the reply still opens the social accounts page with no network or account (`packages/adapters/zernio/client.ts`).
- On `/v1`, in timed job emails and from tools outside the posting supplier, only the listing, review and post links and the check before a tool name the business. The other links do not yet.
- A post to an account that needs a new sign-in says so, but carries no link.
- The Shopify links in `packages/core/src/store/grants.ts` do not name the store.
- `marzigo_start` can list an account that was already disconnected for unpaid days. This is older behavior, and the link opens a page that says the account is not connected.
- Screenshots of the changed pages: owed.

## Spec questions
None.

<!-- engineering-memory:change-description:end -->
