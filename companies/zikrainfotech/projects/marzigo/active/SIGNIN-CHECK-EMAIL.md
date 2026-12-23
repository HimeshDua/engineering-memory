<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SIGNIN-CHECK-EMAIL",
  "title": "Clearer Check your email page",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-329-check-email",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-329-accordion",
  "claimId": "eff676bc-26c8-4315-b0d2-fd5f7ac45426",
  "startedAt": "2026-12-23T21:05:52.2140918+05:00",
  "updatedAt": "2026-12-23T16:39:06Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up Himesh asked for on 2026-12-23: only the Check your email step of sign-in; PRs 852 and 854 are merged and finished",
  "changeRequest": {
    "provider": "github",
    "id": "857",
    "url": "https://github.com/marzigo/marzigo/pull/857",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-329-check-email",
    "title": "SIGNIN-CHECK-EMAIL: Open the inbox from the Check your email step",
    "updatedAt": "2026-12-23T16:39:06Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SIGNIN-CHECK-EMAIL: Clearer Check your email page

## Summary
<!-- engineering-memory:summary:start -->
After asking for a sign-in link, people can open Gmail or Outlook with one click, on a shorter page with a Change button for the address.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Check your email step had three lines of text and only buttons for when something went wrong; nothing led to the inbox.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1390: Gmail and Outlook addresses get their one button, other domains get both, shared mail such as Yahoo and iCloud gets none.
- Inbox links are a fixed list; the typed address never goes in a link.
- Himesh approved the design from the artifact on 2026-12-23, asked for a new PR, and asked to get it merge ready with all checks green. He merges.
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
- Lint and typecheck passed; accessibility scan passed in light and dark, phone and computer, with sample data.
- One independent review: three findings, all fixed.
- Unit and e2e tests left to CI.
- On 944afcbbd every CI check that ran passed: typecheck, lint, unit tests, build, Preview, MCP Inspector and e2e (27 passed, 1 skipped). Ready for Himesh to merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T21:05:52.2140918+05:00 — Task claimed.
- 2026-12-23T21:05:53.8702150+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T21:14:44.2030061+05:00 — Task rebound: Built on feat/thecmo-329-check-email in the reused worktree
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

The "Check your email" step of sign-in now helps the person get to the email.

- **Open Gmail and Open Outlook:** each opens the inbox in a new tab, so the waiting tab still lands the person once they are signed in.
- **Less text:** one short line replaces three.
- **The address has its own row:** it says the link works for 10 minutes, and has a Change button.
- **Lost email help is last:** check spam, or send a new link.
- **Titles on the account pages** no longer show a focus box after a step changes. Focus still moves there for screen readers.

Before and after, with sample data: https://claude.ai/artifact/6xFQVV3GVp7nuEPSmfmFuu (open "Check your email" under "Sign up")

## Why

The old page had two buttons, and both were for when something went wrong. Nothing led to the inbox. Himesh asked for a better page and approved this design. Decision: D1390.

## Which inbox buttons show

| Address | Buttons |
|---|---|
| Gmail | Open Gmail |
| Outlook, Hotmail, Live, MSN, country forms too | Open Outlook (personal) |
| Yahoo, iCloud, AOL, Proton and other shared mail | None |
| Any other address | Both, because the domain does not say who runs its mail |

The links are a fixed list in `apps/web/src/lib/inbox-links.ts`. The typed address never becomes part of one.

## How to test

1. Open `/app/sign-in`, enter a work email and ask for a link. Both inbox buttons show.
2. Try a Gmail, a Hotmail and a Yahoo address. The buttons match the table.
3. Click Change. The address is still in the field.
4. Click Send a new link. A second email arrives.
5. Repeat at 375 px, in light and dark.

## Checks

- Lint and typecheck passed.
- Accessibility scan passed in light and dark, phone and computer, with sample data.
- One independent review. Its three findings are fixed.
- Unit and e2e tests run in CI. They were not run locally.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800634469&installation_model_id=444514&pr_number=857&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F857&variant=show_it_working&signature=b668178b525f9f15aeeb5c93cb41bc2595b7f825ed05510e67061b82954f2eba"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/857?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
