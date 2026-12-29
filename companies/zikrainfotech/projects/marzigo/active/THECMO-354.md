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
  "updatedAt": "2026-12-29T22:29:41.0710603+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No exact match. PR 883 changes only legal pages, PRs 870 and 918 touch no public site file, and no open branch edits the med spa page.",
  "changeRequest": {
    "provider": "github",
    "id": "921",
    "url": "https://github.com/marzigo/marzigo/pull/921",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-354-med-spa-ads",
    "title": "THECMO-354: match the med spa page to the new ads",
    "updatedAt": "2026-12-29T17:29:14Z",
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
1. Headline, comparison, ad account question, phone email link and a hidden call button, all opt-in on the med spa page (D1447),The emailed link keeps the ad tags and names our own site as the referring one, so the webmail is never stored as the source
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Site build passed its page rules; looked at 320, 375 and 1440 px, light and dark: no side scroll, no serious axe issue,Independent review done, its three code findings fixed; tests, typecheck and lint not run, they run in CI after the push
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:11:18.7295593+05:00 — Task claimed.
- 2026-12-29T22:11:20.0215136+05:00 — Serves goal G1: Improve the landing page
- 2026-12-29T22:26:47.1664259+05:00 — Committed locally as af1188642, not pushed. Waiting for the booking page address and a yes on the headline.
- 2026-12-29T22:29:41.0710603+05:00 — Pushed and opened as draft PR 921. CI is running.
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
- Still to do on the Preview: phone speed (CI measures only the home page) and a test sign-up from a tagged ad link.
- Not tried yet: the email link inside the Facebook or Instagram app on a real phone.

## Follow-ups

- The booking page address, who takes the call, and the question "What does the free call cover?" (Sami).
- A yes on the headline, "entire" included (Ansar and Sami). If it changes, draw the sharing picture again with `node scripts/share-pictures.mjs /for/med-spas` in `apps/www`.
- The "free first report" lines stay as they are here. THECMO-366 changes them in PR 919, and the two branches merge cleanly.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801157353&installation_model_id=444514&pr_number=921&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F921&variant=show_it_working&signature=1794541841e079d5c689086246d72f6836565286e573dafc93d3ba2ae9d6e80d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/921?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
