<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "TICKET-MAP-2027-01-01",
  "title": "Changes to the ticket map for the week of 28 December 2026 to 1 January 2027",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "record/ticket-map-2027-01-01",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/record-ticket-map-2027-01-01",
  "claimId": "c06395cf-1dee-42b5-afef-e61ca1edb1be",
  "startedAt": "2027-01-01T21:32:56.3872196+05:00",
  "updatedAt": "2027-01-01T21:33:22.9199690+05:00",
  "completedAt": "2027-01-01T21:33:22.9199690+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Record only, no code and no branch: Himesh asked on 2027-01-01 to bring engineering memory up to date for the week and to prepare the weekly demo.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# TICKET-MAP-2027-01-01: Changes to the ticket map for the week of 28 December 2026 to 1 January 2027

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: this shows which release holds each Marzigo pull request merged since the last weekly demo, who asked for the work, and what stays switched off, as of 2027-01-01.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The weekly demo needs one place that says what merged this week, who asked for it, which release holds it, and what is still off. TICKET-MAP-2026-12-31 stops at pull request 948.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not a fault: 29 more pull requests merged on 2027-01-01, after the last map was closed.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Read this together with the ticket maps of 2026-12-29 and 2026-12-31. Where they differ, this record wins.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Merged since v0.2.107 (the last weekly demo): 94 pull requests. 81 by Himesh, 8 by Maryam, 5 by Sami. Himesh reviewed 13 pull requests by Maryam and Sami in the same time.
- Live in v0.2.108 since 2026-12-28: PRs 885 to 892, 894, 895 and 896. PR 893 came in with 894.
- Live in v0.2.109 since 2026-12-31: PRs 897 to 908 and 910.
- Merged and not released at 21:30 on 2027-01-01: PRs 870, 883, 884, 909, 911 to 948, 950 to 975 and 977. PR 949 is the one left out of that range: it is an open draft.
- Asked by Sadia: website redirects and an undo (THECMO-375). Reported by Zain: videos on shared pages (THECMO-386). Asked by Ansar: auto top-up rules (PRs 938 and 940), the ad behind each new owner (THECMO-353), Midjourney (THECMO-389).
- Asked by Sami: the product fixes THECMO-358 to 369 (368 is not started), files in forms and storage (THECMO-357), ad rules on the Automations page (THECMO-374), comment answers (PRs 948 and 962, and the plan behind 964 to 969 and 975), video templates (THECMO-383), the Support page (THECMO-390).
- Stays off in production after the next release, by a switch: video templates, ad accounts opened by Marzigo, Midjourney, review requests, the Monday report, a public reply after a private message, the quiet chat follow-up, the who waits email, asking for lost events again, voice cloning, joining clips.
- Open on 2027-01-01: PR 949 (ad budget race, draft), PR 976 (welcome email by Maryam), PR 978 (Terms and Privacy, draft), PR 979 (change a Midjourney picture, draft). In progress with no pull request: DM-BUTTON and RULE-WORDS. On hold by the owner: THECMO-387.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- On 2027-01-01 the release lists were read from the git history between v0.2.107, v0.2.108, v0.2.109 and origin/main, the pull requests were read on GitHub, and the switches were read from the catalog and the production settings on origin/main. The live site was not opened. Project OS was not read.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T21:32:56.3872196+05:00 — Task claimed.
- 2027-01-01T21:32:58.1723635+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T21:33:22.9199690+05:00 — Task closed as completed: Record only: the ticket map is complete as of 2027-01-01
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
