<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-372-OPENAI-SCRIPT",
  "title": "Landing page loads no OpenAI script in Europe",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-372-openai-script-europe",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-372-openai-europe",
  "claimId": "559b2dbf-e91e-40f4-9fa0-23f8cb235db7",
  "startedAt": "2027-01-01T16:06:49.7818251+05:00",
  "updatedAt": "2027-01-01T11:09:48Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up named by D1417 (PR 891, merged): that one fixed the server events, this one stops the landing page script",
  "changeRequest": {
    "provider": "github",
    "id": "961",
    "url": "https://github.com/marzigo/marzigo/pull/961",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-372-openai-script-europe",
    "title": "THECMO-372: Load no OpenAI script on the landing page in Europe",
    "updatedAt": "2027-01-01T11:09:48Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-372-OPENAI-SCRIPT: Landing page loads no OpenAI script in Europe

## Summary
<!-- engineering-memory:summary:start -->
Visitors in Europe no longer load OpenAI's tracking script on marzigo.com, so their browser does not contact OpenAI. Draft PR 961, not merged.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The landing page's inline script added OpenAI's file first and only then switched consent off for a European time zone.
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
- 2027-01-01T16:06:49.7818251+05:00 — Task claimed.
- 2027-01-01T16:06:51.8794055+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T16:10:11.1498687+05:00 — Himesh said yes to the fix on 2027-01-01; it is the last open point of ticket THECMO-372,Codex reviewed it: two small findings, both fixed. Only a syntax check ran locally,Draft PR 961 opened; next: green checks, merge on Himesh's yes, then move THECMO-372 to Done
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A visitor in Europe no longer loads OpenAI's tracking script on marzigo.com. Before, tracking was switched off for them, but the script still loaded, so their browser still contacted OpenAI. Meta's script already skips Europe the same way. Decision: D1518.

- "Europe" means the browser's time zone, with the same list as before. The page cannot know the country.
- Nothing changes for visitors outside Europe: same script, same events, same order.
- A new test runs the page's own script for both cases.

This is the last open point of THECMO-372.

## How to test

The script is only in the production build, so staging and the Preview do not have it. After the release:

1. Set the computer's time zone to Berlin and open marzigo.com. The network list shows nothing from `openai.com`.
2. Set it back to a zone outside Europe and reload. `oaiq.min.js` loads.

Codex reviewed the change and found two small problems, both fixed. A syntax check of the script passed. No tests ran on the laptop; CI runs them.

No release note: nobody sees a difference on the page.

## Screenshots

Not needed: the page looks the same.

## Follow-ups

None.

## Spec questions

The Privacy text says that in Europe OpenAI's pixel "sets no cookies and sends no measurement events". That stays true, so it is unchanged. Should it now say that the pixel does not load at all there, as it does for Meta?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+browser+with+no+time+zone+still+loads+the+pixel&expires=1801393788&installation_model_id=444514&pr_number=961&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F961&variant=claim&signature=a7fbf2d7de56463eb69957dcf297d295464d49251c67fe915183540e7194ead9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgYnJvd3NlciB3aXRoIG5vIHRpbWUgem9uZSBzdGlsbCBsb2FkcyB0aGUgcGl4ZWwiLCJubyB0aW1lIHpvbmUiXQ.8b673a904ed934a61b15f1e3ef891cae/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgYnJvd3NlciB3aXRoIG5vIHRpbWUgem9uZSBzdGlsbCBsb2FkcyB0aGUgcGl4ZWwiLCJubyB0aW1lIHpvbmUiXQ.8b673a904ed934a61b15f1e3ef891cae/light.svg"><img alt="Prove that a browser with no time zone still loads the pixel" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgYnJvd3NlciB3aXRoIG5vIHRpbWUgem9uZSBzdGlsbCBsb2FkcyB0aGUgcGl4ZWwiLCJubyB0aW1lIHpvbmUiXQ.8b673a904ed934a61b15f1e3ef891cae/dark.svg" width="405" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/961?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
