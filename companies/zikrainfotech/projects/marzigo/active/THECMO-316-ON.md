<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-316-ON",
  "title": "Turn on voice cloning in production",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-316-voice-on",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/voice-on",
  "claimId": "bbe1b468-9221-4917-8d58-ac2f763031f7",
  "startedAt": "2027-01-02T01:59:54.4741622+05:00",
  "updatedAt": "2027-01-02T04:47:20Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only opens the five tools that THECMO-316 built and kept hidden",
  "changeRequest": {
    "provider": "github",
    "id": "989",
    "url": "https://github.com/marzigo/marzigo/pull/989",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-316-voice-on",
    "title": "THECMO-316: Turn on voice cloning",
    "updatedAt": "2027-01-02T04:47:20Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-316-ON: Turn on voice cloning in production

## Summary
<!-- engineering-memory:summary:start -->
Ready to open: scripts read aloud in a real person's voice after that person agrees. Waits for a read of the consent text and one real recording.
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
- 2027-01-02T01:59:54.4741622+05:00 — Task claimed.
- 2027-01-02T01:59:56.3585527+05:00 — Unplanned: not tied to a project goal
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Before the merge

Both are decided by people, so this stays a draft until they are done:

1. A lawyer or the owner reads the consent text (`packages/core/src/voices/statement.ts`) and the two new passages on the privacy page. D1401 asks for this.
2. One real recording and one voiceover on staging. Nobody has heard a saved voice yet.

## What changed

Voice cloning opens for every business (D1555). A person reads a short text on their own private link to agree. After that, the business's AI can read scripts aloud in that person's voice.

- The five tools go from `coming_soon` to `launch`.
- The `marzigo-voice-clone` skill no longer says "(coming soon)", and `media.voice` names the tool for a saved voice.
- The privacy page says what we keep of a recording, who can use it, which kind of service gets it, and what a delete removes.

No new setting is needed. To close it without a deploy, add `release_flag` rows with 0 for the five tools.

## How to test

1. On staging, ask the AI to copy your voice. Open the link yourself and record.
2. Ask for a voiceover in that voice, then listen to it.
3. Ask to delete the voice, then ask for another voiceover. It is refused.

Checked on my computer: contracts show no drift, 408 of 408 skill cases pass, and 189 of 189 requests find the right skill. Types and tests run here.

## Follow-ups

- The new Terms and Privacy text is its own pull request. Both change the privacy page, so the second one to merge has a small conflict on the date line.

## Spec questions

Is the consent text enough under US state laws about voice data, such as the one in Illinois? That is for the lawyer.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801429303&installation_model_id=444514&pr_number=989&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F989&variant=show_it_working&signature=ad4c191fa08c56a48852634a171e5bfe9f5d4912269f34a10ec39d9d81bdd2c7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/989?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
