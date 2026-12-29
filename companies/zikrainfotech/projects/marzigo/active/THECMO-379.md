<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379",
  "title": "figure out and integrate both Vercel and Netlify into the marzigo",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-379-vercel-netlify",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-379-vercel-netlify",
  "claimId": "397ca540-680d-43d3-90ae-4d8677b75e19",
  "startedAt": "2026-12-29T17:25:11.6367857+05:00",
  "updatedAt": "2026-12-29T17:26:06.6209756+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No record or PR connects a business's own Vercel or Netlify account. THECMO-363, THECMO-374-PAGE and PRs 908, 906, 898, 884, 870 and 599 touch no website or connection code. PR 907 and THECMO-375-PART-2 change website redirects in core/src/site, so this task builds on them and does not edit the same lines before they merge.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-379: figure out and integrate both Vercel and Netlify into the marzigo

## Summary
<!-- engineering-memory:summary:start -->
Research only so far: owners whose website is on Vercel or Netlify will be able to connect that account, so Marzigo can publish a website change even when the host keeps its previews private.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo edits Vercel and Netlify sites only through GitHub and must open the preview before it publishes. Both hosts can lock previews behind a login, and Marzigo has no account connection to either, so publishing stops. Netlify teams created on or after 2026-07-28 start with new projects and previews private.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Proposed, not approved by Himesh yet: one direct Marzigo connection per host, built like the Cloudflare account link (packages/adapters/cloudflare-account, D919), not through Zernio or Composio.,Zernio is out: neither host is on its platform list. Its Webhook blog only delivers blog articles to a custom URL.,Composio adds little: its Vercel app (414 actions, OAuth or API key) has no Composio-managed sign-in, and Netlify exists only as Netlify MCP (9 actions).,Proposed first scope: list projects, read builds, open locked previews. Domains, secrets and billing stay out.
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
- Read origin/main at fe47cbfda, the public Vercel, Netlify, Zernio and Composio docs, and Netlify API spec 3.2.0. No code changed, no live account tested, no tests run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T17:25:11.6367857+05:00 — Task claimed.
- 2026-12-29T17:25:12.8057249+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T17:25:48.8065557+05:00 — Vercel: use a connectable account integration with short-lived tokens; long-lived tokens are deprecated. Sign in with Vercel API permissions are in private beta. A marketplace listing needs 500 installs, a shared install link does not.,Vercel open question: the protection-bypass endpoint exists, but it is not in the published integration scope table. Test it with a real integration token first.,Netlify: OAuth app is self-serve with a server-side code flow. No permission scopes were found in its public API spec, so assume a token reaches all the user can. A Netlify password reset ends every token.,Netlify open question: no documented bypass for a private preview. Test whether the API can read the draft files (raw file read by deploy) or whether the owner must make previews public.
- 2026-12-29T17:26:06.6209756+05:00 — Netlify's own MCP server has an update-visitor-access-controls operation, so previews can be made public by an app. That lowers the owner's privacy, so it would need the owner's clear yes.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
