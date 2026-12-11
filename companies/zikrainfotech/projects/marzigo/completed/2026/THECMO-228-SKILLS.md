<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228-SKILLS",
  "title": "Website skills cover links, icons, schema and refusals",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/thecmo-228-website-scope",
  "worktree": "/home/hems/projects/marzigo/.worktrees/skills-thecmo-228-website-scope",
  "claimId": "0b8f6b60-4a07-4358-90bd-87a5d30f1c24",
  "startedAt": "2026-12-10T22:30:21.6675746+05:00",
  "updatedAt": "2026-12-10T21:06:47Z",
  "completedAt": "2026-12-10T21:06:47Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part of THECMO-228 audit 2026-12-10; separate problem and branch",
  "changeRequest": {
    "provider": "github",
    "id": "698",
    "url": "https://github.com/marzigo/marzigo/pull/698",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "skills/thecmo-228-website-scope",
    "title": "THECMO-228: Widen the website skill scope and stop at a refused publish",
    "updatedAt": "2026-12-10T21:10:54Z",
    "mergedAt": "2026-12-10T21:06:47Z",
    "closedAt": "2026-12-10T21:06:47Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-228-SKILLS: Website skills cover links, icons, schema and refusals

## Summary
<!-- engineering-memory:summary:start -->
The website skill now covers links, icons, removals and schema, routes team wording like create a PR to Marzigo, and stops instead of going around a refused publish.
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
- 2026-12-10T22:30:21.6675746+05:00 — Task claimed.
- 2026-12-10T21:06:47Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `marzigo-website` 1.3.0 now covers links, social icons, removals and schema values. It answers developer words such as "create a PR and push" with the same draft and preview flow.
- After a refused `site.publish`, the skill stops. It does not use `github.run` or another workaround. It gives the owner one line plus the fix list, or files `support.report`.
- Images get the fix list until `site.add_image` is ready.
- The same refusal rule is in `marzigo-schema` 1.2.2, `marzigo-onpage-fix` 1.5.3 and `marzigo-blog-article` 1.7.1.
- New eval cases for wrong links, wrong social links and the refusal. Routing words stay as phrases with "website", because probes showed "class" and "image" asks moving to other skills.
- Decision D1062 and a progress line. The generated index and skill map were reset to main and rebuilt, so versions bump once.

## Why
In production the AI hit a refused publish, then tried `github.run` to get around it. It also missed asks like "the youtube link on our website is wrong".

## How to test
- `pnpm skills:eval -- website`: 37 of 37 cases pass; routing 21 of 21 first rank (100 percent, bar 90)
- `pnpm skills:build`: 117 skills built

## Merge notes
Merged `origin/main`. Conflicts were in `docs/decisions.md` and `docs/progress.md` only (took main's, re-added this branch's lines). D1062 is free on every `origin/*` branch.

## Follow-ups
- When `site.add_image` ships, give images their own path in the skill.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/698?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
