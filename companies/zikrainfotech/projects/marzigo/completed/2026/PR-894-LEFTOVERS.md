<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR-894-LEFTOVERS",
  "title": "Website pages PR 894: leftover review fixes and merge",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "www/app-and-connection-pages",
  "worktree": "/tmp/claude-1000/s/404937280840/scratchpad/pr",
  "claimId": "f7cadd09-a93c-4a99-9318-4833b942fe70",
  "startedAt": "2026-12-29T00:11:48.6980877+05:00",
  "updatedAt": "2026-12-28T19:43:15Z",
  "completedAt": "2026-12-28T19:43:15Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Himesh asked to fix the leftovers on PR 894 and merge it. PR 893 is contained in 894, PR 883 edits only the legal pages, PR 537 is an old draft of other site fixes.",
  "changeRequest": {
    "provider": "github",
    "id": "894",
    "url": "https://github.com/marzigo/marzigo/pull/894",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "www/app-and-connection-pages",
    "title": "Website: pages for every AI app, account, job and kind of business",
    "updatedAt": "2026-12-28T19:43:18Z",
    "mergedAt": "2026-12-28T19:43:15Z",
    "closedAt": "2026-12-28T19:43:15Z"
  }
}
engineering-memory:metadata:end -->

# PR-894-LEFTOVERS: Website pages PR 894: leftover review fixes and merge

## Summary
<!-- engineering-memory:summary:start -->
The new website pages (PR 894) no longer make a false Pinterest claim, the Billing link says See pricing, and the pages could merge and be released.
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
- Fixes were pushed to the teammate branch because Himesh asked to fix and merge.
- The website pages decision moved from D1419 to D1423, since main already had D1419 for form files.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Pinterest wording restored in three pages: editing a live Pin is a closed Pinterest beta, so the review point that asked for the change was wrong.
2. The Billing link See all prices is now See pricing.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub CI on c300d06e4: check job, Preview, MCP Inspector and e2e passed (310 passed, 32 skipped by design).
- No local tests were run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T00:11:48.6980877+05:00 — Task claimed.
- 2026-12-29T00:11:49.8497064+05:00 — Serves goal G1: Improve the landing page
- 2026-12-29T00:12:02.8726484+05:00 — Task rebound: Work happens in the session scratch checkout
- 2026-12-29T00:52:39.1742320+05:00 — PR 894 merged as 96d440125 and released to production as v0.2.108; the new pages answer on marzigo.com.
- 2026-12-28T19:43:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
The sitemap of marzigo.com grows from 16 to 245 addresses, so a person or an AI app that looks up one thing finds a page about exactly that (D1419, owner request). It needs nothing new from the app. Outside `apps/www` its own changes are only tests, the script that picks which browser tests run, one entry in `turbo.json`, one code comment and notes.

