<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "APPOINTMENT-CARD-B",
  "title": "Calmer appointment card on the schedule",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/appointment-card-b",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/appointment-card-b",
  "claimId": "7e44a35f-ac49-4fa3-81b8-7abf45b047c5",
  "startedAt": "2026-11-26T19:47:37.5930198+05:00",
  "updatedAt": "2026-12-29T22:26:15.5193597+05:00",
  "completedAt": "2026-11-26T21:56:18.4660085+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical, finished tasks match; this redesigns the schedule card layout approved 2026-11-26",
  "changeRequest": {
    "provider": "github",
    "id": "1081",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1081",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/appointment-card-b",
    "title": "feat(schedule): calmer visit card, with problems only and messages one line away",
    "updatedAt": "2026-11-26T17:23:45Z",
    "mergedAt": "2026-11-26T17:23:42Z",
    "closedAt": "2026-11-26T17:23:42Z"
  }
}
engineering-memory:metadata:end -->

# APPOINTMENT-CARD-B: Calmer appointment card on the schedule

## Summary
<!-- engineering-memory:summary:start -->
The Today visit card shows the visit facts, then only what needs a look, with messages one line away.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The schedule list's visit card was busy: a three-line test-mode paragraph, two insurance links, and six or more message rows pushed the buttons off the card.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Changed the Today card (visit-card.tsx), which the user's screenshots showed; the calendar AppointmentDetails card is left as is.
- Skipped from the prototype: merging repeat messages, an All in chart link, and a separate failed-message row; the existing not-delivered chip stays on the messages line.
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
- biome check and tsc clean; today-sheet.dom 20 pass (2 new), delivery-history + today-list tests pass, ui-policy 13 pass.
- Codex second opinion (gpt-6.1-sol medium) found 2 real bugs: resend form hidden by the 5-row cap, facts hidden when list loads empty; both fixed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-26T19:47:37.5930198+05:00 — Task claimed.
- 2026-11-26T19:59:03.9997201+05:00 — PR 1081 opened against dev; no browser check, no containers touched.
- 2026-11-26T21:26:57.9484166+05:00 — Dedupe pass pushed to PR 1081: shared checkedWords/insuranceHref and ProblemTile; dead CoverageLines photos link and its test removed.
- 2026-11-26T21:56:18.4660085+05:00 — Task closed as superseded: Moved to ticket SDEV-640
- 2026-12-29T22:26:15.5193597+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The visit card on the schedule's List view was busy. A three-line test-mode note, two insurance links and every patient message pushed the buttons off the card. This PR keeps the visit's facts and shows only what needs a look.

Design prototype (approved): https://claude.ai/artifact/DqD2QZH8SBgR6i3u1ahiwT

## What changes for staff

- **Header:** status sits beside the patient's name. Open chart is an icon beside the ⋯ menu, so the footer keeps the visit's own steps.
- **Coverage:** active coverage is one line with its copay. A failed or inactive check is a problem row with one fix: Add photos where the desk may upload, otherwise Open insurance. Test mode shows as "· Test mode"; the full sentence stays on hover and for screen readers.
- **Problems:** before-arrival gaps and a coverage problem sit together under a rule, not a box.
- **Messages:** one line, "6 messages · last Nov 19, 6:59 AM". Opened, the list takes the card's body: failures first, newest five, the rest behind Show more. The card eases to its new height. The not-delivered chip stays on the line.

The calendar's appointment card is unchanged. Its messages list uses the non-compact mode, which keeps its own scroll area.

## Review order

1. `visit-card.tsx`: the `Coverage` row, the header and the messages state (`messagesFor`).
2. `delivery-history.tsx`: compact mode only. `sendRows` is shared by both modes; the compact list caps at five but keeps a send being resent, and closes itself if it opens and the list turns out empty.
3. `today-sheet.dom.test.tsx`: two new tests.

## Notes

- Left out of the prototype on purpose: merging repeat messages, an "All in chart" link (the chart has no message history to land on yet), and a separate failed-message row.
- No ticket; tracked locally as appointment-card-b.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798297122&installation_model_id=432349&pr_number=1081&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1081&variant=run_proof_on_this_pr&signature=160b8ea280da24494549e561e12d4e20fa575c51a3efa2e1c03011380fd1fbfc"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-light.svg"><img alt="Run Proof on this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark-3x.png" width="168" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1081?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
