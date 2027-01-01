<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR-950-FEEDBACK",
  "title": "Fix review findings on PR 950, email pictures in Plunk",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/plunk-email-images",
  "worktree": "/home/hems/Projects/marzigo/.tmp/scratch/review-950",
  "claimId": "6442efeb-b3a2-4421-9752-2f2d9b565daf",
  "startedAt": "2027-01-01T17:26:17.9856302+05:00",
  "updatedAt": "2027-01-01T12:44:43Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Himesh asked on 2027-01-01 to fix the review findings on PR 950 and merge it. The listed tasks are other email or migration work.",
  "changeRequest": {
    "provider": "github",
    "id": "950",
    "url": "https://github.com/marzigo/marzigo/pull/950",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/plunk-email-images",
    "title": "Host email pictures in the business's Plunk project",
    "updatedAt": "2027-01-01T12:44:43Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# PR-950-FEEDBACK: Fix review findings on PR 950, email pictures in Plunk

## Summary
<!-- engineering-memory:summary:start -->
Pictures in emails made with Marzigo load in Gmail, emails with brand fonts still send, and moving an email can no longer send it by accident.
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
- 2027-01-01T17:26:17.9856302+05:00 — Task claimed.
- 2027-01-01T17:26:19.2215576+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:26:34.0266476+05:00 — Task rebound: Work happens in the review worktree already on this branch
- 2027-01-01T17:27:31.9518230+05:00 — Himesh asked on 2027-01-01 to fix the review findings on Sami's PR 950 and merge it when green. A review by Claude Opus found them; the Codex review failed on its usage limit.,Fixed: fonts, SVG backgrounds and videos no longer block an email; an email moves only to a time at least 1 minute ahead; attachment reads are refused; read-only checks are logged as reads; share links with an end date count as broken.,Kept as Sami chose in D1508: a draft save copies its pictures to a public address with no yes. Plunk cannot delete a copy, so the data-requests runbook now has the manual step.,Owed before release: one real upload opened in Gmail, and a count of scheduled emails that hold Marzigo pictures.
- 2027-01-01T17:29:16.7608992+05:00 — A second review (Claude Sonnet) found two real issues in the fix, a slow pattern and unknown picture data going out broken, plus one edge case with a video tag's background. All three are fixed and pushed; CI is running.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Pictures in emails designed with Marzigo did not load in Gmail. The email linked to Marzigo share pages, which are web pages, or carried the picture inside the HTML, which Gmail drops.

- Marzigo now copies each picture to the business's own Plunk project (`POST /uploads/image`, with the key already connected) and the email links there. This covers campaign drafts, single emails, automation emails, and campaign or template bodies in `email_plunk_call`.
- Copies are made after the yes, or on a draft save. Each picture is uploaded once per project (`plunk_picture`, migration 0120). The yes covers the exact pictures.
- A test or send of a draft with a picture that cannot load is refused. Saving the draft again by its id repairs it.
- `email_plunk_call` also reaches single emails (read, cancel, move), sending health, repeat bounces, address checks and contact lookup.
- Fonts, SVG backgrounds and videos on other addresses stay as they are, so those emails still send. A Library video is refused, with what to do instead.
- Moving an email needs a time at least 1 minute ahead, checked again right before the call. Plunk sends at once when the time has passed.
- An older draft whose share link has an end date is stopped too, and repaired the same way.

Decision: D1508.

## How to test
- `cd apps/app && pnpm exec vitest run test/email`
- Before the review fixes, lint, typecheck, the contract check and the test suites were run locally. Everything passed except one web test, `where-you-use.test.tsx`. This branch does not touch `apps/web`. See "Follow-ups". The review fixes are checked by CI on this pull request.

## Not tested yet
- No real upload to Plunk. If file storage is off on our Plunk server, saving a draft with a picture fails. The tests use a fake built from Plunk's source code. This needs a staging check, with one email to our own inbox, before release.

## Good to know
- A picture is copied to a public address with a random name when a draft is saved, with no yes. Plunk has no way to delete a copy, so `docs/runbooks/data-requests.md` says how to remove them by hand.

## Before release
- A campaign approved and scheduled before this release is submitted as it is, so share link pictures in it stay broken. List the waiting campaigns first.
- A single email scheduled before this release that has Marzigo pictures is refused on its day and must be scheduled again. Emails with no pictures are not affected.

## Follow-ups
- File attachments on `email_send`: Plunk takes them, Marzigo does not offer them yet.
- `where-you-use.test.tsx` expects a date that depends on the computer's time zone.

## Plan updates
- `email.send` and `email.campaign_draft`: the `html` argument has a new description that says how to show a Library picture.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801329940&installation_model_id=444514&pr_number=950&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F950&variant=prove_it_works&signature=00f95873c22eb38b6d0f340dbd921628021cde4938e84fd5845b5c8230a80dc4"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/950?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