**Merge the small Getting started pull request (https://github.com/marzigo/marzigo/pull/893) first.** This branch already contains it, so nothing conflicts, and the list of files here then shows the website alone.

**New pages**
- 28 AI apps (`/claude`, `/chatgpt`, `/muse`) and one page for Muse in WhatsApp, 128 accounts (`/instagram`, `/google-ads`, `/shopify`), nine marketing jobs (`/post-to-social-media`) and 26 kinds of business (`/for/dentists`).
- A help center (20 articles), a blog (11 articles) and a list page for each group.
- `/for/healthcare` and `/for/med-spas` are the landing pages for Meta and ChatGPT ads, each with its own film. YouTube loads only after a click on the film.

**Pages that exist today**
- **Home:** new top part and example chats, prices as plain facts, and a headline that names no app: "You run the business. Your AI does the marketing."
- **Pricing:** what is free, what an account costs and what the paid extras cost, with every account that has a monthly price by name. The list of every tool's price is gone from here, because the web app's Catalog has it. The line that paid tools are priced at what they cost Marzigo is gone too.
- **Med spas:** the same design as the other business pages, and a headline that says what people search for.
- **Connect guides:** new search titles, today's steps from each maker, and in the chat apps one message to paste at the end in place of the file or the settings text. Claude Code and Codex still save the skill with one command.
- **Menu:** Features, Industries and Pricing, with submenus on a computer and a folding menu on a phone. How it works and Help are in the footer.
- **Old addresses:** `/apps`, `/capabilities` and its pages open the page that holds the same thing today.

**For search and AI answers**
- Each page has its own title and description, and all but four (home, privacy, terms and the crawler page) have their own breadcrumbs, search data and sharing picture. The sitemap lists all 245 addresses.
- On production, the Meta tag, the ChatGPT ads tag and Google Tag Manager (for Google Analytics) are on every page, once. The Preview and staging leave them out.
- Photos and faces were made for this site and show invented people, and every example business is made up.

**How it is built**
- A page is one data file in `apps/www/src/data/topics`, `businesses` or `articles`, drawn by one set of components. To add one: write the file, add its name to the list in that folder's `index.ts` (a blog article needs no list), then run `node scripts/share-pictures.mjs /its-path` in `apps/www`. A kind of business also needs its photos, a short name and an icon for the menu, and a help article needs a line in `share-cards.ts`.
- The build stops when one of these files uses a word the site may not use. `apps/app/test/site-pages.test.ts` reads every built page and fails on a dead link, a missing picture or a title used twice. `site-words.test.ts` reads the files and fails on an account a business cannot connect, an account price that is not the one on the rate card, or two pages that say the same thing.
- `apps/www/turbo.json` had its own list of inputs, shorter than the one in the root `turbo.json`, and it hid that one. A change to a shared file the site prints could leave an old page in the build cache. The short list is gone. `turbo.json` now also reruns the web app's tests when the site's source changes, because three of them read it (the connect steps, the ads tags and the legal text).
- About 20 MB of pictures come with it: 241 sharing pictures (10.6 MB), photos (7.8 MB) and faces.

## How to test
1. Run `npx astro dev` in `apps/www`, or open the Preview once this is ready for review.
2. Open the menu on a computer and on a phone. Every page is reachable from Features, Industries or the footer.
3. Read one page of each kind: `/claude`, `/instagram`, `/post-to-social-media`, `/for/dentists`, `/help/first-day`, `/blog`.
4. Open `/for/healthcare` and `/for/med-spas`. Press play: the film starts in the page. With the network panel open, nothing comes from YouTube before the click.
5. Open `/capabilities/seo`. It goes to `/get-found-on-google`.
6. Open `/brand/share/claude.jpg`: it shows the headline of `/claude`. A link shared in a chat app shows its picture only after the release, because the picture's address is on marzigo.com.

## Checks
- Unit tests of the website branch, with main at 77c4b2d25: 15,928 pass and none fail (22 skipped by design, the same as on main). Site tests, which read all built pages: 46 of 46.
- After the Getting started change was joined in: build, typecheck, lint, contracts and the web app's 1,008 tests pass.
- Browser tests with both pull requests joined: `tests/landing` and `tests/smoke` 145 of 145, `tests/connector`, `tests/home` and `tests/onboarding` 29 of 29. `tests/connections`: 99 pass, 3 fail and 4 of the same group are skipped. The same three fail the same way on main (946e73848) on this computer, so they do not come from this change. That suite passed on GitHub for the last change to these pages (https://github.com/marzigo/marzigo/pull/890).
- Lighthouse on a phone (`/`, `/instagram`, `/for/healthcare` and others, on December 28, 2026): 99 to 100 for performance.

## Screenshots
| Home | Industries menu |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/home-desktop.jpg?raw=true" width="420"> | <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/menu-industries-desktop.jpg?raw=true" width="420"> |

| An account: Instagram | An AI app: Claude, dark |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/instagram-desktop.jpg?raw=true" width="420"> | <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/claude-desktop-dark.jpg?raw=true" width="420"> |

| Ad page: healthcare | Its film |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/healthcare-desktop.jpg?raw=true" width="420"> | <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/healthcare-film-desktop.jpg?raw=true" width="420"> |

| A kind of business: dentists | Pricing |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/dentists-desktop.jpg?raw=true" width="420"> | <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/pricing-desktop.jpg?raw=true" width="420"> |

Phone, light and dark:

<img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/home-phone.jpg?raw=true" width="220"> <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/instagram-phone.jpg?raw=true" width="220"> <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/healthcare-phone.jpg?raw=true" width="220"> <img src="https://github.com/marzigo/marzigo/blob/www/app-and-connection-pages/docs/screenshots/website-pages/healthcare-phone-dark.jpg?raw=true" width="220">

## With the Getting started change
Both put the same first message in front of the owner. Where the two touched the same file, the website's version stayed: `apps/www/src/pages/guides/[client].astro`, `apps/www/src/styles/connect.css` and `tests/landing/guides.e2e.ts`. If this pull request goes in first, it brings the Getting started change along. `/claude-code`, `/codex`, `/cursor` and `/guides/cursor` end with the same message too, while Getting started gives those apps their one command and the job alone.

## On release day
- Set `published` of the 11 blog articles to that day.
- Point the first link under the healthcare film on YouTube to `/for/healthcare`.
- Open both ad pages with Meta's Test events and ChatGPT's Event Stream, and check that one visit counts once.
- Share one page link in a chat app: its own picture and title show.

## Follow-ups
- No page yet, on purpose: Delighted (its maker is closing it), Amazon ads (a connect is refused today), X ads and Campaign Manager 360 (coming soon in the app), The Trade Desk and the conversion destinations (they take pasted keys, and few small businesses use them).
- `/llms.txt` does not list the new pages, and it still tells AI apps to download the ZIP. That is app code, so it needs the owner's yes.
- The privacy page does not name YouTube yet. Proposed: "Our films play in YouTube's player in its privacy-enhanced mode. Nothing loads from YouTube until you press play. YouTube then receives your IP address and browser type, and Google processes this data under its own privacy policy."
- "See all prices" on the app's Billing page opens `/pricing`, which no longer lists every price. The button should say "See pricing".
- The words about the free first report in `data/businesses/pages/med-spas.ts` and `data/articles/help/first-day.ts` go when `FIRST_REPORT_ENABLED` is switched off.
- Nobody has used Marzigo from Muse in WhatsApp by hand yet. That page says so.

## Spec questions
None. D1419 revises D557, D660, D763, D851, D855, D1011, D1087, D1316, D1336, D1337 and D1338. This branch also brings D1336 to D1338 (one product name, the "Works with" row, a site for any business) and their release note, which are not on main yet.

<!-- engineering-memory:change-description:end -->
