<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-329-ACCORDION",
  "title": "Approve page as an accordion with the AI app's own icon",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-329-approve-accordion",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-329-accordion",
  "claimId": "4bfeb988-069d-4040-858d-8d9fe34200e3",
  "startedAt": "2026-12-23T20:03:27.3182487+05:00",
  "updatedAt": "2026-12-23T20:32:14.5659462+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to THECMO-329 after PR 852 merged: Himesh chose the accordion approve page for a new PR; the other hits are finished tasks",
  "changeRequest": {
    "provider": "github",
    "id": "854",
    "url": "https://github.com/marzigo/marzigo/pull/854",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-329-approve-accordion",
    "title": "THECMO-329: Approve page as short rows, with the AI app's own icon",
    "updatedAt": "2026-12-23T15:31:19Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-329-ACCORDION: Approve page as an accordion with the AI app's own icon

## Summary
<!-- engineering-memory:summary:start -->
Owners approve an AI app on a shorter page: rows open for detail, the last row shows the app's own icon and address, and unknown addresses get a warning that never folds.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The approve page showed too much text at once, and its warning made well-known apps look unsafe to new owners.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The page treated every app without a published domain as unchecked, because nothing on the server knew the real addresses of Claude, ChatGPT and Gemini.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Himesh picked the accordion over the short version from PR 852 and asked for the AI apps' own icons, in a new PR.
- D1382 (revises D1352 point 7): an app earns its icon by the full address that receives access, never by its name or published domain.
- Gemini Enterprise customers share one address, so it counts only for Marzigo's own registered client.
- Copilot, Cursor and Perplexity keep the warning until their maker's page gives an address that is theirs alone.
- The line 'Approve only if you started this.' stays in view for known apps, because an address says which app gets access and not whose account.
- Himesh (2026-12-23): mark PR 854 ready when its check passes, and merge it when every check is green.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The approve page shows short rows that open one at a time; the business, the limit and the address always stay in view.
2. Claude, ChatGPT and Gemini show their own icon and no warning, decided on the server by the full address.
3. Any other address, and any app on the owner's computer, shows one warning that never folds.
4. Wrong text corrected: disconnect is in Getting started, and admins can change the limit too.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Approve page: apps/web/src/pages/auth/consent.tsx, consent.module.css and auth.module.css.
- Known app addresses: apps/app/src/connector/known-apps.ts, passed to the page as client.app by consent.ts.
- Tests: consent.test.tsx, known-apps.test.ts, and e2e in tests/connector and tests/auth. Manual guides in tests/clients updated.
- No database change, no new library, no new logo files.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Lint and typecheck passed for web and app.
- Accessibility scan passed in six approve page states, light and dark, phone and computer, with sample data.
- One independent Opus security review found no way for an attacker's own address to look trusted. It raised 8 findings; all were fixed, except that an app on the owner's own computer still gets a drawing by its name, beside a warning. The fixes had no second review.
- First CI run on d077d7329: 3 of 942 web tests failed on one wrong test expectation (the hidden Cancelling label). Fixed in eb262133f, and the draft check then passed.
- Not checked: a real connection from Claude, ChatGPT or Gemini. The e2e tests run once the PR is ready.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T20:03:27.3182487+05:00 — Task claimed.
- 2026-12-23T20:03:28.4165824+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T20:15:13.0203985+05:00 — Approve page is short rows that open for detail. The server names Claude, ChatGPT and Gemini by the full address that gets access; any other address gets a warning. Independent security review done and its findings fixed. Lint, typecheck and accessibility scan passed; unit and e2e tests left to CI; no real AI app tried yet.
- 2026-12-23T20:30:57.9004420+05:00 — eb262133f pushed; the draft check is running on it. Next: mark ready, wait for every check, merge with a merge commit, then try a real AI app on staging.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

The approve page, where an owner lets an AI app into their business, is now a few short rows.

- **Rows open for detail:** what the AI reads and writes, what waits for a yes, what it may spend, and whose role it follows. One opens at a time.
- **Always in view:** the business, the monthly limit, the address that gets access, and "Approve only if you started this."
- **The AI app's own icon:** the last row shows the Claude, ChatGPT or Gemini logo beside its address.
- **Any other address:** one short warning that never folds, and an outlined Cancel.

Before and after, with sample data: https://claude.ai/artifact/6xFQVV3GVp7nuEPSmfmFuu

## Why

Himesh picked this design over the short version from #852. Decision: D1382, which revises D1352 point 7.

## How an app earns its icon

The server compares the full address that receives access (`apps/app/src/connector/known-apps.ts`). The app's name and the domain it publishes on never count, because anyone can write those.

- Claude and ChatGPT: the addresses on their makers' own pages.
- Gemini: Google's page gives the host. Other Google projects can use that host, so only the id form of a person's own custom app counts. That form comes from two public reports.
- Gemini Enterprise: all its customers share one address, so it counts only for our own registered client.
- Copilot, Cursor and Perplexity: they get the warning for now.

## How to test

1. Connect Claude, ChatGPT and Gemini to the Preview in turn. Each shows its own icon and address, with no warning.
2. Connect any other app. The warning names its address.
3. Open the rows by mouse and by keyboard, at 375 px and on a computer, in light and dark.
4. Use an account with two businesses. "Works in 2 businesses" lists each role and limit.

## Checks

- Lint and typecheck passed.
- Accessibility scan passed in six states, light and dark, phone and computer, with sample data.
- One independent security review. Its findings are fixed.
- Unit and e2e tests run in CI. They were not run locally.

## Good to know

- Nobody has connected the real Claude, ChatGPT or Gemini to this page yet. If an app sends a different address, its users see the warning until we add it.
- A known address says which app gets access, never whose account there. That is why the "Approve only if you started this." line stays in view.

## Follow-ups

- Confirm the three addresses with a real connection.
- Add more apps when their maker's own page gives an address that is theirs alone.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800630892&installation_model_id=444514&pr_number=854&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F854&variant=prove_it_works&signature=834c0dc721bdbf72124d7781f18b9541f685d267a702247827c0328da1759104"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/854?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
