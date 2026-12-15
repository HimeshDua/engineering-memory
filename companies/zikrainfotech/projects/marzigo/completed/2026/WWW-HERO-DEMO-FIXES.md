<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WWW-HERO-DEMO-FIXES",
  "title": "Hero demo review fixes: poster fallback, Approve click, pointer on resize",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "www/hero-demo-review-fixes",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/www-calm-public-pages",
  "claimId": "e1823650-b6ab-41e4-bc0b-64c467a61382",
  "startedAt": "2026-12-15T00:37:54.2935054+05:00",
  "updatedAt": "2026-12-15T13:31:47Z",
  "completedAt": "2026-12-15T13:31:47Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged WWW-CALM-PUBLIC-PAGES (PR 742): its three review findings. This session owns the worktree; no other task works on it.",
  "changeRequest": {
    "provider": "github",
    "id": "754",
    "url": "https://github.com/marzigo/marzigo/pull/754",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "www/hero-demo-review-fixes",
    "title": "Public site refresh after review (D1174)",
    "updatedAt": "2026-12-15T13:31:51Z",
    "mergedAt": "2026-12-15T13:31:47Z",
    "closedAt": "2026-12-15T13:31:48Z"
  }
}
engineering-memory:metadata:end -->

# WWW-HERO-DEMO-FIXES: Hero demo review fixes: poster fallback, Approve click, pointer on resize

