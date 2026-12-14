<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-PRODUCT",
  "title": "One set of connect steps, honest guides and legal pages",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/product-connect-legal",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-product",
  "claimId": "17ddcef7-e454-4a75-b585-dd0934a5c509",
  "startedAt": "2026-12-14T16:10:09.4892105+05:00",
  "updatedAt": "2026-12-14T17:02:56.9155090+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix set of 2026-12-14, one area per branch. Matches are keyword hits: sibling LAUNCH-* tasks own other areas and files, PR 599 is the business-link connect flow, and the historical records are closed.",
  "changeRequest": {
    "provider": "github",
    "id": "716",
    "url": "https://github.com/marzigo/marzigo/pull/716",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "launch/product-connect-legal",
    "title": "Launch product fixes: one set of connect steps, honest guides and legal pages",
    "updatedAt": "2026-12-14T12:01:53Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LAUNCH-PRODUCT: One set of connect steps, honest guides and legal pages

## Summary
<!-- engineering-memory:summary:start -->
New owners see one correct set of connect steps for Claude, ChatGPT and Gemini in the app and on the site, guides show no internal notes, and terms and privacy promise only what exists.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Launch audit 2026-12-14: app and guides gave different menu paths, public guides printed research notes, legal pages promised in-app delete and export that do not exist, sign-up never showed the terms.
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
1. clients.ts is the one source of steps, notes and help links for Getting started and the guides (D1087),guides stop importing the research CSV; terms and privacy promise delete and export by email within 30 days (D1088),agree line at sign-in, staging hint only on staging, landing steps in the app order (D1089),review fixes: Le Chat link to Mistral docs, Perplexity plan line dropped, ChatGPT admin note widened
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest apps/web: connect-guides 6, getting-started 27, sign-in 4 passed; after review fixes 33/33,tsc apps/web and tests pass; astro check 0 errors; biome clean on changed files,apps/app med-spas-page.test.ts 12/12 after astro build of apps/www,Opus high review: 1 P2 and 3 P3, all fixed; e2e written, not run locally
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:10:09.4892105+05:00 — Task claimed.
- 2026-12-14T16:10:09.9799839+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-14T17:02:56.9155090+05:00 — Draft PR passed the check job and is marked ready for review; Preview e2e runs next.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users
- **Connect your AI (web app) and the public guides now show the same steps** for Claude, ChatGPT and Gemini, taken from each maker's help page (read 2026-12-14). Before, the app said "Settings, Connectors" (Claude), "Settings, Apps and connectors" (ChatGPT) and "Extensions" (Gemini), which no longer exist.
- Getting started now links each app's own help page next to its plan line, so an owner whose plan cannot add a connector knows where to check.
- ChatGPT: the guide and app say what OpenAI's help page says. Business, Enterprise and Edu can add a custom connector, on the web; on Business an admin or owner adds it. The old, unconfirmed line "on other plans your AI may only read" is gone. Each message that needs Marzigo uses @ and picks it.
- **Public guides no longer print research notes** ("UNVERIFIED", "stale", "checked 2026-10-09", "dynamic client registration", "Secure MCP Tunnel"). Each section shows one plain line and a link to the maker's help page.
- **Terms and privacy policy** no longer promise delete or export "in the web app". To delete a business or export or delete information, email hello@marzigo.com and Marzigo does it within 30 days. The book-a-call sentences are gone. Both pages dated 2026-12-14.
- **Sign-in** shows "By continuing, you agree to the Terms and the Privacy policy." with both links.
- The Google sign-in error says "On staging, use your team work email." only on staging.
- **Landing, How it works**: same five cards and look, now in the app's order: Create your account, Connect your AI, Add your business and accounts, Add credits when you want them, Ask, then approve.

## How to test
1. Open `/guides/claude`, `/guides/chatgpt`, `/guides/gemini`. Each section has a plain note and a "... help page" link. No "checked" date or research notes.
2. Sign in, open Getting started on Connect your AI, pick Claude, ChatGPT and Gemini in turn. The guide shows the same steps, and "Read <app>'s help page" opens the maker's page.
3. Open `/app/sign-in`: the agree line sits under the buttons with Terms and Privacy policy links. Open `/app/sign-in?error=google`: no staging line outside staging.
4. Open `/terms` and `/privacy`: delete and export are by email within 30 days; no book-a-call form.
5. Open `/` and scroll to How it works: the five steps follow the app's order.

## Screens changed (screenshots to be added by a person)
- Web app: Getting started, Connect your AI step (Claude, ChatGPT, Gemini tabs; other tabs gain a help link where they have a plan line).
- Web app: Sign in (agree line; Google error text off staging).
- Site: `/guides/*` (every guide), `/terms`, `/privacy`, home page How it works.

## Follow-ups (person steps)
- A real ChatGPT Plus test: OpenAI's page does not mention Plus or Pro. Paid ChatGPT ads (D1076) may bring Plus users who cannot add the connector.
- The legal entity name for the terms and privacy policy (recommended: the company that owns the Stripe account).
- Grok, Perplexity, Copilot, Codex, Hermes and the editors keep their earlier steps; they were not rechecked against official pages on this branch. Perplexity's help page refuses automated reads, so its plan line is dropped until a person checks it. `cursor.com/docs/mcp` now redirects to docs.grok.com; a person should confirm it is still the right page.
- Le Chat was rechecked after review: its old help link returned 404. It now points at Mistral's MCP connectors page, and its steps and admin note follow that page.
- `tests/clients/gemini.md` and `connector.md` (person scripts) still mention dynamic client registration; internal only.
- `PUBLIC_BOOK_CALL_FORM_URL` stays in `apps/www/turbo.json` env with no form using it.

## Spec questions
- The plan asked for a home "among packages both apps already depend on". `@cmo/www` depends only on `@cmo/ui`, and adding `@cmo/core` would need an install. The one source stays `apps/web/src/lib/clients.ts`, which the site already imported (D1087). Move it to a package later if wanted.
- The plan said the ChatGPT plan limit was unconfirmed. OpenAI's help page (updated about 2026-12-11) now names Business, Enterprise and Edu, so the line stays, stated as OpenAI's list with the link.
- The landing shows five cards for the app's account step plus four setup steps plus the first ask. "Your business" and "Your accounts" share one card to keep the five drawings and the look.
- Privacy still says "You can see and correct your information in the web app" and the terms still name caps and confirm links in the web app; those exist today, so they stay.

## Official help pages used (read 2026-12-14)

- Le Chat: https://docs.mistral.ai/le-chat/knowledge-integrations/connectors/mcp-connectors
- Claude: https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp
- ChatGPT: https://help.openai.com/en/articles/12584461-developer-mode-and-full-mcp-connectors-in-chatgpt
- Gemini: https://support.google.com/gemini/answer/17209137

## Decisions
D1087 (one source for steps), D1088 (guides and legal pages), D1089 (agree line, staging hint, landing order).

## Checks run
- `npx vitest run src/lib/connect-guides.test.ts` (apps/web): 6 passed.
- `npx vitest run src/pages/getting-started.test.tsx` (apps/web): 27 passed.
- `npx vitest run src/pages/auth/sign-in.test.tsx` (apps/web): 4 passed.
- `npx tsc --noEmit -p .` (apps/web): passed.
- `npx astro check` (apps/www): 0 errors, 0 warnings, 0 hints.
- `npx tsc --noEmit -p tests` (root e2e tests): passed.
- `npx biome check` on the 18 changed TS, CSS and JSON files: passed, 4 warnings that also exist on main (auth.module.css specificity).
- Not run: `apps/app/test/med-spas-page.test.ts` and `tsc -p apps/app/test` (they need a www build and `wrangler types`); e2e in `tests/landing`, `tests/auth`, `tests/onboarding` (written, CI runs them); `pnpm check`; Lighthouse.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799840177&installation_model_id=444514&pr_number=716&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F716&variant=prove_it_works&signature=4eeaaf68abfbf62c54a53aa9be809e59d9a80aaceaba4bd6724cc832ff25913f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/716?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
