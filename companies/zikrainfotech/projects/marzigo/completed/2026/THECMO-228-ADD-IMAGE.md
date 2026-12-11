<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-ADD-IMAGE",
  "title": "site.add_image puts images into a website draft",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-228-add-image",
  "worktree": "/home/hems/projects/marzigo/.worktrees/planned-thecmo-228-add-image",
  "claimId": "361fd50a-0d70-4002-9a1c-a6be1a401e53",
  "startedAt": "2026-12-10T22:35:23.9413205+05:00",
  "updatedAt": "2026-12-11T00:12:15Z",
  "completedAt": "2026-12-11T00:12:15Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228",
  "changeRequest": {
    "provider": "github",
    "id": "703",
    "url": "https://github.com/marzigo/marzigo/pull/703",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-228-add-image",
    "title": "Add a website image tool from the Library",
    "updatedAt": "2026-12-11T00:21:26Z",
    "mergedAt": "2026-12-11T00:12:15Z",
    "closedAt": "2026-12-11T00:12:16Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-ADD-IMAGE: site.add_image puts images into a website draft

## Summary
<!-- engineering-memory:summary:start -->
The AI can now put a picture from the Library on a business's website, and it shows only after the preview proves the exact picture or the owner approves it from before and after pictures.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T22:35:23.9413205+05:00 — Task claimed.
- 2026-12-11T00:12:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- New tool `site.add_image` (`site_add_image`). It copies a Library picture (PNG, JPEG, WebP or AVIF, 5 MB at most) into a public picture folder of the business's linked website, as one commit on a new or existing draft. It uses the same draft flow as `site.write`, so a new head clears the preview proof and an earlier yes no longer counts (D1063).
- The picture joins the value proof from D1068. It is proven only when the preview serves its very bytes, with its type, at its own address, and the live site answers 404 or other bytes there. A redirect to another path never counts.
- Anything not proven falls to `preview_needs_owner`. The owner's before and after pictures are of the picture's own address, named "the new picture", so they see the picture itself.
- After publish, the live check sees a picture live only when the live site serves its very bytes. A picture the owner confirmed is never claimed as seen live.
- Catalog row, contract and MSW fixture ship with the tool. The rate card row drops "coming soon" from its name; the price stays free.

## How to test

- `packages/core`: `npx vitest run test/site/site.test.ts`
- `apps/app`: `npx vitest run test/github/site-tools.test.ts`
- `apps/web`: `npx vitest run src/lib/site-check.test.ts src/pages/approvals/site-check.test.tsx` (owner banned words)
- `pnpm contracts` (no drift)

## Plan updates

- The plan's `file`, `url`, `alt` and `slot` inputs are dropped: the tool takes a Library picture only (`library_item_id` plus `path`), and alt text goes on the page through `site_write` (D1063).

## Follow-ups

- None in this PR.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/703?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
