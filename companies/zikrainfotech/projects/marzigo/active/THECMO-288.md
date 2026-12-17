<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-288",
  "title": "Resolve Marketing Team's Feedback - Thursday",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-288-marketing-feedback",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-288",
  "claimId": "71e9fc4a-2046-4249-b3c9-53f315f07e6d",
  "startedAt": "2026-12-17T17:38:39.8639316+05:00",
  "updatedAt": "2026-12-17T17:40:16.0544776+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 781 is THECMO-273 setup flow and THECMO-231 is the OpenRouter budget; this is the SustainMD blog publish feedback from the marketing team",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-288: Resolve Marketing Team's Feedback - Thursday

## Summary
<!-- engineering-memory:summary:start -->
Traced the SustainMD 'cannot schedule blogs' report: it came from the old linked repository; after the team picked the right one, all 6 posts were published and the Dec 17 post is live.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marketing team (SustainMD) shared a Marzigo reply saying it cannot schedule 6 blogs: the linked repository is older than the live site, and the site has no publish-later option.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
On 2026-11-19 the business linked Zikra-Infotech-LLC/sustainmd (last change Sep 13, no host builds it). The live sustainmd.net builds from Zikra-Infotech-LLC/sustain_MD on Workers Builds, which has a scheduled-publish.yml GitHub Action. The screenshot reply was written at 2026-12-16 15:26 UTC from the old repository.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No code change needed for the report itself: the team re-picked sustain_MD at 2026-12-16 16:28 UTC and the flow then worked.
- Treat the old-repo case as a product gap (Marzigo kept a repo no host builds as the website for 4 weeks), not a SustainMD-only fix.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Production org Sustain MD: site rows for sustainmd (host unknown) and sustain_MD (workers_builds); site_change PRs 28 to 33 merged, state still publishing; PR 27 (combined 6-post draft) still open and ready.
- packages/core/src/site/service.ts: publishing moves to published only on a later site_status read; future-dated posts will read as not seen live.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read-only production D1: github_link, github_repo_pick, github_pick_event, site, site_change, and usage call_record for Dec 16 to 17.
- curl sustainmd.net: /metabolic-syndrome-diet/ 200 and in rss.xml; /prediabetes-diet-plan/ 404 as expected before Dec 20.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T17:38:39.8639316+05:00 — Task claimed.
- 2026-12-17T17:38:40.6204091+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T17:39:46.1673461+05:00 — Investigation done; owner decision pending on closing PR 27 and on product follow-ups.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
