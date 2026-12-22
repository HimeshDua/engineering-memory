<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-333",
  "title": "Team's feedback/Issues 22/Dec/26",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-333-team-feedback",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-333",
  "claimId": "868b937f-09e0-42bb-bfa5-593180f7c835",
  "startedAt": "2026-12-22T21:58:35.9343724+05:00",
  "updatedAt": "2026-12-22T22:45:46.1528476+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket for team feedback of 22 Dec 2026. No record covers sitewide schema edits or the 6-page owner check. THECMO-228 built that check and is merged; THECMO-301 adds JSON-LD proof; PR 537 is Khaja's older website edit PR.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-333: Team's feedback/Issues 22/Dec/26

## Summary
<!-- engineering-memory:summary:start -->
Marzigo will stop turning down sitewide website fixes it can make, check shared parts on a real page, and show owners the old and new value of structured data. Built and committed locally; not pushed or released.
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
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Skill and tool texts no longer say a sitewide change is refused; the AI makes the draft before it says no.,Shared parts are pictured on the home page first, never on the not found page while another page shows them; blog posts and page templates are checked on a real address.,Structured data edits on an existing block are proven by their old and new values.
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
Proposed, not approved yet: (1) say in the skill and tool text that a shared part counts as one page and that the AI makes the draft before it says no; (2) show a shared edit on a real page such as the home page, never /404, and name it every page; (3) prove schema edits by comparing the structured data on the preview and the live page, and show the owner the old and new values in plain words. Keep the owner yes and the 6-picture limit.
<!-- engineering-memory:change-description:end -->