## Summary
<!-- engineering-memory:summary:start -->
The public site has a new calm look across home, guides, pricing, legal, crawler and the med spa page, follows the device light or dark setting with no switch, and its code is deduplicated with no visible change.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After PR 742 the owner reviewed localhost: the hero demo never started on desktop, Say pills changed size on load, the grid tiles looked dead and cut, and the other public pages looked plain beside the new home page.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The demo waited for 20 percent of itself on screen, but only 3 to 17 percent shows above the fold on desktop; the grid used fixed 236 px rows that clipped tall cards.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1170: the home hero loads word by word as the artifact does, replacing D892 for the home hero only,Buttons: Zeke disc on large sign-up links and a pointer-following face light; no lift or glow (D998),Guide steps stay an ordered list; each number square is a page-only checkbox
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Hero words blur in after font load; demo starts once its top edge shows or after 5 s,2. Say pills keep one width; film gets a corner play, pause and resume button,3. Jobs grid: rows size to content, one real control per tile with a first beat,4. Hub, home pricing picker, footer with logos, FAQ toggle, shorter step text, step numbers removed,5. Guides two columns with sticky link rail; pricing section rail; legal On this page rail; 404 places
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/www home components, scripts and front.css,apps/www guides pages, connect.css, components/guides,apps/www pricing, med spas, legal layout, crawler, 404, site.css buttons and footer,tests/landing first-paint, landing, jobs, pricing; apps/app ask-above-copy test
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome 2895 files clean; astro check 0 errors; tests tsc 0; no dashes or raw colors,apps/app test:site 44 of 44 after fixing the price list row parse,helpers: e2e landing areas pass except app-Worker tests; axe clean; no side scroll at 375; Lighthouse 92 to 94 local,dev server: 9 public pages 200 or 404 as expected, no console errors
- CI draft check job passed on 760b332b5 (PR 754)
- d00bb2fd4: biome 69 files clean, astro check 0, no dashes; e2e on a static build guides, connections-list, pricing, crawler, landing, jobs, med-spas 81 of 83 (only /health, which needs the Worker); FAQ probe one open, cross offset 0 px; picker no side scroll at 375.
- fb555fe74: astro check 0 errors; Biome clean on 84 files; e2e static build: pricing, crawler, guides, connections-list, footer 26/26; jobs and landing 28/29 (/health needs Worker); med-spas 7/7; legal 40/49 (9 need Worker headers).
- e9de272eb: computed-style diff of all 18 pages at 1280 and 375 in light and dark: 0 real differences (36 hits were the test server port in image URLs); astro check 0; Biome clean; landing e2e static 86/99, 13 Worker-only,f3bca8186: med-spas and landing e2e static 28/29 (/health Worker-only); light band seam sampled white to white; header has no side scroll at 375, 768, 1280
- 229b32516: Biome repo-wide 0 errors (2906 files); astro check 0; typecheck app, web, www 5/5; tests tsc 0; apps/app test:site 44/44,229b32516: landing e2e static 87/100 (13 Worker-only); Worker tests on pnpm dev 35/35; landing.e2e.ts on pnpm dev 21/21; second pass computed-style diff 0 apart from FAQ radius token
- 68a0d784f: apps/web connect-guides.test.ts 10/10; CI run on 229b32516 had every other test task green (only @cmo/web failed, 1 test); Biome and astro check clean
- 71fd550cb: CI check job pass (run 49544248426); local pnpm build then apps/app test:site 44/44 with mains new rate card; Biome repo-wide 0 errors
- c5eded565: tests/z360-connect local e2e 10/10 on pnpm dev; Biome and tests tsc clean
- c5eded565: all CI green (check, Preview, MCP Inspector, e2e run 49549237122); merged by merge commit on owner request
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T00:37:54.2935054+05:00 — Task claimed.
- 2026-12-15T00:37:55.0854756+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T00:38:06.2943932+05:00 — Task rebound: Desktop session edits only its own worktree; the planned path was never created
- 2026-12-15T14:35:35.7215715+05:00 — Docs pages hold still (no scroll reveal, no blur), copied status for screen readers only, shorter guide notes, tile account picker, FAQ one open at a time with a centered cross (d00bb2fd4).
- 2026-12-15T15:20:23.9103177+05:00 — fda178bbb to a80f43005: copy icon animation, calmer jobs tiles, SVG bakery logo and pie, price ledger, hidden example line.,fb555fe74: guides breadcrumb and 80rem layout, legal pages header-width with active rail bar, crawler facts, folded price notes, med spa hero, jobs shared reveal, lighter film hover, footer sign-up link.
- 2026-12-15T17:16:58.4342583+05:00 — 761d079ed: header is a solid bar with a Guides link and a full phone menu sheet; Pricing stays a home-section jump (owner: keep it as is),35421ad17: merged main; this branchs hero decision renumbered D1170 to D1174 (main used D1170 to D1173),e9de272eb: first dedupe pass, five Sonnet xhigh helpers by area; net 234 lines shorter; computed styles of 18 pages x 4 variants unchanged,30b9d4f6c: no theme switch anywhere (owner ask); pages follow the device setting; saved-theme read removed (D1176, D1175 taken on another branch),f3bca8186: med spa review feedback (Sami): Works with row of AI app logos in the hero, counted from the guide list; .mz-tint band fades to white in light
- 2026-12-15T17:43:15.4599959+05:00 — 8f98309b7: second dedupe pass, two Opus high helpers; one CopyButton and one appsNamed helper, --muted alias removed, shared test steps; computed styles unchanged except the FAQ toggle radius token,ade873f64: fixed the check job: pumpkin pie SVG had no title (Biome error); site test now collapses the space the hidden colon and full stop leave,229b32516: final Opus xhigh review found no P1 or P2; its three nits fixed (menu inert and focus test, saved-theme test, stale switch comments)
- 2026-12-15T17:46:11.4293302+05:00 — 68a0d784f: CI web test (D1139 guard) failed: the shortened home setup step had dropped "Marzigo works on a website already on GitHub"; restored in a short line
- 2026-12-15T18:02:46.7733512+05:00 — 71fd550cb: merged origin/main (HappyWan D1177); decisions.md conflict resolved by keeping D1174, D1176 and D1177; check job green on the draft; PR marked ready; owner rule: merge only when every check is green, e2e included
- 2026-12-15T18:18:23.5879360+05:00 — Ready run on 71fd550cb: check, Preview and MCP Inspector green; e2e 1 of 292 failed (z360-connect "Needs reconnect": pill read "Not available"),Root cause: that test never pinned Z360 readiness and Previews have no Z360 login, so it failed on every PR whose e2e selects the Z360 area; c5eded565 pins it like the sibling test, with unroute in finally
- 2026-12-15T18:26:26.9143241+05:00 — Ticket: THECMO-255 (Improve other public pages of Marzigo); follows WWW-CALM-PUBLIC-PAGES (PR 742)
- 2026-12-15T13:31:47Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The owner's review of the public site after #742, on localhost.

