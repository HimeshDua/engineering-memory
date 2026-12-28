<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "EXACT-CONNECT-LINKS",
  "title": "Connect and reconnect links open the exact app, account and business",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/exact-connect-links",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/elastic-zhukovsky-bb1419",
  "claimId": "98d5bb48-bff7-4734-8704-f901ed20ca52",
  "startedAt": "2026-12-28T18:56:10.4241262+05:00",
  "updatedAt": "2026-12-28T19:24:51.4080696+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 870 and 884 and the past records touch connect screens; none changes the addresses that emails and AI replies hand out",
  "changeRequest": {
    "provider": "github",
    "id": "889",
    "url": "https://github.com/marzigo/marzigo/pull/889",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/reconnect-links",
    "title": "Connect links open the right app, account and business",
    "updatedAt": "2026-12-28T14:24:23Z",
    "mergedAt": null,
    "closedAt": null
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
1. Emails open the account to connect again in the business that holds it, and the GitHub email names the business.,AI replies and the check before each tool name the network, and the account when one needs a new sign-in.,A failed app sign-in with an unreadable state opens the neutral result screen, and the ad accounts link scrolls to its card.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for core, adapters, app, web and the e2e tests; Biome has no errors on the changed files. No tests run locally.,One independent read-only review: six findings, four fixed (a stale test, a link to an account the business does not hold, the trending sounds link, retired app links), one listed as a follow-up in PR 889, one left as old low-impact behavior.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T18:56:10.4241262+05:00 — Task claimed.
- 2026-12-28T18:56:19.7285029+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T18:56:56.7000278+05:00 — Task rebound: The session worktree holds the branch
- 2026-12-28T19:17:18.0311695+05:00 — Emails, AI replies and the failed app sign-in return now open the exact app, account and business; three local commits, not pushed.,Checks run: typecheck of core, adapters, app and web with tests, Biome on changed files, docs entries check. No tests run locally, CI runs them.
- 2026-12-28T19:19:12.6900608+05:00 — Decision id moved to D1415 (D1414 went to the Catalog fix) and the local branch renamed to fix/reconnect-links before the first push.,PR 599 checked: its shell fix is already in main, so nothing repeats or conflicts.
- 2026-12-28T19:24:43.0705444+05:00 — Change-request branch mismatch accepted: Local branch renamed before the first push so the pull request links to its session
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Connect and reconnect links now open the exact place that needs the owner (D1415). Before, many opened a page with every network, sometimes in the owner's other business. A link that named only the network connected a second account and left the ended one as it was.

- **Emails:** the "connect again" email and the GitHub "Pick repositories" email open the account's own page, in the business that holds it. Nothing points at the retired Gmail, Calendar, Drive or Outlook screens.
- **AI replies:** a refusal names the network, and the account when one needs a new sign-in. This covers social, inbox, listings, store, ads, calendar, drive, mail and app tools, and the check that runs before any tool.
- **Failed app sign-in:** a return whose state cannot be read opens the neutral result screen, never the old Gmail page.
- **Account not in this business:** a link to an account that was disconnected, or that another business holds, starts nothing and shows the Connect button. Before, it started a sign-in for a new account.
- **Ad accounts link:** `#ad-accounts` scrolls to its card once the accounts have loaded.

A link stays general where the code does not know the network, such as "Connect an Instagram or TikTok account".

## How to test
1. Let a connected account's sign-in end. The email's button opens that account's page in the right business.
2. Ask your AI for local results on a Google Business Profile account that needs a new sign-in. The link signs in to that account again and adds no second one.
3. Open `/connect/composio/return?status=success`. It says "The app is not connected", with a button back to Connections.
4. Open `/app/connections/social#ad-accounts`. The page opens at the Ad accounts card.

Tests: reconnect addresses for a social account, an app and an owner with two businesses, the GitHub email address, the unreadable sign-in return, the check before each tool, and the ad accounts scroll.

Checked locally: typecheck of the four packages and the e2e tests, and Biome on the changed files. No tests were run locally; CI runs them.

## Follow-ups
- When a network itself refuses a stored sign-in, the reply still opens the social accounts page with no network or account (`packages/adapters/zernio/client.ts`).
- Refusals on `/v1`, in timed job emails and from tools outside the posting supplier do not name the business yet.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801059863&installation_model_id=444514&pr_number=889&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F889&variant=show_it_working&signature=1a268c97cd82f43eab390668e783d64970fc238ea1b4adf2f19d84e70c0e5ba3"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/889?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
