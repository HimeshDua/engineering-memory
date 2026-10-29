<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-467",
  "title": "Visit card: Continue visit / Open workspace, quiet empty messages",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-467-visit-card-workspace",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-467-visit-card",
  "claimId": "3e33af74-28bc-4b74-97ea-217e794c054a",
  "startedAt": "2026-10-29T17:52:07.3131909+05:00",
  "updatedAt": "2026-10-29T14:03:03Z",
  "completedAt": "2026-10-29T14:03:03Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Own ticket: visit card workspace buttons and empty Patient messages; other schedule PRs touch different behaviour",
  "changeRequest": {
    "provider": "github",
    "id": "511",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/511",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-467-visit-card-workspace",
    "title": "SDEV-467: Visit cards open the visit, and empty Patient messages is one line",
    "updatedAt": "2026-10-29T14:03:05Z",
    "mergedAt": "2026-10-29T14:03:03Z",
    "closedAt": "2026-10-29T14:03:03Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-467: Visit card: Continue visit / Open workspace, quiet empty messages

## Summary
<!-- engineering-memory:summary:start -->
Schedule visit cards now offer Continue visit or Open workspace, and an empty Patient messages is one quiet line.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Visit cards on Schedule (List and Calendar) offered only Open chart, with no way into the visit; an empty Patient messages opened only to say none were sent.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
List card gated the visit button to providers; calendar card skipped in-progress visits; labels must use scheduleStatus because begun visits stay checked-in.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. WORKSPACE_LABELS maps checked-in, in progress and completed to Open visit, Continue visit and Open workspace; both cards read it
2. List card offers the workspace step to anyone who may open the visit, not only providers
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
- 2026-10-29T17:52:07.3131909+05:00 — Task claimed.
- 2026-10-29T17:55:32.9411996+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-467-before.png
- 2026-10-29T17:55:39.7243436+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-467-after.png
- 2026-10-29T17:55:54.8238043+05:00 — PR 511 opened against dev; checks: today-list 40, today-sheet 14, delivery-history 32 pass; biome and tsc clean
- 2026-10-29T14:03:03Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

SDEV-467. Clicking a visit on Schedule opened a card that only offered **Open chart**. Staff had no way into the visit itself.

- **Visit button, on the List card and the Calendar card.** A visit under way shows **Continue visit**. A completed visit shows **Open workspace**. Both go to `/encounters/<id>`. A checked-in visit keeps its existing **Open visit** on the Calendar card.
- **Who sees it.** Anyone allowed to open the visit: a clinic or platform admin, or the visit's provider. Before, the List card offered it only to providers, so an admin saw nothing.
- **Empty Patient messages.** With nothing sent, the section is one line, "Patient messages · None sent yet". It no longer opens only to say so. While the list loads, or when it fails to load, the toggle stays, so errors and Try again still show.

## Screenshots

Before (dev):

![Before](https://github.com/user-attachments/assets/f648354a-5d93-4ab6-9db6-838d99c014fc)

After:

![After](https://github.com/user-attachments/assets/532833cc-d95d-4c0d-acb9-7ad9bdfcdd33)

Local data had no in-progress or completed visits, so these cards come from existing visits with their status changed in the browser's copy of the calendar response. The cards render what that status really produces.

## Decisions

- **One status-to-label table.** `WORKSPACE_LABELS` in `appointment-status.tsx` maps checked-in, in progress and completed to their labels. Both cards read it, so the two views can't drift.
- **Keyed on `scheduleStatus()`, not `appointment.status`.** A begun visit keeps its booking `checked-in` and carries `visit: "in-progress"` beside it. The raw status would label a visit under way "Open visit".
- **The in-progress video case.** The List card now says Continue visit for a video visit under way too. Its row button still says Join call.

## Review notes

- `today-workspace.tsx` also gets one import moved: Biome's import sort was already failing on dev for that file.
- The Calendar card's button has no test harness. Its change is the shared label lookup and the status condition.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/511?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795870503&installation_model_id=432349&pr_number=511&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F511&signature=73f01add32b6d5a82008d2037885b88f3a22fc55db4c789b3b41329964d2890a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
