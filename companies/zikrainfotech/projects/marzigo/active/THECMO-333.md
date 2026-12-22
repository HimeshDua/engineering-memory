<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-333",
  "title": "Team's feedback/Issues 22/Dec/26",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-333-team-feedback",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-333",
  "claimId": "868b937f-09e0-42bb-bfa5-593180f7c835",
  "startedAt": "2026-12-22T21:58:35.9343724+05:00",
  "updatedAt": "2026-12-22T17:51:07Z",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket for team feedback of 22 Dec 2026. No record covers sitewide schema edits or the 6-page owner check. THECMO-228 built that check and is merged; THECMO-301 adds JSON-LD proof; PR 537 is Khaja's older website edit PR.",
  "changeRequest": {
    "provider": "github",
    "id": "840",
    "url": "https://github.com/marzigo/marzigo/pull/840",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-333-team-feedback",
    "title": "THECMO-333: Stop false refusals on sitewide website changes",
    "updatedAt": "2026-12-22T17:51:07Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-333: Team's feedback/Issues 22/Dec/26

## Summary
<!-- engineering-memory:summary:start -->
Website changes that touch every page are no longer turned down by mistake, and the owner sees the old and new detail in plain words when a change is only for search and AI tools.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Issue 1, reported by Sadia Saleh for sustainmd.net: 8 schema fixes were left undone, 6 in the shared site layout (54 pages) and 2 in the blog post template (19 posts). The AI said Marzigo lets one change affect at most 6 pages, and sent the user to a developer or Marzigo support.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Issue 1 has three causes. (1a) Wrong refusal: the marzigo-website skill and the site.publish description say a change on more than 6 pages is refused, but the code (OWNER_PAGES_MAX, D1068) counts only the pages the owner must check in pictures, and one shared layout edit counts as one page. (1b) Wrong picture: a layout edit is shown on the first page file that imports the layout, which is /404 for sustainmd.net, so the owner is asked to approve pictures of the not found page. (1c) Pictures cannot show schema: structured data is invisible, so before and after look the same, and Marzigo does not prove an edit inside an existing block. PR 833 (THECMO-301, on main, not in v0.2.104) proves only new JSON-LD blocks.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Checks and pictures use a real page that shows the change; the 6-page limit counts only pages the owner must look at, and a shared part counts as one.,Edits inside existing structured data are proven by comparing values on the live page and the preview, with one plain line per detail for the owner.
- D1348: real page for shared parts, and the 6-page limit said as what it is. The limit itself and the owner's yes stay.
- D1347: structured data is proven by its values only when the page is the same outside its JSON-LD on every recorded page, no block broke, and every difference comes from the draft.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Skill and tool texts no longer say a sitewide change is refused; the AI makes the draft before it says no.,Shared parts are pictured on the home page first, never on the not found page while another page shows them; blog posts and page templates are checked on a real address.,Structured data edits on an existing block are proven by their old and new values.
2. Skill and tool texts say what the 6-page limit counts, that a shared part is one page, and to make the draft before saying no.
3. A shared layout is pictured on the home page or another real page, never on the not found page while another page shows it.
4. Blog posts and the template they share are checked on a real post, so they no longer use up the owner's 6 pages.
5. Structured data edits are proven by old and new values, with one plain line per detail for the owner.
6. Similar false refusals corrected: reading existing markup, adding a picture, a failed live build, a GitHub hiccup, putting old wording back, a search that skipped files.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-website/SKILL.md (too_many_pages line) and skills/marzigo-schema/SKILL.md
- packages/core/src/site/service.ts: OWNER_PAGES_MAX, ownerPages, pageNameOf, routesRendering, tooManyPages
- packages/core/src/site/machine.ts: machineKindOf and machineProof (JSON-LD)
- apps/app/src/tools/site.ts: ownerPictures and the site_status owner note
- packages/catalog/families/site.yaml: the site.publish description says a change on more than six pages is refused
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read main at 6b3a6739d and the v0.2.104 tag. No code was changed and no tests were run.
- Production, read-only: sustainmd.net draft 43 (BaseLayout.astro, clinic type) was accepted on 22 Dec at 16:52 UTC with page_path /404. No page-limit refusal is logged for any business since 11 Dec.
- Production, read-only: of 69 drafts since 11 Dec, 7 edit a shared part and 5 of those were sent live. 8 drafts touch more than 6 pages and 2 of those were published.
- Not checked: the blog post template file (no access to that repository) and whether draft 43 reaches the confirm link.
- Production, read-only, 16:58 UTC: draft 43 is ready with one page to check, named the 404 page, and both pictures taken. So the page limit does not block it and it now waits for the owner confirm link.
- Independent review of the first version found 6 wrong approvals; all were closed and replayed by script. Typecheck, lint, contract drift and skill build check are clean on the final code. Tests run in CI only.
- The new comparison was tried on the saved HTML of the real page: the reported change is proven with one plain line.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T21:58:35.9343724+05:00 — Task claimed.
- 2026-12-22T21:58:36.9158073+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T21:59:19.3468875+05:00 — Issue 1 diagnosed. Waiting for Himesh to approve the proposed fix. More feedback of the day can be added as Issue 2 and on.
- 2026-12-22T22:40:38.1602390+05:00 — Himesh approved the fix; built as commit 8cbee8dc5 on fix/thecmo-333-team-feedback, not pushed, no PR. Before the push, renumber decision D1346: draft PR 839 already uses that id.
- 2026-12-22T22:45:46.1528476+05:00 — Renumbered on Himesh's request: decision D1346 is now D1348 (commit ce542d43f); D1347 is unchanged. Not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changes for users

A marketer asked her AI for a fix that sits in the shared layout of a website. The AI said Marzigo only allows changes on 6 pages and sent her to a developer. That was wrong: Marzigo takes the change. The AI had read our own text.

- **No more false "too big".** The 6-page limit counts only pages the owner must look at. A shared part (layout, footer, post template) counts as one page. The AI now makes the draft before it says no.
- **The owner sees a real page.** A shared part was pictured on the "not found" page. It is now pictured on the home page, or on another real page that shows it.
- **Blog posts check themselves.** An edit inside a post is proven on that post's own address, so it no longer uses up the owner's 6 pages. The template all posts share is checked on a real post.
- **Details for search and AI tools are shown in words.** No picture can show structured data. The owner now reads a line such as: type of business changes from "Medical business, Medical organization" to "Medical clinic".

The owner's yes and the 6-picture limit stay as they were.

## Similar false refusals fixed here

| The AI said | Now |
|---|---|
| "Marzigo cannot read existing markup, ask a developer to paste it" | Reads it from the linked website |
| "Adding images through a draft is not built yet" | Points to the picture tool, which is live |
| "Your developer must fix the failed build" | Offers to put the old wording back first |
| "Ask a developer to check the draft in GitHub" after a GitHub hiccup | Waits a minute and tries once more |
| "The wording is not on the site" on a very large website | Says some files were not searched |

## Safety rule for reviewers

An edit inside structured data is proven without pictures only when all of this holds, on every page recorded for the edit:

- The live page and the preview are the same outside their JSON-LD: words, title, attributes, styles and scripts.
- No JSON-LD block is lost or broken.
- Every difference in the data comes from this draft.
- Every new value is a type, a schema.org name, or something the page shows.

Anything else goes to the owner, as before. New ratings are still refused, and a phone number or a rating cannot move to another location or business. See D1347 and D1348.

A first version counted how often a value shows on the page. An independent review found 6 ways a visible change passed that check, so this version compares the whole page. Each of those cases is now a test or was replayed by script.

Known limit: a layout value that visitors see only on a page the scan did not keep (it keeps 3).

## How to test

1. On a linked test website, ask the AI to change a value inside the JSON-LD of the shared layout.
2. `site_status` gives `search_and_ai_details` with the old and the new value.
3. Change a value that also shows on the page. It goes to the confirm page instead.
4. Ask for a style change in the same layout. The confirm page shows the home page, named "every page".

Checks run locally on the final code: typecheck and lint on the edited packages, contract drift, skill build check, and a script replay of the review cases. The tests run in CI.

## Follow-ups

- Tracking tags on a linked website: the skills still send the owner to a developer. This needs an owner call, because a tag is invisible and touches consent.
- Some skills say texts, AI calls and newsletter drafts are "not ready yet". Each needs a check against production first.
- Pull request 537 also edits `packages/core/src/site/service.ts` and will need a rebase.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800553864&installation_model_id=444514&pr_number=840&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F840&variant=prove_it_works&signature=bf30f00b3d8d31560551dbc6b5e5ac3a5060e2dd2af8703980e228e90458ba96"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/840?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
