<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-353-PARTS",
  "title": "After-merge results of THECMO-353, 358, 359 and the ad tag fix",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-353-parts-record",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-353-parts-record",
  "claimId": "ed1566b6-054c-40f6-8c49-52eeeb7fbad3",
  "startedAt": "2026-12-29T21:36:21.2794328+05:00",
  "updatedAt": "2026-12-29T21:37:20.8804810+05:00",
  "completedAt": "2026-12-29T21:37:20.8804810+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Record only, no code: keeps the results that arrived after THECMO-353, THECMO-358, THECMO-359 and AD-TAGS-OTHER-BROWSER merged and their records locked",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-353-PARTS: After-merge results of THECMO-353, 358, 359 and the ad tag fix

## Summary
<!-- engineering-memory:summary:start -->
Four related changes are merged and on staging, not released: the ad behind each sign-up on the Team dashboard, ad names kept across browsers, a true Launched for LinkedIn ads, and a failed post email that says where the post did go out.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The records of THECMO-353, THECMO-358 and THECMO-359 locked at the merge, before the last test result and the list of checks owed before the release were known.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- THECMO-358, still for Himesh or Sami: the merged code returns an error when LinkedIn refuses the ad set or the ad, where the ticket asked for not_confirmed. The other answer would make the confirm page say Done. It ran once.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. AD-TAGS-OTHER-BROWSER (PR 916, D1445): its record lists no fix. The server keeps the cleaned ad tags with the sign-in link for 10 minutes and gives them back once, to a new account only.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- No new code. Parents: THECMO-353 (PR 914), THECMO-358 (PR 915), THECMO-359 (PR 913), AD-TAGS-OTHER-BROWSER (PR 916).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- THECMO-353: tests/admin/team-dashboard.e2e.ts passed 10 of 10 once on the laptop at 69ebfc691, at 375 px and desktop, light and dark, with axe. This replaces the line that says nobody has seen the table in a browser.,Main CI and the staging deploy passed for PRs 913, 914, 915 and 916 on 2026-12-29. The latest release is still v0.2.108, so none of them is live.,Not run: the real sign-up test from a tagged link (meta-ad-source.e2e.ts) skips on the Preview.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T21:36:21.2794328+05:00 — Task claimed.
- 2026-12-29T21:36:22.1892713+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T21:36:45.0497851+05:00 — Owed before the release: one real LinkedIn launch by a person, with a check in LinkedIn that the campaign, ad set and ad are all on.,Owed before the release: the before screenshot of the live Team dashboard.,Owed before or in the same release as PR 916: the Privacy page sentence about keeping ad tags for up to 10 minutes. It is point 3 of the comment on PR 883.,Release PR 914 and PR 916 before the first ad, planned for Friday 8 January 2027. Eman still needs the ad link guide and has to send the list of ads.,Owed after the release: the after screenshots of the Team dashboard and of the first real failed post email. Staging gets no Zernio events.
- 2026-12-29T21:37:20.8804810+05:00 — Task closed as completed: Record only: the parent changes are merged and their late results are saved here
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
