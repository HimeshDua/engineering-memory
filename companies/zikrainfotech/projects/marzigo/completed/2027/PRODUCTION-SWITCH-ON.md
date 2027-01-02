<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PRODUCTION-SWITCH-ON",
  "title": "Turn on video templates and Midjourney in production",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/production-switch-on",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/production-switch-on",
  "claimId": "38872287-5fb9-4e7a-a32d-f5ec74cf5bf8",
  "startedAt": "2027-01-01T21:52:30.8624825+05:00",
  "updatedAt": "2027-01-02T04:53:27Z",
  "completedAt": "2027-01-02T04:53:27Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only flips the production switches of finished, merged work (THECMO-383, THECMO-389); PRs 976, 980 and 981 touch other switches",
  "changeRequest": {
    "provider": "github",
    "id": "987",
    "url": "https://github.com/marzigo/marzigo/pull/987",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "chore/production-switch-on",
    "title": "THECMO-383: Show the Templates pages in production",
    "updatedAt": "2027-01-02T04:53:30Z",
    "mergedAt": "2027-01-02T04:53:27Z",
    "closedAt": "2027-01-02T04:53:27Z"
  }
}
engineering-memory:metadata:end -->

# PRODUCTION-SWITCH-ON: Turn on video templates and Midjourney in production

## Summary
<!-- engineering-memory:summary:start -->
The Templates pages open on marzigo.com: anyone can pick a video style and copy one line into an AI app that can edit files.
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
- 2027-01-01T21:52:30.8624825+05:00 — Task claimed.
- 2027-01-01T21:52:32.1243900+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T21:56:52.7385046+05:00 — Branch chore/production-switch-on has two local commits (D1538, D1539), not pushed; one independent review done and its four findings fixed; no tests run, CI runs them
- 2027-01-01T21:59:58.6539950+05:00 — Midjourney left this branch for its own pull request (D1540, task THECMO-389-PROD); D1539 released; the branch now holds only the Templates pages, still not pushed
- 2027-01-02T09:54:48.8514505+05:00 — The independent review found a Works with row that named web chats which may not finish a video; the page now names the apps that can
- 2027-01-02T04:53:27Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Templates pages open in production: the website's `/templates`, each template's own page, the app's Templates page, the menus, the sitemap and `llms.txt`. One switch does it, `TEMPLATES_OPEN` (D1538). Until now only staging and Previews showed them.

The pages now say what a customer really gets:

- a new video in the style of the sample, made by their own AI, with their words and new pictures, voice and music
- the kind of AI app that can finish it: one that can edit files on the computer, such as Claude Code or Codex. A chat app on the web may stop at the separate scenes.

Still off in production: the two tools that draw a template on our server (`video.templates`, `video.template_make`, D1550).

## How to test

1. Open `/templates` on the Preview. All eight videos play, and the menu names Templates.
2. Open one template. "Make it in" names the apps.
3. After the release, open `https://marzigo.com/templates`. It answers 404 today.

`apps/app/test/site-pages.test.ts` checks the menus, the sitemap and the `noindex` tag against the switch. No checks ran on my computer; they run here.

## Screenshots

The pages look the same as on staging today: https://staging.marzigo.com/templates. Only the words above are new.

## Follow-ups

- Drawing a template in production needs `cmo-render` there first. Its deploy is refused with "No access to the specified resource".

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/987?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
