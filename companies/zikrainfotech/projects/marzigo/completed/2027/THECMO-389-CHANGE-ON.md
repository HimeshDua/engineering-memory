<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-389-CHANGE-ON",
  "title": "Turn on changing a Midjourney picture in production",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-389-change-on",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/midjourney-change-on",
  "claimId": "e90e7009-350e-4562-912c-b25ec782eeec",
  "startedAt": "2027-01-02T01:59:04.1722565+05:00",
  "updatedAt": "2027-01-02T04:53:16Z",
  "completedAt": "2027-01-02T04:53:16Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only opens the tool that THECMO-389-CHANGE built and kept hidden",
  "changeRequest": {
    "provider": "github",
    "id": "988",
    "url": "https://github.com/marzigo/marzigo/pull/988",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-389-change-on",
    "title": "THECMO-389: Turn on changing a Midjourney picture",
    "updatedAt": "2027-01-02T04:53:18Z",
    "mergedAt": "2027-01-02T04:53:16Z",
    "closedAt": "2027-01-02T04:53:16Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-389-CHANGE-ON: Turn on changing a Midjourney picture in production

## Summary
<!-- engineering-memory:summary:start -->
Owners can change a picture Midjourney made: a larger copy, new takes, a wider view or one part painted again.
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
- 2027-01-02T01:59:04.1722565+05:00 — Task claimed.
- 2027-01-02T01:59:06.0888841+05:00 — Unplanned: not tied to a project goal
- 2027-01-02T04:53:16Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`media.image_change` opens for every business (D1554). After the next release, an owner can ask their AI to change a picture Midjourney made: a larger copy, new takes, a wider view, one part painted again, a blend, or a description in words.

The tool was built and merged earlier, hidden behind `coming_soon` (D1529). This changes its catalog row to `launch`, and the generated catalog and contracts with it. No new setting is needed.

## Good to know

- It has no live run yet, on staging or in production. The tests use recorded replies from the supplier.
- A change that fails is not charged. Most changes cost $0.064.
- To close it without a deploy, add the `release_flag` row `media.image_change` with 0.

## How to test

1. On staging, ask the AI for a Midjourney picture.
2. Ask for a 4K copy of it. One larger picture arrives in the Library.
3. Ask for a change to an older picture, then for a blend followed by a 2x copy.

Checked on my computer: the contract generator and the skill check report no drift. Types and tests run here.

## Follow-ups

- The three live checks above.

## Spec questions

None. Plan update: `media.image_change` is at launch; the plan does not list this tool.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/988?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
