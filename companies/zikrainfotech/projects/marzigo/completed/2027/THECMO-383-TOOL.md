<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-383-TOOL",
  "title": "Video template tool on staging",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-383-template-tool",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-383-tool",
  "claimId": "314c5776-80bc-4dcb-a37c-44eb14a0d2e5",
  "startedAt": "2027-01-02T00:00:20.3875932+05:00",
  "updatedAt": "2027-01-01T20:41:46Z",
  "completedAt": "2027-01-01T20:41:46Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part 3 of the same plan: the catalog tool, price and job. Part 2 (THECMO-383-SERVER, PR 983) is merged and finished",
  "changeRequest": {
    "provider": "github",
    "id": "986",
    "url": "https://github.com/marzigo/marzigo/pull/986",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-383-template-tool",
    "title": "THECMO-383: An AI app can ask for a video from a template (staging only)",
    "updatedAt": "2027-01-01T20:41:49Z",
    "mergedAt": "2027-01-01T20:41:46Z",
    "closedAt": "2027-01-01T20:41:46Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-383-TOOL: Video template tool on staging

## Summary
<!-- engineering-memory:summary:start -->
On staging, an AI app can ask Marzigo for a finished video from one of eight templates: it shows the price, asks for a yes, and saves the video in the Library. Customers see no change.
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
- 2027-01-02T00:00:20.3875932+05:00 — Task claimed.
- 2027-01-02T00:00:27.0919528+05:00 — Unplanned: not tied to a project goal
- 2027-01-02T01:52:13.1252794+05:00 — PR 986 merged as 0f243f985 and deployed to staging; both release_flag rows are on for staging only.,First real template video from Claude on staging: 94-days-ago for Juniper Street Bakery, 17 s, 1080 by 1920, -14.1 LUFS, made in 43 s, charged $0.0076 from a real voice cost of $0.0075.
- 2027-01-01T20:41:46Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

An AI app can ask for a finished video made from one of our templates, on staging only.

- `video.templates` reads the templates and the places to fill. It is free.
- `video.template_make` checks the words, shows the price and asks for a yes before every charge. It records only the voice lines this business never recorded, draws the video on `cmo-render` and saves it in the Library.
- The same words return the same video for free. A failed video costs nothing.
- Core migration 0128 adds two tables, `template_take` and `template_video`. It changes nothing that exists.

Both tools are coming soon, so customers see no change. Opening them for customers still needs the owner's yes (D865). Production has no render server yet, and this adds no link to it. No new var or secret.

Decision: D1550. No release note: nothing visible changed.

## How to test

- The unit and contract tests cover the words check, the price, two calls at once, and failures that must cost nothing.
- After the merge, on staging: turn on the two `release_flag` rows and make one video from Claude.

Not proven yet: a real voice line and a real video asked for from an AI app.

## Follow-ups

- One real video from Claude on staging.
- A skill that picks the template and writes the words.
- Changing a template's colors.
- The owner's answer on D865 before customers get it.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/986?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