**Home page**
- The hero loads as the approved artifact does: the headline's words blur in once the font loads, then the line and the buttons follow. The demo starts once its top edge is in view, or after 5 s. Before, it waited for 20 percent of itself to be on screen, and only 3 to 17 percent shows above the fold on desktop, so it never started (D1174, which replaces D892 for the home hero only).
- The Say pills keep one width while they enter.
- The film has a round play, pause and resume button at the poster's bottom right, driven by the YouTube player's postMessage API. With JavaScript off, the poster stays a plain link to the film.
- Jobs grid:
  - rows size to their content, so no tile cuts its control;
  - every tile has one real control (platforms and Approve, ad switch, Post reply, holiday hours, rank map, chart scrub, audience, next free tool), and each shows itself working once as it scrolls in.
  - This also fixes an ad switch that drew "off" while it said "Running".
- Hub: the approval line under Zeke is gone, and pointing at an account lights its wire.
- Home pricing: an account picker with a live monthly total, built from the rate card.
- How it works: no step numbers, and one short line per step. Without motion, scenes no longer stack the old and new labels.
- FAQ: a calm round toggle and tidier type.
- Footer:
  - AI app logos and icon chips;
  - a connector link copy row;
  - a light and dark switch.
- Buttons, site-wide: large sign-up links carry Zeke on a white disc, "See every price" carries a list icon disc, and a soft light follows the pointer on the button face. Nothing lifts or glows (D998).

**Other pages**
- Guides:
  - two columns, with a sticky rail for the connector link and sign up;
  - steps you can tick while you work (page only, nothing stored);
  - the app's control names set apart;
  - logo cards on the index.
  - Step wording is unchanged.
- Pricing: a sticky rail of the 16 sections, and the plainly free tools of each section in one panel. Prices still come only from the price list.
- Privacy and terms: an "On this page" rail on wide screens. The wording is unchanged.
- Med spas, crawler and 404:
  - the Get started card surface;
  - padded code panels on the crawler page;
  - three places to go from the missing page.
- Header: no light and dark switch on any page (D1176). Every page follows the device setting, and an old saved choice no longer sticks.
- Med spa hero: a "Works with" row of AI app logos (Claude, ChatGPT, Gemini, Copilot, then "+N" from the guide list, linking to /guides).
- Light mode: the pale blue section bands fade back to white, with no hard line under them (med spas, home, pricing).

**Code cleanup (no visible change)**
- Two dedupe passes across the branch: merged repeated CSS rules, removed dead selectors and code, one `CopyButton`, one `appsNamed` helper, shared test steps in `tests/landing/support.ts`. Net about 290 lines shorter.

Release note: `changes/www-hero-demo-review-fixes.md` (improved).

**Test fix outside the site**
- `tests/z360-connect`: the "Needs reconnect" test now pins Z360 readiness, like the test above it. A Preview has no Z360 login, so it failed on every pull request whose e2e runs the Z360 area.

## How to test
1. `pnpm build`, then `pnpm dev`. Open http://localhost:8787.
2. Home: reload and watch the headline and demo. Then use each tile in the jobs grid by mouse and keyboard, pick accounts in the pricing example, and try the film button.
3. Open /guides/chatgpt, tick a step, and copy the link from the rail. Open /pricing and scroll with the rail. Open /privacy, /for/med-spas and a missing page.
4. Repeat at 375 px and in dark.

## Checks run
- Biome on the repo, 2906 files: 0 errors. `astro check`: 0 errors. Typecheck of app, web and www: 5 of 5. Tests tsc: 0.
- `apps/app` test:site: 44 of 44 pass.
- Both dedupe passes: computed styles of all 18 pages at 1280 and 375 px, in light and dark, compared with the build before. No difference apart from the FAQ toggle's radius token (999px to 9999px, still round).
- e2e:
  - `tests/landing` on a static build: 87 of 100. The 13 left need the app Worker;
  - those Worker tests (headers, favicon, not-found, meta-ad-source) and `landing.e2e.ts` against `pnpm dev`: 35 of 35, then 21 of 21 after the last test changes.
- A final read-only review (scripts, hover and focus states, accessibility, data, tests, repo rules): no blocking findings; its three nits are fixed.
- Local Lighthouse mobile (earlier round): 92 to 94 for performance, 100 for accessibility.

## Follow-ups
- `.mz-glass` still draws a large soft drop. Calm it site-wide, or let `.pg-card` replace it.
- Fold `.pg-card` (the Get started surface) into `.mz-card`, so every card matches.
- The crawler's code blocks override shiki's inline colors with `!important`. A plain-text `shikiConfig` in `astro.config` would be cleaner.
- `copy.ts` swaps only a label inside a `span`, and it reports every copy in the first `[data-copy-status]` on the page.

## Spec questions
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/754?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
