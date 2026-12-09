<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-213",
  "title": "Remove Skills/:id page from user side",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/thecmo-213-remove-skill-page",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-213-remove-skill-page",
  "claimId": "b5a20ed0-6aec-4a9c-aa59-3b91a3fa1d1f",
  "startedAt": "2026-12-09T18:02:10.1152681+05:00",
  "updatedAt": "2026-12-09T18:22:37.4409841+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-212 is the design-only artifact; this removes the live /skills/:name page and API in code. MARZIGO-REMOVE-SKILL-PAGE is the same work, closed as superseded.",
  "changeRequest": {
    "provider": "github",
    "id": "661",
    "url": "https://github.com/marzigo/marzigo/pull/661",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "web/thecmo-213-remove-skill-page",
    "title": "THECMO-213: Remove the skill page from the owner side",
    "updatedAt": "2026-12-09T13:08:18Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-213: Remove Skills/:id page from user side

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- Local: biome and tsc for apps/web and apps/app; vitest catalog tests, auth/business-routes, skills/placeholders, catalog/tool-platforms pass. ask-above-copy not run locally (www dist missing).,Reviews: Sonnet reviewer found lost platforms coverage (fixed in a382187). Astra high passes 1 to 3 (routing, tests and CI, security and docs) found nothing.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T18:02:10.1152681+05:00 — Task claimed.
- 2026-12-09T18:22:37.4409841+05:00 — PR 661 draft: check job green (13m44s). Preview, e2e and MCP Inspector skip on drafts. Not merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

Owners no longer see skills anywhere in the web app (D1004).

- `/app/skills/<name>` now opens the Catalog. The skill detail page is removed.
- `GET /api/catalog/skills/:name` is removed, along with its line in the page access policy.
- A tool's details sheet no longer lists "Skills that use it".

**Why:** Marzigo's customers are small business owners. They don't know what a skill or a tool call is, so the app shows plain outcomes only. Khaja Samiuddin and Himesh agreed this on 2026-12-09.

**Unchanged:** the AI still reads skills through `skills_find`, `skills_get` and `/.well-known/agent-skills`. The team-only skill map is not touched.

## How to test

1. Sign in, then open `/app/skills/marzigo-social-post`. You land on `/app/catalog`.
2. In Catalog, open any tool. The sheet has no "Skills that use it" row.
3. Run e2e: `tests/catalog/catalog.e2e.ts` covers the redirect for a live name, an old `cmo-` name and an unknown name.

## Tests

- Removed: the skill page API tests, the skill page e2e and its axe pass, and the placeholder walk over the skill page API.
- Kept: the "platforms on each tool" check from the removed file, now in `apps/app/test/catalog/tool-platforms.test.ts`.

## Follow-ups

- `GET /api/catalog` still returns a `skills` list that no owner screen reads. Drop it from the response and the `CatalogData` type.
- `pageSkillBody` (core skills render) and `skillSteps` (core skills parts) are now used only by their own tests. Remove them.

No release note needed beyond the decision: the page had no link in the app.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799413698&installation_model_id=444514&pr_number=661&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F661&variant=prove_it_works&signature=67f45fd5d3f17ed7cc31fedfd06784c52f949f61aa744783c48f623dbe9b1ada"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/661?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
