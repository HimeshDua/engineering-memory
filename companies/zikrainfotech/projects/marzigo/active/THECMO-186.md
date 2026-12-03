<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-186",
  "title": "Website connection states the AI can explain (Release 1)",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "github/site-connection-states",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/site-connection-states",
  "claimId": "896496c0-3516-49c2-9730-3469c0dd0855",
  "startedAt": "2026-12-02T23:39:37.4862147+05:00",
  "updatedAt": "2026-12-03T11:10:04Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Release 1 of THECMO-186: AI-side states, links, skill, routing; stacks on PR 558 (page) and leaves PR 559/561 (Later)",
  "changeRequest": {
    "provider": "github",
    "id": "562",
    "url": "https://github.com/marzigo/marzigo/pull/562",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "github/site-connection-states",
    "title": "Website connection states for the AI (THECMO-186 release 1)",
    "updatedAt": "2026-12-03T11:10:04Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-186: Website connection states the AI can explain (Release 1)

## Summary
<!-- engineering-memory:summary:start -->
When Marzigo cannot change a website, the AI now tells the owner why in plain words (six states) with a link that opens the right business and step, and offers a fix list.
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
- D861: six connection states read from data Marzigo already keeps; site tool error codes unchanged, connection added as a field,installed_no_site lasts only while the 15 minute sign-in grant lives; a durable record needs a table (later),Builder sites get no connect link, only the fix list (owner choice)
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fix: the GitHub sign-in grant is read only for the person who made it; API keys read none (P1 privacy).,Review fix: lost_access when GitHub takes the website repository out while other picks stay.,Review fix: a GitHub outage stays vendor_error; no_repository no longer forces lost_access.,Review fix: installed_no_site wording matches the picker (Marzigo cannot see the website) with one link.
2. Review 3 (Astra high): a moved repository (HTTP 3xx) is lost access, not an outage; a builder site gets no connect_url. Tests added in site-tools (8 pass).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- core site-connection, start-brief, start, github-link, site tests: 151 pass,app site-tools 5 pass; cmo-start-google, skills, github 70 pass; catalog 1816 pass,skills:eval website 33 of 33, routing 100 percent; social links case failed before the skill change,e2e github-shared 15 pass on branch stack 8797 (add-account lead needs GitHub settings, so it is checked on the Preview),typecheck web, core, app; biome; pnpm contracts no drift; skills:check
- Core site-connection and start-brief tests 28 pass; app site-tools 6 pass; core and app typecheck clean; biome clean; contracts no drift; skills check OK; website eval routing 100 percent.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-02T23:39:37.4862147+05:00 — Task claimed.
- 2026-12-02T23:57:45.2966631+05:00 — Task resumed.
- 2026-12-02T23:58:00.8126212+05:00 — Commit 87b660c0 on github/site-connection-states, stacked on PR 558; two Astra xhigh reviews running
- 2026-12-03T01:17:09.8323389+05:00 — Two Astra xhigh reviews done and fixed; draft PR 562 opened, stacked on 558. Follow-up: useBusinessFromLink drops business= when a switch fails.
- 2026-12-03T14:28:31.2939571+05:00 — Cleanup pass: connection.ts reuses hostOf (moved to site/hosts.ts to avoid an import loop), listPickEvents and installationsOf; start brief keeps one org and context read. Pushed to PR 562.
- 2026-12-03T16:10:10.5476930+05:00 — Review fixes pushed: legacy link with no repositories now asks to pick, a moved or deleted saved repository gives lost access, only a removal of the website's own repository (since the last owner pick) marks it lost, skill text matches the GitHub screen. Astra rechecked the fix and its two findings were fixed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

THECMO-186, release 1. When Marzigo cannot change a business's website, the AI used to get only "not connected" and kept sending the same link. Now it gets one of six states, each with a sentence for the owner and the right next step.

| State | When | Owner hears |
|---|---|---|
| `not_started` | Nothing linked yet | Your website isn't connected yet. It takes about 2 minutes. |
| `installed_no_site` | The person's own GitHub sign-in (last 15 minutes) shows only accounts with no website | You're using the account {login}, but I can't see your website in it. It's probably in your team's account. |
| `site_not_picked` | GitHub is linked or the sign-in shows websites, but none is picked | Pick which website I may change. |
| `connected` | The business reaches its website | Connected to {domain}. |
| `lost_access` | The app was removed on GitHub, the website's repository was taken out of the app or moved, or the sign-in ended | I can't reach {domain} any more. Your live site is fine. |
| `not_on_github` | A builder's own address (such as wixsite.com) or a WordPress, Wix, Webflow or Squarespace site connected | Your website runs on {builder}... I can write a fix list. No link. |

- **Core:** `siteConnectionOf` in `packages/core/src/site/connection.ts`. It reads only data Marzigo already keeps. It calls neither GitHub nor the website.
- **Site tools:** errors keep their codes and add `connection` plus a new hint: say the words as written, send each link once, check once after "I've connected it". A GitHub outage stays a `vendor_error`, so the owner is never told to reconnect because GitHub was down.
- **Privacy:** the sign-in grant is read only for the person who made it. Another member or an API key never sees someone's GitHub accounts.
- **`marzigo_start`:** adds `website_connection`. Contracts are regenerated.
- **Links:** every link carries `business=`. `installed_no_site` also carries `step=add-account`. The GitHub screen then leads with "Add your team's account" and focuses it.
- **Skill:** `marzigo-website` 1.2.1 states the problem first, says the state's words, maps screenshots of the connection screens, and writes a fix list with `library.save`.
- **Routing:** "my website has wrong social media accounts" now routes to `marzigo-website`. Before this change it went to `marzigo-analytics-answers`.
- **Decision:** D861.

Stacked on #558 (base `github/empty-picker`). Merge #558 first, then retarget this PR to `main`.

## How to test

- `pnpm test --filter @cmo/core -- site-connection start-brief`
- In `apps/app`: `pnpm exec vitest run test/github/site-tools.test.ts`
- `pnpm skills:eval -- website`
- `pnpm exec e2e run tests/github-connect/github-shared.e2e.ts`
- On the Preview, open `/app/connections/github?step=add-account`. "Add your team's account" comes first and has focus.

## Screenshots

The add-account lead needs GitHub's app settings. Local stacks don't have them, so the screen there says "Not available". The e2e test checks the order and focus wherever GitHub is ready. Screenshots come from the Preview.

## Follow-ups

- Shared web hook `useBusinessFromLink`: when switching to the linked business fails, it drops `business=` and the page shows the current business. Item pages catch this by id; the GitHub screen has no id. Fix it for every page in its own PR.

- Keep `installed_no_site` past the 15 minute sign-in (needs its own table).
- Later release: waiting changes, request emails, `pending_approval`, `no_permission`, and the admin fallback.

## Spec questions

- `marzigo_start.website_connection` is a new output field the plan contract does not have yet. It is listed as a plan deviation (D861).

## Review

Two Codex (gpt-6-astra, xhigh) reviews. Fixed: grant privacy (P1), partial repository removal, outage read as lost access, and the generic "Add it on GitHub" link. The business-switch finding is a follow-up above.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798834583&installation_model_id=444514&pr_number=562&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F562&variant=start_proof&signature=2371679fcaf4676375d76b343cf1bbed9c786eff3b2d9a9dcbe65eb62ba34659"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/562?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
