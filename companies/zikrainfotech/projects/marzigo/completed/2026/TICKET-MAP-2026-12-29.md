<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "TICKET-MAP-2026-12-29",
  "title": "Which record, pull request and release each Marzigo ticket belongs to",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "record/ticket-map-2026-12-29",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/record-ticket-map-2026-12-29",
  "claimId": "3b2b5b2f-f91b-446d-b293-32c68183bd53",
  "startedAt": "2026-12-29T22:29:49.5564121+05:00",
  "updatedAt": "2026-12-29T22:31:08.5894029+05:00",
  "completedAt": "2026-12-29T22:31:08.5894029+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Record only, no code and no branch: Himesh asked on 2026-12-29 to bring engineering memory up to date for all tickets, and finished records are locked at the merge",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# TICKET-MAP-2026-12-29: Which record, pull request and release each Marzigo ticket belongs to

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: this shows where the work of each Marzigo ticket is recorded and which release shipped it, as of 2026-12-29.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Finished records lock at the merge. Many still say "not released" after their release went out, and the work of some tickets sits in a record with another name.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Release here means the first v0.2.N tag that contains the merge commit and has a successful release run. The runs of v0.2.96 and v0.2.97 are marked failed and v0.2.106 was cancelled, so their pull requests count from the next good tag.
- Only the pull requests by Himesh are counted in the release lists.
- This list wins over a "not released" line in an older record.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Confirmed links, named in the pull request, the record or the ticket text: THECMO-197 = ONBOARDING-AUDIT (PRs 633, 634). THECMO-203 = ONBOARDING-AUDIT (PR 635). THECMO-209 = SKILLS-O11-SEO-ADAPT (PR 655). THECMO-255 = WWW-HERO-DEMO-FIXES (PR 754). THECMO-258 = MEDIA-HAPPYWAN, VIDEO-REAPI-FACE, TOKEN-IMAGE-PRICING (PRs 757, 758, 759).
- Confirmed links, continued: THECMO-290 = CHATGPT-ADS-UTM, CHATGPT-ADS-BUDGET-CHAT, CHATGPT-ADS-BEFORE-AFTER (PRs 793, 794, 798). THECMO-292 = MUSE-VIDEO-2, MUSE-IMAGE-2 (PRs 811, 813). THECMO-325 = MAGIC-LINK-SIGN-IN (PR 835). THECMO-344 = AUDIT-BOT-CHECK (PR 878). THECMO-345 = THECMO-299-WP-READ (PR 877).
- Same title or same scope and same day: THECMO-234 = SEO-BACKLINK-LABELS and SEO-BACKLINK-LOST-FLAG (PRs 706, 710). THECMO-240 = SEO-AUDIT-BLOCKED (PR 707).
- Likely only, judged by title and date because the ticket has no text: THECMO-194 = SKILL-MAP-PAGE (PR 629). THECMO-241 = WWW-CALM-PUBLIC-PAGES (PR 742). THECMO-251 and THECMO-252 = the LAUNCH records (PRs 715 to 719, 734 to 739). THECMO-253 = CRAWLER-SIGNING (PR 721). THECMO-254 = the INFRA records (PRs 722 to 731, 733).
- No record or pull request found that names them: THECMO-193, THECMO-198, THECMO-217, THECMO-249, THECMO-302. PR 635 says THECMO-198 is not in it.
- No code in the ticket, so no record: THECMO-178, 221, 222, 293, 306, 321, 346, 348. THECMO-372 is review work and lives in the review log.
- No branch, pull request or record yet on 2026-12-29: THECMO-355, 360, 361, 362, 365, 367, 368, 369. THECMO-380 is parked in goals.json.
- PR 687 is part 3 of THECMO-219 and was missing from its record.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- On 2026-12-29 the pull request state in every Marzigo record matched GitHub (no difference in 270 records with a pull request).
- Releases come from git ancestry of the merge commits and the release workflow runs. The live site itself was not opened.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:29:49.5564121+05:00 — Task claimed.
- 2026-12-29T22:29:51.5517255+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T22:30:47.9155599+05:00 — Released, older: v0.2.75 to v0.2.83 hold PRs 556 to 644 (PR 559 merged into another branch and reached main in PR 591). v0.2.85 to v0.2.95 hold PRs 647 to 713. v0.2.98 holds PRs 714 to 766.
- 2026-12-29T22:30:49.7097469+05:00 — Released, newer: v0.2.99 holds PRs 769 to 775. v0.2.100 holds PRs 780 to 809. v0.2.101 holds PRs 811 and 812. v0.2.102 holds PRs 813 to 816. v0.2.103 holds PRs 818 to 829. v0.2.105 holds PRs 833 to 864 except 843. v0.2.107 holds PRs 843 and 866 to 882. v0.2.108 holds PRs 885 to 896 by Himesh.
- 2026-12-29T22:30:51.2763332+05:00 — Merged after v0.2.108 and not released, ads and automations: THECMO-373 (900), THECMO-373-LAUNCH-EDIT (901), THECMO-373-DATES-BULK (903), THECMO-374 (899), THECMO-374-RULE-ALERTS (902), THECMO-374-AD-ALERTS (906), THECMO-374-PAGE (908), THECMO-358 (915), THECMO-353 (914), AD-TAGS-OTHER-BROWSER (916).
- 2026-12-29T22:30:52.5633583+05:00 — Merged after v0.2.108 and not released, the rest: APPROVAL-PREVIEW-PEOPLE (897), ENDED-JOB-ARGUMENTS (898), THECMO-375 (904), THECMO-375-PART-2 (907), THECMO-375-PART-3 (910), THECMO-376 (905), THECMO-363 (909), SETUP-DONE-SECOND-BUSINESS (911), API-KEY-LOOKUP-ERRORS (912), THECMO-359 (913), STAGING-CONNECT-LINK-CHECKS (917).
- 2026-12-29T22:30:53.9251736+05:00 — Still in progress in their own sessions: THECMO-354, THECMO-364, THECMO-366 (draft PR 919), THECMO-379 (draft PR 918).
- 2026-12-29T22:31:08.5894029+05:00 — Task closed as completed: Record only: the ticket map is complete as of 2026-12-29
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
