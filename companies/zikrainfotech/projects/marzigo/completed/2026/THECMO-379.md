<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379",
  "title": "figure out and integrate both Vercel and Netlify into the marzigo",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-379-vercel-netlify",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-379-vercel-netlify",
  "claimId": "397ca540-680d-43d3-90ae-4d8677b75e19",
  "startedAt": "2026-12-29T17:25:11.6367857+05:00",
  "updatedAt": "2026-12-29T17:51:06Z",
  "completedAt": "2026-12-29T17:51:06Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "No record or PR connects a business's own Vercel or Netlify account. THECMO-363, THECMO-374-PAGE and PRs 908, 906, 898, 884, 870 and 599 touch no website or connection code. PR 907 and THECMO-375-PART-2 change website redirects in core/src/site, so this task builds on them and does not edit the same lines before they merge.",
  "changeRequest": {
    "provider": "github",
    "id": "918",
    "url": "https://github.com/marzigo/marzigo/pull/918",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-379-vercel-netlify",
    "title": "THECMO-379: connect Vercel and open a website's private previews",
    "updatedAt": "2026-12-29T17:51:09Z",
    "mergedAt": "2026-12-29T17:51:06Z",
    "closedAt": "2026-12-29T17:51:06Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-379: figure out and integrate both Vercel and Netlify into the marzigo

## Summary
<!-- engineering-memory:summary:start -->
Owners whose website is on Vercel can connect that account, so Marzigo can open private previews and publish the change. Off until a person sets up Marzigo's Vercel integration. Netlify is still open.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo edits Vercel and Netlify sites only through GitHub and must open the preview before it publishes. Both hosts can lock previews behind a login, and Marzigo has no account connection to either, so publishing stops. Netlify teams created on or after 2026-07-28 start with new projects and previews private.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo opened previews as an anonymous visitor only, so a host lock (Vercel Authentication, password, Trusted IPs) looked like a preview that does not work, and the draft did not say why.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Proposed, not approved by Himesh yet: one direct Marzigo connection per host, built like the Cloudflare account link (packages/adapters/cloudflare-account, D919), not through Zernio or Composio.,Zernio is out: neither host is on its platform list. Its Webhook blog only delivers blog articles to a custom URL.,Composio adds little: its Vercel app (414 actions, OAuth or API key) has no Composio-managed sign-in, and Netlify exists only as Netlify MCP (9 actions).,Proposed first scope: list projects, read builds, open locked previews. Domains, secrets and billing stay out.
- D1446: Vercel connects directly as its own integration. Marzigo keeps only the installation id and opens locked previews with its own bypass key. Netlify is a later, separate pull request.
- One Vercel account per business, no replace flow. The key is used only when Vercel says the preview's project builds the website's own GitHub repository, and only on that vercel.app host.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Vercel account link: adapter, core module, sign-in routes, Connections screen, disconnect that removes the install at Vercel.
2. Website tools open a locked Vercel preview with Marzigo's own bypass key, take pictures with a cookie for that host, and say when and why a preview is locked.
3. Review fixes: a site's own 401 no longer hides the pictures of an open preview, a refused key no longer sends the owner to fix access, and a locked preview is named at once instead of after five minutes.
4. Staff support view may read /api/vercel (state only), and the route coverage test lists the four Vercel routes. Both reviews missed this; the exhaustive route test names it.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/vercel-account, packages/core/src/vercel, apps/app/src/vercel-connect, apps/app/src/tools/site.ts, apps/web/src/pages/vercel.tsx, docs/runbooks/vercel.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read origin/main at fe47cbfda, the public Vercel, Netlify, Zernio and Composio docs, and Netlify API spec 3.2.0. No code changed, no live account tested, no tests run.
- Critical sub-agent review of the whole diff: 1 P1, 2 P2 and 9 P3 found. P1, both P2 and four P3 fixed in code, the rest documented or accepted. CI on PR 918 runs the tests; none ran on the laptop.
- CI check job green on e226643c7: typecheck, lint, build and all tests, with 70 new Vercel tests in six files. Not tested against the real Vercel.
- Full CI green on e226643c7: check job, Preview, MCP Inspector and e2e (397 passed, 10 skipped that need a local database; the 6 Vercel screen tests passed). Nothing ran against the real Vercel.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T17:25:11.6367857+05:00 — Task claimed.
- 2026-12-29T17:25:12.8057249+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T17:25:48.8065557+05:00 — Vercel: use a connectable account integration with short-lived tokens; long-lived tokens are deprecated. Sign in with Vercel API permissions are in private beta. A marketplace listing needs 500 installs, a shared install link does not.,Vercel open question: the protection-bypass endpoint exists, but it is not in the published integration scope table. Test it with a real integration token first.,Netlify: OAuth app is self-serve with a server-side code flow. No permission scopes were found in its public API spec, so assume a token reaches all the user can. A Netlify password reset ends every token.,Netlify open question: no documented bypass for a private preview. Test whether the API can read the draft files (raw file read by deploy) or whether the owner must make previews public.
- 2026-12-29T17:26:06.6209756+05:00 — Netlify's own MCP server has an update-visitor-access-controls operation, so previews can be made public by an app. That lowers the owner's privacy, so it would need the owner's clear yes.
- 2026-12-29T21:57:52.0258370+05:00 — Vercel part built on feat/thecmo-379-vercel-netlify. Critical sub-agent review running. No tests run on the laptop; CI runs them.
- 2026-12-29T21:57:55.8396662+05:00 — Owed by a person: make the Vercel integration, set its id, slug and secret, then one live run on a locked preview. Netlify stays open: first test what its API can read of a private preview.
- 2026-12-29T22:33:18.8659885+05:00 — Vercel part is in PR 918, marked ready. Still open on this ticket: Netlify (first test whether its API can read a private preview's files), Marzigo's own Vercel integration, and one live test on a locked preview.
- 2026-12-29T22:43:23.7262541+05:00 — Netlify plan written (.tmp/plans/THECMO-379-netlify.md), not approved. Netlify has no key for private previews; its API documents GET /deploys/{id}/files/{path}?raw=true, which returns a built file. First a live test on a private project. The API has no setting for visibility, so Marzigo cannot make previews public for the owner.
- 2026-12-29T22:50:45.7085227+05:00 — Handoff: PR 918 closes the Vercel part only. The ticket stays open for Netlify (plan waits for approval, live test first), Marzigo's own Vercel integration (docs/runbooks/vercel.md), one staging run on a locked preview, and the before and after screenshots.
- 2026-12-29T17:51:06Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A business can connect its own Vercel account, so Marzigo can open its website's private previews (D1446). Before, a preview behind a Vercel sign-in blocked publishing, and the draft did not say why.

1. **New screen:** Connections, Vercel. The owner signs in on Vercel's page, picks the website's project and comes back connected.
2. **Private previews open:** `site.status` checks the draft on the private preview, takes the picture and asks for the one yes, as on any other site.
3. **A locked draft says why, at once:** the reply has `preview_locked`, what to do next, and the link to connect.

**It is off after this merge.** It needs Marzigo's own integration at Vercel, which a person makes (`docs/runbooks/vercel.md`). Until then the screen says Vercel can't be connected, and a locked draft names the Vercel setting to change.

Website changes still go through GitHub. No migration, no new tool, no price change.

## What stays safe

- Only the installation id is saved. No token and no key is stored.
- The key is used only after Vercel says the preview belongs to this business's own install and to the website's own GitHub repository.
- The key goes to that one `vercel.app` address. It never follows a redirect to another host and never reaches a reply, a log or the database. The picture browser gets a cookie, not the key.
- The owner's own keys are never used, changed or removed.
- A fault at Vercel publishes nothing.
- Sites on Cloudflare, on Netlify and on an open Vercel preview are read as before.

A separate critical review ran before this pull request. It found one set of failing tests and two bugs, all fixed here: an open preview lost its pictures when one page asked for the site's own sign-in, and a key refused by Vercel sent the owner to fix the wrong setting.

## How to test

Without the integration (Preview):

1. Open Connections, Vercel. It says Vercel can't be connected right now.
2. The e2e in `tests/vercel-connect` shows the connected and the ended state through the test seam, light and dark, at 1440 and 375 px.

With it, on staging: the four steps under "Check it on staging first" in `docs/runbooks/vercel.md`.

## Screenshots

The e2e run saves `thecmo379-vercel-*` for each state, size and theme.

## Follow-ups

- A person makes the Vercel integration and sets its id, slug and secret.
- One live run on a project with a locked preview. Then the public help pages can mention it.
- Netlify, in its own pull request. First a small test of what its API can read of a private preview.

## Open questions and known limits

- **Not tested against Vercel itself.** Vercel's published scope table does not list the endpoint that makes the key. The staging run settles it. If Vercel refuses, a locked draft stays unpublished, as today.
- A preview on the owner's own domain gets no pass. Only `vercel.app` addresses do.
- Marzigo's key stays on the Vercel project after a disconnect, until the owner removes it.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/918?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
