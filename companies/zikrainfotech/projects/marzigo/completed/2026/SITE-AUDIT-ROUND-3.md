<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-AUDIT-ROUND-3",
  "title": "Site audit round 3 staging fixes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-audit-round-3",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/site-audit-access",
  "claimId": "fc316da7-55d3-4ce5-8ef6-305daa99c91d",
  "startedAt": "2026-12-14T21:28:27.9727101+05:00",
  "updatedAt": "2026-12-14T16:56:56Z",
  "completedAt": "2026-12-14T16:56:56Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs touch no site-audit code; this changes packages/core/src/site-audit only",
  "changeRequest": {
    "provider": "github",
    "id": "745",
    "url": "https://github.com/marzigo/marzigo/pull/745",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-audit-round-3",
    "title": "Site audit: fix round 3 staging results (D1162)",
    "updatedAt": "2026-12-14T16:56:59Z",
    "mergedAt": "2026-12-14T16:56:56Z",
    "closedAt": "2026-12-14T16:56:56Z"
  }
}
engineering-memory:metadata:end -->

# SITE-AUDIT-ROUND-3: Site audit round 3 staging fixes

## Summary
<!-- engineering-memory:summary:start -->
Site audit change reports stop calling links new that the last audit found but did not check, and stop calling a page fixed when the audit no longer lands on it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Round 3 of the 21-site staging loop: all round 2 fixes held; cloudflare and amazon listed links as new issues that the last audit skipped for budget; craigslist listed the Denver page's issues as fixed after landing in Dallas.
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
1. 1. print keeps hashes of links checked and links found and skipped (at most 5,000),2. a link issue is new only when the last audit checked the link, read it, or did not have it,3. a page counts as read by the address asked and where it landed; robots-blocked prints are not read,4. linkCandidates in urls.ts shared by checkLinks and buildPrint
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 3 new tests fail on origin/main code and pass after,core site-audit + changes 104/104, visibility-site 22/22; app seo-audit, watch, ai-visibility, first-report 98/98; jobs site-audit 10/10; core tsc clean; Biome clean
- Reviewer found 1 P2 and 3 P3; all fixed with tests in 443184e38 (no-answer and refused pages are not read; redirect landing noindex bit; cut link list count; sitemap past the kept list),After review: core site-audit + changes 107/107, visibility-site 22/22; app 98/98; jobs 10/10; core tsc clean
- CI check job passed on 443184e38; merged PR 745 with a merge commit
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T21:28:27.9727101+05:00 — Task claimed.
- 2026-12-14T21:28:28.5172202+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T21:28:42.7273319+05:00 — Task rebound: Session works in the site-audit-access worktree; the planned path was never created
- 2026-12-14T16:56:56Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Round 3 of the staging audit loop. 21 real sites were audited on staging, and every finding was checked with curl as the crawler and as Chrome. All round 2 fixes (D1161) held. This PR fixes the 2 false results round 3 found, both in "changes since the last audit" (D1162).

- **No "new" for a link the last audit skipped.** cloudflare.com listed 10 redirects as new issues. Both audits checked 127 of its links, but the link check budget took a different slice each time. amazon.com listed one more. Each audit's print now keeps 8 character hashes of the links it checked and of the links it found and skipped (at most 5,000). A link issue is new only when the last audit checked that link, read it as a page, or did not have it at all. A link added to the site that fails is still new.
- **No "fixed" for a page the audit no longer lands on.** craigslist.org's start link landed on Dallas this time. The Denver page's issues were listed as fixed, though it was not read and still has them. A page now counts as read by the address asked and by the address it landed on, since its issues are kept by where it landed.
- **No "fixed" for a page that gave no answer.** A page that timed out, got a 52x, or turned the audit away (a 429, say) was not read, so its earlier issues are not fixed (issue 712).
- **No "fixed" for a redirect landing that now says noindex.** The print marks a redirect whose landing page says noindex.
- `linkCandidates` (urls.ts) now holds the link check's candidate list, so the check and the print read the same list.

A print made before this change has no link record, so the first audit after deploy uses the old rule for new link issues.

## How to test

- `pnpm test --filter @cmo/core` (`site-audit`, `site-audit-changes`).
- 6 new tests. Each fails on the code before its fix.
- Checks run:
  - core `site-audit` and `site-audit-changes` 107/107, `visibility-site` 22/22
  - app `seo-audit`, `watch`, `ai-visibility`, `first-report` 98/98
  - jobs `site-audit` 10/10
  - core typecheck (source and tests) and Biome on the changed files

No release note: no screen changes. Audit reports lose false results.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/745?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
