<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WWW-HERO-DEMO-FIXES",
  "title": "Hero demo review fixes: poster fallback, Approve click, pointer on resize",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "www/hero-demo-review-fixes",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/www-calm-public-pages",
  "claimId": "e1823650-b6ab-41e4-bc0b-64c467a61382",
  "startedAt": "2026-12-15T00:37:54.2935054+05:00",
  "updatedAt": "2026-12-15T12:58:22.0218589+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged WWW-CALM-PUBLIC-PAGES (PR 742): its three review findings. This session owns the worktree; no other task works on it.",
  "changeRequest": {
    "provider": "github",
    "id": "754",
    "url": "https://github.com/marzigo/marzigo/pull/754",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "www/hero-demo-review-fixes",
    "title": "Public site refresh after review (D1170)",
    "updatedAt": "2026-12-15T07:48:28Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# WWW-HERO-DEMO-FIXES: Hero demo review fixes: poster fallback, Approve click, pointer on resize

## Summary
<!-- engineering-memory:summary:start -->
Visitors see a livelier public site: the home hero animates like the approved artifact, home tiles, pricing and footer respond to use, and guides, pricing and legal pages are easier to read.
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T00:37:54.2935054+05:00 — Task claimed.
- 2026-12-15T00:37:55.0854756+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T00:38:06.2943932+05:00 — Task rebound: Desktop session edits only its own worktree; the planned path was never created
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The owner's review of the public site after #742, on localhost.

**Home page**
- The hero loads as the approved artifact does: the headline's words blur in once the font loads, then the line and the buttons follow. The demo starts once its top edge is in view, or after 5 s. Before, it waited for 20 percent of itself to be on screen, and only 3 to 17 percent shows above the fold on desktop, so it never started (D1170, which replaces D892 for the home hero only).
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

Release note: `changes/www-hero-demo-review-fixes.md` (improved).

## How to test
1. `pnpm build`, then `pnpm dev`. Open http://localhost:8787.
2. Home: reload and watch the headline and demo. Then use each tile in the jobs grid by mouse and keyboard, pick accounts in the pricing example, and try the film button.
3. Open /guides/chatgpt, tick a step, and copy the link from the rail. Open /pricing and scroll with the rail. Open /privacy, /for/med-spas and a missing page.
4. Repeat at 375 px and in dark.

## Checks run
- Biome on the repo, 2895 files: no fixes. `astro check`: 0 errors. Tests tsc: 0.
- `apps/app` test:site: 44 of 44 pass.
- Per area, on static builds:
  - e2e for landing, first-paint, jobs, pricing, guides, med spas, crawler, not-found, seo and screens pass, apart from tests that need the app Worker (headers, `/health`, favicon, session sign-in);
  - axe shows no serious issue, in light and dark;
  - no sideways scroll at 375 px.
- Local Lighthouse mobile: 92 to 94 for performance, 100 for accessibility.

## Follow-ups
- `.mz-glass` still draws a large soft drop. Calm it site-wide, or let `.pg-card` replace it.
- Fold `.pg-card` (the Get started surface) into `.mz-card`, so every card matches.
- The crawler's code blocks override shiki's inline colors with `!important`. A plain-text `shikiConfig` in `astro.config` would be cleaner.
- `copy.ts` swaps only a label inside a `span`, and it reports every copy in the first `[data-copy-status]` on the page.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799912908&installation_model_id=444514&pr_number=754&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F754&variant=prove_it_works&signature=e0e80fe83759d3e6e72d634281ea3432f5da176c2e398b9590ea8b480e381c21"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/754?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
