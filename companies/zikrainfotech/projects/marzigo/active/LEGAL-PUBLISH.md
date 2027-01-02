<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LEGAL-PUBLISH",
  "title": "Publish the new Terms and Privacy pages",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/publish-legal-pages",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/legal-publish",
  "claimId": "63b17424-fc45-44d8-83fb-e3654da11d23",
  "startedAt": "2027-01-02T02:00:26.1684425+05:00",
  "updatedAt": "2027-01-02T09:54:44.6699118+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Reverts the one commit of TURN-ON-MESSAGES that held the new text back",
  "changeRequest": {
    "provider": "github",
    "id": "990",
    "url": "https://github.com/marzigo/marzigo/pull/990",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "docs/publish-legal-pages",
    "title": "Publish the new Terms and Privacy pages on 7 January",
    "updatedAt": "2027-01-01T21:02:21Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LEGAL-PUBLISH: Publish the new Terms and Privacy pages

## Summary
<!-- engineering-memory:summary:start -->
Ready to publish: the new Terms and Privacy pages, dated 7 January 2027. Waits for the email to users.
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
- 2027-01-02T02:00:26.1684425+05:00 — Task claimed.
- 2027-01-02T02:00:28.9618752+05:00 — Unplanned: not tied to a project goal
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Before the merge

1. Send the email to users. Both pages promise an email before a change that matters takes effect, and it has not gone out yet.
2. Release it on 7 January 2027, the date on the pages and in the email. A release publishes whatever is on `main`, so merge it just before that release.

## What changed

The new Terms and Privacy text goes back on the two pages (D1556). It was written and reviewed for D1531, then taken off `main` in one commit so that v0.2.112 could go out without it (D1549). This reverts that commit and sets the date. No sentence is new.

## How to test

Open `/privacy` and `/terms` on the Preview. Both show 7 January 2027 and `support@marzigo.com`.

Types and tests run here.

## Follow-ups

- The voice cloning pull request also changes the privacy page. The second one to merge has a small conflict on the date line, and the email should name voice recordings if that one goes live on the same day.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801429341&installation_model_id=444514&pr_number=990&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F990&variant=prove_it_works&signature=93655906d1859f60bbc388aa1b9bbdad370bb58459b9272a922a8b8bc5532750"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/990?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
