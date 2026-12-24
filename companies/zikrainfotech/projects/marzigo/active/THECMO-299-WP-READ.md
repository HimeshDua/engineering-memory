<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-299-WP-READ",
  "title": "WordPress pages: clear errors when a site cannot be read",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-299-wordpress-page-read",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-299-read",
  "claimId": "7e4396a0-bd6e-4f67-a270-5499a42296e5",
  "startedAt": "2026-12-24T18:52:09.9502758+05:00",
  "updatedAt": "2026-12-24T19:10:17.6937638+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged THECMO-299 parts 1 to 5: first real WordPress site failed to list pages on 2026-12-24. No open PR touches packages/core/src/store/content.ts.",
  "changeRequest": {
    "provider": "github",
    "id": "877",
    "url": "https://github.com/marzigo/marzigo/pull/877",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-299-wordpress-page-read",
    "title": "THECMO-345: Read WordPress pages when the store lookup fails",
    "updatedAt": "2026-12-24T14:07:01Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-299-WP-READ: WordPress pages: clear errors when a site cannot be read

## Summary
<!-- engineering-memory:summary:start -->
Marzigo can read WordPress pages and change their titles on sites whose store lookup fails, and a refusal now tells people to check that the WordPress user is an Editor or Administrator. Project OS ticket: THECMO-345.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Found by Imran Khan and Aqsa Zaresh on 2026-12-24, in the first test on a real WordPress site (production, v0.2.105). Listing pages answered a bare status 400. Reading the homepage by its address, and later opening and editing a listed page by its id, answered "no page with that id".
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The site address came only from the store lookup, which answered 404 for that WordPress site; every page read by id and every title edit needs that address too. The 400 on the page list is likely the role of the connected WordPress user (an Author may not edit pages). That part is not proven for the site.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1405: on WordPress a 400, 403 or 404 from the store lookup falls back to the connected account, whose username is the host of the site; Shopify and all other failures are unchanged.
- The 400 stays invalid_input and says "the usual reason", so no reconnect step starts by itself while the cause is unproven.
- The usage row keeps the supplier error code after the status, only when it is a short machine word; owners never see it.
- The role message shows only for WordPress's own 400 (platform_api_error) at the start of the page list, after the review.
- Known limit: when the address comes from the account, a site in a folder cannot tell its page from an address beside the folder with the same last word.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Site address falls back to the connected account on WordPress.
2. A refused page list names the likely cause and what to check.
3. The connect screen asks for an Editor or Administrator.
4. The usage row keeps the supplier error code.
5. Two skills tell the AI not to retry and what to ask the owner.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- store.pages and store.content_edit on WordPress (packages/core/src/store/content.ts), usage row text (packages/core/src/tools/call.ts), Activity wording (apps/web/src/lib/activity-words.ts).
- WordPress connect wording (apps/web/src/lib/zernio.ts, apps/app/src/zernio/routes.ts); skills marzigo-website 1.9.3 and marzigo-onpage-fix 1.6.1.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for core, adapters, app and web (source, plus the core and app test projects). Biome passed on the changed files. Skill index check and docs check passed.
- Tests were written and not run locally; CI runs them. Not tested on a real WordPress site.
- Live Zernio spec 2.20261224.132228 checked: the four calls used are unchanged.
- Production, read only: the one connected WordPress account has a username shaped like a host; the log shows two store.content_edit calls refused as not_found at 13:58 UTC, after a working list at 13:55.
- Independent Opus review: no blocker; findings 1, 3, 4 and 5 fixed, finding 2 recorded as a known limit. Typecheck, Biome, skill index and docs checks pass on 7d183c92f.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T18:52:09.9502758+05:00 — Task claimed.
- 2026-12-24T18:52:10.9746585+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T19:08:32.9083662+05:00 — Draft PR 877 opened; CI check job running. Open: owner confirms the WordPress role on the failed site; after screenshot of the connect wording; merge and release need Himesh.
- 2026-12-24T19:09:36.8478488+05:00 — Imran Khan retried after logging in to WordPress: opening the page by id and by address was refused three more times with the same words. The WordPress login does not affect the Marzigo connection. The heading to change is inside Elementor, which Marzigo does not edit.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The first run on a real WordPress site failed in two ways. Listing pages answered a bare "status 400". Reading the homepage by its address answered "no page with that id", which was wrong.

- **Finding the site's address.** The store lookup answered 404 for that site. Every page read by id and every title change needs the address too, so they would have failed the same way. On WordPress, Marzigo now takes the address from the connected account when that lookup answers 400, 403 or 404. Two edits on that site were refused with the same words, for a page that was in the list.
- **A useful refusal.** When WordPress itself refuses the page list with a 400 (`platform_api_error`), the message says the usual reason is the connected user's role, and what to check. Pages need an Editor or Administrator.
- **Connect screen.** It asks for an Editor or Administrator, and says that an Author can publish blog posts but cannot open pages.
- **Usage log.** The row keeps the supplier's error code after the status: `Status 400 (platform_api_error).` The Activity page hides it.
- **Skills.** `marzigo-website` and `marzigo-onpage-fix` tell the AI not to retry, and what to ask the owner.

Decision: D1405. Ticket: THECMO-345, a follow-up to THECMO-299.

## Not proven

The fix has not run on a real WordPress site. The log did not say which step refused the two edits; the new code in the log will.

The role is the likely cause of the 400. Nobody has confirmed it for the site that failed. If its user is already an Editor or Administrator, listing pages needs its own fix.

## How to test

1. CI: `store-blogs.test.ts` covers a site whose store lookup answers 404 (read by id, read by address, homepage, title change), which 400s get the role message, and a busy site.
2. By a person, after a release: connect a WordPress site as an Editor, ask for the list of pages, then change one page title.

## Checks run

Typecheck (core, adapters, app, web), Biome on the changed files, the skill index check and the docs check. No tests were run locally.

## Follow-ups

- Confirm the WordPress user's role on the site that failed.
- Known limit (D1405): when the address comes from the account, a WordPress site in a folder cannot tell its own page from an address beside the folder with the same last word. The preview shows the page's title.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800713220&installation_model_id=444514&pr_number=877&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F877&variant=show_it_working&signature=d6ec7aa407dbccfb459a19705a22e58f3f6e24c039d0fcc77273978adb62922a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/877?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
