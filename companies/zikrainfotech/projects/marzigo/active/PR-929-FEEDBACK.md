<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR-929-FEEDBACK",
  "title": "Fix review feedback and the main conflict on Sami's PR 929",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "www/home-launch-video",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/pr-929",
  "claimId": "67f33a9b-1730-44bc-bbac-2c8cafc4ae35",
  "startedAt": "2027-01-01T16:19:07.1725379+05:00",
  "updatedAt": "2027-01-01T11:25:57Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Sami's own PR 929; Himesh asked on 2027-01-01 to fix its review feedback and conflict. The listed tasks are other website work.",
  "changeRequest": {
    "provider": "github",
    "id": "929",
    "url": "https://github.com/marzigo/marzigo/pull/929",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "www/home-launch-video",
    "title": "Home page: new launch video, and real photos across the website",
    "updatedAt": "2027-01-01T11:25:57Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# PR-929-FEEDBACK: Fix review feedback and the main conflict on Sami's PR 929

## Summary
<!-- engineering-memory:summary:start -->
The new website photos on Sami's home page PR now match the words beside them and show no real brands.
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
- 2027-01-01T16:19:07.1725379+05:00 — Task claimed.
- 2027-01-01T16:19:08.3172432+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T16:26:16.8442058+05:00 — Merged main into PR 929, kept main's D1461 and moved the photo decision to D1519.,Changed example words on 15 pages to match their photo, painted brand names out of two photos, put the real open-house photo in the home page poster and redrew ten sharing pictures.,Checked: site build and lint on the changed files. Typecheck, tests and e2e are left to CI. No second-model review, because this is copy and picture feedback.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- The home page plays the 38 second launch video of 2026-12-30 (Marzigo's YouTube channel) in place of the 46 second film. As before, nothing loads from YouTube until a visitor presses play.
- The poster is Zeke with a finished post, a review reply and a new lead. The old poster, the words and Zeke drawn over it, and their styles are gone.
- New words above it: "Meet your new marketing team." and "It works inside the Claude or ChatGPT you already use."
- "Made for the business you run." shows eight businesses at once with real photos and only their names, health care first. No page states a number of businesses, because Marzigo works for any business.
- All 26 business pages, the blog photos and the example photos inside pages use real photographs, and the sharing pictures are redrawn. A few example captions changed to match their new photo (a white lamp, a brick house, a short dark bob). `docs/runbooks/website-photos.md` lists each source.
- Still generated: the `before-after` picture, and the small portraits beside made-up names (on purpose, D1519).
- Decisions D1462 and D1519 (revises D1423 point 7), a progress entry and a release note.

## Changed after review
- The photo decision is now D1519. Main already uses D1461 for the Zernio account list.
- Example words match their photo: the green chair, the white, purple and dropper bottles, the noodle bowl, the team of four, the backpack and the mug email.
- Real brand names are painted out of `for/review-card` and `volunteers`. `docs/runbooks/website-photos.md` says so.
- The Instagram post on the poster shows the real `open-house` photo.
- Ten sharing pictures are redrawn, and main is merged in.

## How to test
Open the home page, scroll to the video and press play. Then open `/for` and a few business pages.

## Checks
- After the review changes: the site builds and lint passes on the changed files. Typecheck, tests and e2e run here in CI.
- Before the review changes: typecheck, lint and site tests passed. All package tests passed on the first commit. They were not run in full locally on the last commit, so the check job here is the proof.
- Landing e2e, run locally before the last merge of main: 146 of 146 pass.
- The business pages looked at in light at 1280 px and 375 px, with no sideways scroll.
- Looked at in dark at 375 px (no sideways scroll) and in light at 1280 px, and played the video.

## Follow-ups
- Find or take a real before and after photo of one room.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801234598&installation_model_id=444514&pr_number=929&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F929&variant=show_it_working&signature=3a37398c14940803c648d33910a3b8e19e91ddb055591018c1e57f50530547fa"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/929?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->




<!-- engineering-memory:change-description:end -->
