<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-324",
  "title": "Hosted forms: show the business icon, name and a clean title",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-324-hosted-form",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-324-hosted-form",
  "claimId": "54ad5057-219b-4c13-b7ec-ec193368b766",
  "startedAt": "2026-12-22T16:26:01.6067892+05:00",
  "updatedAt": "2026-12-22T17:50:39.7140090+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537 (website edits) and 599 (connect links) do not touch hosted forms; the other matches are finished tasks. This task changes the look, icon and title of the public hosted form page.",
  "changeRequest": {
    "provider": "github",
    "id": "836",
    "url": "https://github.com/marzigo/marzigo/pull/836",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-324-hosted-form",
    "title": "THECMO-324: Hosted forms show the business icon, name and a clean title",
    "updatedAt": "2026-12-22T12:50:02Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-324: Hosted forms: show the business icon, name and a clean title

## Summary
<!-- engineering-memory:summary:start -->
Visitors can now see whose form they are filling in: the business's icon, name and a clear title show in the tab and on the page.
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted unit tests, typecheck, lint, contracts, skills and docs checks pass; 44 rendered states pass axe with no side scroll; e2e tests updated but not run locally
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T16:26:01.6067892+05:00 — Task claimed.
- 2026-12-22T16:26:02.8105752+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T16:49:32.9115560+05:00 — Built the approved design on feat/thecmo-324-hosted-form and committed it locally; not pushed, no PR yet,Independent review found 5 P2 and 7 P3 items; all fixed, most important: the form never posts without the spam check and keeps the answers
- 2026-12-22T17:44:42.4704718+05:00 — Merged main with PR 834 (email consent box, D1334) and fitted the box into the new form; own decision renumbered to D1335; committed locally, not pushed
- 2026-12-22T17:50:39.7140090+05:00 — Dropped the optional mark from tick boxes; pushed and opened draft PR 836; two independent reviewers started
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Hosted forms now show whose form it is. Before this, the tab had no icon, the heading was the internal form name, and the page never named the business.

- **Tab:** the business's brand kit icon and "Get in touch | Business name". With no icon, a tile with the business's first letter.
- **Page:** the business's icon and name beside the form, a public title, and a footer that says only "Form by Marzigo". New card, fields, buttons, tick boxes and choice tiles that follow the brand kit.
- **Public words:** `design` takes `title`, `intro`, `reply_time` and `phone`. The form's `name` stays internal and no longer shows on the page or in the confirmation email. No migration: they live in `design_json`.
- **Mistakes:** a new `/form.js` shows a short message under each wrong answer.
- **Spam check:** Turnstile stays hidden until it needs the visitor. The form never posts without its token, and says so and keeps the answers when the check cannot load.
- **Email consent box (D1334, #834):** shows unticked, in its saved words, right above the button. The owner's preview draws it as a tick box.
- `marzigo-forms` skill 1.5.1 covers the new words.

Decision: D1335.

### Please look closely at

- Every existing form changes look on release, and says "Get in touch" until someone asks their AI to set a title.
- The page's content security policy allows the brand kit asset origin for images only when the page uses a kit icon or logo.

## How to test

1. Open a hosted form for a business with a brand kit icon. The tab and the page show the icon and the business name.
2. Open one for a business with no brand kit. A letter tile shows in both places.
3. Send it empty. Each required field shows its own message.
4. Fill it in and send it, once with the consent box ticked and once without. Both arrive; only the ticked one is saved as subscribed.
5. Ask the AI to set a title, intro, reply time and phone number. They show on the page.
6. Repeat at 375 px, in light and dark, and with the embed.

## Checks run locally

- Vitest: forms tests in `packages/core` and `apps/public` on the last commit. Forms tests in `apps/app` and `apps/web`, and all of `packages/catalog`, before the last one-line markup change.
- Typecheck for `packages/core`, `apps/public`, `apps/app` and `apps/web`. Biome on the changed files.
- Contracts, skill build and docs entries show no drift.
- 44 rendered page states (phone and desktop, light and dark) pass axe with no side scroll. An empty and a filled send work in headless Chromium.
- Not run: the full `pnpm check`, the e2e tests (updated here), and the real Cloudflare Turnstile. A stand-in was used for it.

## Screenshots

To be added from the Preview.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800535801&installation_model_id=444514&pr_number=836&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F836&variant=prove_it_works&signature=c5e1bce812e3972f3133403e28675c6fee31d25c6754dfb915020006ae8d3035"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/836?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
