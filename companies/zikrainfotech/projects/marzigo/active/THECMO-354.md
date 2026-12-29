<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-354",
  "title": "Update the med spa page so it matches the new ads",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-354-med-spa-ads",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-354",
  "claimId": "b246d2bc-5e6f-45aa-8214-0975e50c9ad0",
  "startedAt": "2026-12-29T22:11:18.7295593+05:00",
  "updatedAt": "2026-12-29T23:07:19.1981939+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No exact match. PR 883 changes only legal pages, PRs 870 and 918 touch no public site file, and no open branch edits the med spa page.",
  "changeRequest": {
    "provider": "github",
    "id": "921",
    "url": "https://github.com/marzigo/marzigo/pull/921",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-354-med-spa-ads",
    "title": "THECMO-354: match the med spa page to the new ads",
    "updatedAt": "2026-12-29T18:06:52Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-354: Update the med spa page so it matches the new ads

## Summary
<!-- engineering-memory:summary:start -->
The med spa page now opens with the promise the ads make, shows what ChatGPT does alone, and lets a phone visitor email themselves the sign-up link.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The ads promise that AI does your entire marketing, but the med spa page they open used other words, had no way to book a call, and gave phone visitors no way to finish the setup on a computer.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The page was written before the ads. Adding Marzigo to an AI app needs a computer, while most ad clicks come from a phone.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1447: the headline is 'Get ChatGPT or Claude to do your entire marketing.', because every headline under /for must name one of the two apps. It is a draft until Ansar and Sami confirm it.
- The comparison reuses the lines of our ChatGPT page and says Partly where ChatGPT can act by browser. The launch plan's line that ChatGPT cannot post for you is not true on paid plans.
- The emailed link is a mailto with no address, so Marzigo never sees or stores the address.
- The booking link gets the utm tags only, never a click id, because the booking page belongs to another company.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Headline, comparison, ad account question, phone email link and a hidden call button, all opt-in on the med spa page (D1447),The emailed link keeps the ad tags and names our own site as the referring one, so the webmail is never stored as the source
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/www: data/businesses (med-spas, types, rules), components/for (Hero, EmailLink), BookCall, Closing, pages/for/[business].astro, scripts/source.ts. The new parts are opt-in, so the home page and the other pages under /for do not change.
- Tests: apps/app/test/med-spas-page.test.ts, site-pages.test.ts, tests/landing/med-spas.e2e.ts, tests/landing/meta-ad-source.e2e.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Site build passed its page rules; looked at 320, 375 and 1440 px, light and dark: no side scroll, no serious axe issue,Independent review done, its three code findings fixed; tests, typecheck and lint not run, they run in CI after the push
- Draft check on PR 921 was green on af1188642 (typecheck, lint, tests, build), as reported by the building session. It runs again on f7b99a473 after main was merged in.
- Phone speed on the PR 921 Preview, median of 3 Lighthouse runs: performance 98, accessibility 100,On the Preview the sign-up button and the emailed link carry the ad tags with no click id; a full sign-up with its saved source still needs a person on staging
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:11:18.7295593+05:00 — Task claimed.
- 2026-12-29T22:11:20.0215136+05:00 — Serves goal G1: Improve the landing page
- 2026-12-29T22:26:47.1664259+05:00 — Committed locally as af1188642, not pushed. Waiting for the booking page address and a yes on the headline.
- 2026-12-29T22:29:41.0710603+05:00 — Pushed and opened as draft PR 921. CI is running.
- 2026-12-29T22:30:29.0298915+05:00 — Needed before a release: a yes on the headline from Ansar and Sami, a preview look by Himesh, Ameen and Eman, and which ads run first from Eman,The call button stays hidden until Sami gives the booking page address
- 2026-12-29T22:56:54.7827817+05:00 — PR 919 merged first and is now in this branch (f7b99a473). The page keeps its new report wording.
- 2026-12-29T22:57:01.4921804+05:00 — Himesh allowed the merge once every check is green on the exact head. A merge reaches staging only. A release needs a new yes.
- 2026-12-29T22:57:08.1847366+05:00 — Needed before a release too: one person signs up on staging from a tagged ad link and sees the source on the Team dashboard.
- 2026-12-29T23:07:19.1981939+05:00 — PR 921 is ready, merges on Himesh yes once e2e is green. Merge reaches staging only; the release conditions are in the PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The med spa page (`/for/med-spas`) now says what the ads say. An owner who taps an ad sees the same promise.

- **Opening:** "Get ChatGPT or Claude to do your entire marketing." The sharing picture has the new headline too.
- **Comparison:** "Can't ChatGPT do this by itself?" The rows come from our ChatGPT page, so both pages always say the same.
- **On a phone:** "Email yourself the link" opens the visitor's own email app. We never see or store the address.
- **New question:** "My agency runs my ad account. What do I do?"
- **Call button:** "Book a free call" is built for the top and the end. It stays hidden until `call` in `med-spas.ts` holds the real booking page.

The ad's tags stay on the sign-up buttons and on the emailed link. The booking page belongs to another company, so it gets the utm tags only. Meta's click id is never passed on.

The new parts are opt-in. The home page and the other pages under `/for` do not change. Decision: D1447.

## How to test

1. Open `/for/med-spas?utm_source=facebook&utm_medium=paid_social&utm_campaign=test&fbclid=abc` on a phone.
2. Tap "Email yourself the link". The link in the email carries the utm tags and `click=meta`, with no `fbclid`.
3. Open the page on a computer. The email line is not there, and the comparison sits after the film.

## Checks

- The site builds, and the page passes its build rules.
- Looked at 320, 375 and 1440 px, light and dark: no sideways scroll, no serious axe issue.
- Tests, typecheck and lint were not run locally. CI runs them.
- Phone speed on this page's Preview, median of 3 Lighthouse runs: performance 98, accessibility 100.
- On the Preview, the sign-up button and the emailed link both carry the ad's tags, with no click id.
- Not tried yet: the email link inside the Facebook or Instagram app on a real phone.

## Needed before a release

A merge reaches staging only. Before this goes to production:

- A yes on the headline, "entire" included, from Ansar and Sami.
- A look at the preview by Himesh, Ameen and Eman, as the ticket asks.
- Eman's answer on which ads run first, and that they open this page.
- One test sign-up on staging by a person, from a tagged ad link, and its source seen on the Team dashboard. On a Preview the automatic test stops at the sign-up form, because the saved source is read from a local database.

## Follow-ups

- The booking page address, who takes the call, and the question "What does the free call cover?" (Sami).
- A yes on the headline, "entire" included (Ansar and Sami). If it changes, draw the sharing picture again with `node scripts/share-pictures.mjs /for/med-spas` in `apps/www`.
- The wording about the first report comes from PR 919 (THECMO-366), merged into this branch.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801157353&installation_model_id=444514&pr_number=921&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F921&variant=show_it_working&signature=1794541841e079d5c689086246d72f6836565286e573dafc93d3ba2ae9d6e80d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/921?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
