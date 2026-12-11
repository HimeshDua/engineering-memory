<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-GITHUB-GUARD",
  "title": "Block raw GitHub writes on linked website repos",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-github-guard",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-site-github-guard",
  "claimId": "15134619-7b77-4563-999c-2bc156c6cd01",
  "startedAt": "2026-12-10T22:05:14.3701217+05:00",
  "updatedAt": "2026-12-10T21:39:25Z",
  "completedAt": "2026-12-10T21:39:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical records only; new guard on github.run for linked site repos, found in the 2026-12-10 prod audit",
  "changeRequest": {
    "provider": "github",
    "id": "695",
    "url": "https://github.com/marzigo/marzigo/pull/695",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-github-guard",
    "title": "THECMO-228: Keep github_run to reads on website repositories",
    "updatedAt": "2026-12-10T21:44:54Z",
    "mergedAt": "2026-12-10T21:39:25Z",
    "closedAt": "2026-12-10T21:39:25Z"
  }
}
engineering-memory:metadata:end -->

# SITE-GITHUB-GUARD: Block raw GitHub writes on linked website repos

## Summary
<!-- engineering-memory:summary:start -->
AI apps can no longer change a business's live website through the raw GitHub tool; every website change goes through Marzigo's draft, preview and approval.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After site.publish refused drafts on 2026-12-10, the AI used github.run (merges, contents PUT, refs, pulls) to change linked client sites live with no preview proof (Castle Hills ER merge, texas-cip images, cure-allergy and purposeful_healing hand-made PRs on 2026-11-27).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
githubRunRisk only picks approval strength and never refuses; nothing ties linked site repos to the site tools; instructions offer github.run as fallback and do not cover PR or push wording.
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
- Codex gpt-6-astra high: 3 review rounds; rounds 1 and 2 found 7 real bypasses (all fixed), round 3 no findings.,Targeted tests after main merge: core github-site-guard 10 pass, app github 65 pass, start 12 pass; biome clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T22:05:14.3701217+05:00 — Task claimed.
- 2026-12-11T01:56:36.1853681+05:00 — PR 695 check job green on the merge head; merged into main with a merge commit.
- 2026-12-10T21:39:25Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`github_run` can now only **read** a business's linked website repository. The website tools (`site_write`, `site_publish`) are the only way to change a linked site, so every change goes through a draft, a preview and one yes.

Why: on 2026-12-10, after `site_publish` refused a draft, an AI merged that draft into a client's live site with `github_run`. On another site it pushed 5 image files straight to the live branch. Neither change had a preview check. (THECMO-228)

- New core guard `packages/core/src/github/site-guard.ts`:
  - Every REST write resolves its target to a numeric repo id: the picked id, `/repositories/ID`, or `GET /repos/OWNER/REPO` with the caller's token.
  - It refuses when that id is linked as a website by **any** business. It fails closed when the lookup does not return a numeric id.
- Pull `merge`, `merge-async` and `update-branch` read the pull first, by name or by number. They refuse when the head or base repo is a website, or when the pull cannot be read.
- Every GraphQL mutation through `github_run` is refused. Queries still run. The operation type is parsed, and an unparseable document counts as a mutation.
- Repo access is checked before the website refusal, so another business never learns that a repo is someone's website.
- The guard runs before the approval and again right before the call.
- Server instruction 9 tells the AI that website edits, even when asked as a PR, go through the site tools. The instructions stay under 2,048 characters (2,039).
- Decision D1067. It was renumbered from D1058, which main already used.

## How to test

- `packages/core`: `npx vitest run test/github-site-guard.test.ts` (10 pass)
- `apps/app`: `npx vitest run test/github/github.test.ts test/connector/start.test.ts` (65 and 12 pass)

## Review

Codex (gpt-6-astra, high) ran three review rounds:
- Round 1 found 3 bypasses: another business's write, a merge through another repo's pull, and a lookup that failed open.
- Round 2 found 4 more: a disconnected business plus a renamed repo or GraphQL, numeric pull paths, a refusal that leaked website status, and a rate-limit reset exposed in strict mode.
- Round 3 confirmed no further findings.

## Follow-ups (THECMO-228)

- Pinning the 4 site tools so Claude always sees them. That is a product decision (D230, D720).
- The same guard for `cloudflare.run` on linked sites.
- The Composio GitHub toolkit is not covered.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/695?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
