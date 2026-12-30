<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379-NETLIFY",
  "title": "Connect Netlify directly so Marzigo can read private previews",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-379-netlify",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-379-netlify",
  "claimId": "180dbf0a-81a9-4075-97f5-5fa8cd72d0a7",
  "startedAt": "2026-12-30T19:47:36.6930275+05:00",
  "updatedAt": "2026-12-30T16:23:07Z",
  "completedAt": "2026-12-30T16:23:07Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Second half of THECMO-379: Vercel merged in PR 918, no open PR or branch touches Netlify. The other matches are finished records that share words only.",
  "changeRequest": {
    "provider": "github",
    "id": "931",
    "url": "https://github.com/marzigo/marzigo/pull/931",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-379-netlify",
    "title": "THECMO-379: connect Netlify and check a website's private previews",
    "updatedAt": "2026-12-30T16:23:10Z",
    "mergedAt": "2026-12-30T16:23:07Z",
    "closedAt": "2026-12-30T16:23:08Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-379-NETLIFY: Connect Netlify directly so Marzigo can read private previews

## Summary
<!-- engineering-memory:summary:start -->
A business can connect its own Netlify account, so Marzigo can check a website change on a private Netlify preview before it publishes. Off until Marzigo's own Netlify app is set up. Netlify drafts now also get their preview link, which never worked before.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A private Netlify preview answers 401 and Netlify has no key that opens it, so Marzigo could not check a draft and the owner could not publish. Every Netlify draft, open or private, also missed its preview link.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Netlify's check runs name no preview link; only the commit status does, and Marzigo did not read it there.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1457: a built file of the same commit proves a change on a private Netlify preview, read through the owner own Netlify sign-in,A redirect, a build file change or a change that needs pictures is never published while the preview is private,A preview address that names another pull request proves nothing
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Connect Netlify screen and sign-in, stored encrypted and sent only to api.netlify.com,Private previews are checked from the files they were built from,Netlify preview link read from the commit status,Netlify and Vercel: a sign-in started before a person left and rejoined the business is refused,Netlify and Vercel: a request that cannot be read no longer acts on the open business
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/netlify-account, packages/core/src/netlify, apps/app/src/netlify-connect, apps/app/src/site-previews.ts, packages/core/src/site/service.ts, apps/app/src/vercel-connect/routes.ts, packages/core/src/vercel/link.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI on PR 931 green: typecheck, lint, build, tests, contract check, Preview, MCP Inspector and e2e,Live file read on a real private Netlify preview passed on 2026-12-30 with a personal token; the sign-in through Marzigo own app is not tested yet,Codex review found real issues: nine, then six narrower ones, all fixed; a last pass named two small leftovers that were left as they are
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T19:47:36.6930275+05:00 — Task claimed.
- 2026-12-30T19:47:37.9369971+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T19:58:19.3744454+05:00 — Himesh approved the plan. The live test it asked for passed on 2026-12-30: a private preview answers 401, and the Netlify API gave the page's contents.
- 2026-12-30T19:58:24.2176701+05:00 — The Connect Netlify screen is written and not committed; the backend is next. Decision D1457 is claimed. No push and no PR yet.
- 2026-12-30T20:15:06.7456558+05:00 — Live test passed on a real private Netlify preview: the API gave the built page contents,Code, tests and docs written and committed locally; tests, typecheck and lint not run yet, CI runs them,Fixed on the way: the Netlify preview link is now read from the commit status, since its check runs name none
- 2026-12-30T20:27:06.4639513+05:00 — Codex security review found nine problems and a recheck found six narrower ones; all fixed with tests, two of them also in the merged Vercel sign-in,Draft pull request opened; CI runs the tests for the first time
- 2026-12-30T21:22:54.3400933+05:00 — Himesh said to merge PR 931 when green. Owed after the merge: Marzigo Netlify app and its two values, one staging run on a private preview, one after screenshot
- 2026-12-30T16:23:07Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A business can connect its own Netlify account, so Marzigo can check a website draft whose preview is private (D1457). This is the Netlify half of THECMO-379. Vercel was the first half (pull request 918).

1. **New screen:** Connections, Netlify. The owner signs in on Netlify's page and comes back connected.
2. **Private previews are checked:** Netlify has no key that opens a private preview, but its API gives the files the preview was built from. Marzigo reads those and asks for the one yes.
3. **A locked draft says why, at once:** `site.status` names the lock, what to do next, and the link to connect.
4. **Fixed on the way:** drafts on Netlify never got their preview link, private or open. Netlify's check runs name no link, so Marzigo now reads it from the commit status.

**Connecting is off after this merge.** It needs Marzigo's own app at Netlify, which a person makes (`docs/runbooks/netlify.md`). Until then the screen says Netlify can't be connected, and a locked draft names the Netlify setting to change. Point 4 works without it.

Website changes still go through GitHub. No migration, no new tool, no price change.

## What stays safe

- A build counts only when its site builds the website's own GitHub repository, its commit is the draft's newest commit, and it is ready.
- Built files show no redirect and give no picture. A redirect, a build file change, or a change the owner has to look at is not published while the preview is private.
- The sign-in is stored encrypted and sent only to `api.netlify.com`. It never follows a redirect and never reaches a reply, a log or a usage row. The code only reads.
- When the member who signed in leaves the business, their sign-in stops working here.
- A disconnect deletes Marzigo's copy. Netlify has no known way to end the sign-in from outside, so the screen says where to remove Marzigo there.
- An open preview is read as before, and Netlify is asked nothing.

A separate security review ran before this pull request and found nine problems, all fixed here with tests. The main ones: another draft's preview could pass as proof, pictures from before a preview turned private still allowed a publish, and a preview that turned private during a check could pass for a removed redirect.

Two of them were also in the merged Vercel sign-in, so they are fixed there too: a sign-in started before a person left and rejoined the business is refused, and a request that can't be read no longer acts on the open business.

## How to test

Without the app (Preview):

1. Open Connections, Netlify. It says Netlify can't be connected right now.
2. The e2e in `tests/netlify-connect` shows the connected and the ended state through the test seam, light and dark, at 1440 and 375 px.

With it, on staging: the steps under "Check it on staging first" in `docs/runbooks/netlify.md`.

## Screenshots

The e2e run saves them for each state, size and theme.

## Follow-ups

- A person makes Marzigo's Netlify app and sets its client id and secret.
- One live run on staging with a private preview. Then the public help pages can mention it.

## Open questions and known limits

- **Only the file read was tested against the real Netlify** (2026-12-30, on a private preview, with a personal token). The sign-in through Marzigo's own app was not.
- Netlify does not say how long a sign-in lasts. The code takes one that ends and one that does not.
- A page that a server makes for each visit has no built file, so it is not proven.
- On Netlify's Free and Personal plans only the team's owner sees a private project, so that person has to sign in.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/931?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
