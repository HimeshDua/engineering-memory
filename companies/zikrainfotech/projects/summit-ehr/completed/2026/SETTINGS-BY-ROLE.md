<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SETTINGS-BY-ROLE",
  "title": "Settings shaped per staff role",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/settings-by-role",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/settings-by-role",
  "claimId": "5fed9b04-5eaa-4aba-9066-e744c15a7e5d",
  "startedAt": "2026-11-05T20:01:34.1897735+05:00",
  "updatedAt": "2026-11-06T11:11:30Z",
  "completedAt": "2026-11-06T11:11:30Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to SDEV-513 on its own branch: new My availability and Clinic info pages, stacked on PR 603",
  "changeRequest": {
    "provider": "github",
    "id": "612",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/612",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/settings-by-role",
    "title": "SDEV-513: give each role its own Settings and handle 100+ clinics",
    "updatedAt": "2026-11-06T11:11:33Z",
    "mergedAt": "2026-11-06T11:11:30Z",
    "closedAt": "2026-11-06T11:11:30Z"
  }
}
engineering-memory:metadata:end -->

# SETTINGS-BY-ROLE: Settings shaped per staff role

## Summary
<!-- engineering-memory:summary:start -->
Each staff role now gets the Settings that fits their work, the clinic switcher handles 100+ clinics, and the merged sidebar keeps the top right quick menu and the Settings sub sidebar.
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
- 2026-11-05T20:01:34.1897735+05:00 — Task claimed.
- 2026-11-05T20:46:37.6666720+05:00 — Astra xhigh audit of all Settings for stale or wrong displays: 9 medium and 1 low, none fixed yet. Report: settings-by-role worktree .tmp/second-opinion/20261105-202939-settings-audit/answer.md
- 2026-11-05T20:46:41.0198238+05:00 — Codex focused review found 4 real issues, all fixed in a2f28cc00. Chart now uses real dates. Date field and calendar scale fix copied from fix/date-picker-scale.
- 2026-11-05T22:05:40.1593691+05:00 — Restored old shell, top right quick menu, Settings sub sidebar and chart rail from dev at the user request; role menus and new pages kept. All ten audit findings fixed; Codex review of the fixes found none.
- 2026-11-05T22:23:34.4091501+05:00 — Layout corrected: merged sidebar kept, top right quick menu and Settings sub sidebar back, Settings row expands with an animation. Clinic picker rebuilt for 100+ clinics. Tests 1025 pass on edited areas; not browser-checked.
- 2026-11-05T22:33:08.6933118+05:00 — PR 612 opened against dev, contains PR 603. Both menus compared for four role contexts with setup open and done: no mismatch. Codex Sol review found one IME Enter bug, fixed.
- 2026-11-05T23:01:45.6466204+05:00 — Live check 2026-11-05 23:00: PR 612 head d4bc0ae71 is mergeable; check passed, validate failed; no review yet.
- 2026-11-06T15:04:37.6567713+05:00 — Merged dev into PR 612 (no conflicts), removed duplicate sidebar and scheduling code, fixed stale packet usage stack test. Pushed.
- 2026-11-06T15:24:02.1057524+05:00 — Needs review: PR 612 open against dev at 0e66f6015, with dev merged and no conflicts. Fixed the date-dependent live visits test. CI had 1 passed and 1 running with no failures at last read; not confirmed green. Contains PR 603. After screenshot and the review video are still owed.
- 2026-11-06T15:51:26.2196354+05:00 — Merged latest dev into PR 612. One conflict in use-navigation-context: kept the dev audit rule (clinic admins only) and this branch schedule fields. Pushed.
- 2026-11-06T15:59:31.8420900+05:00 — Review fix: My availability now uses the same member and provider rule as the scheduling API, so a clinic admin tagged as a provider no longer gets it. Regression tests added. Pushed.
- 2026-11-06T11:11:30Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->

My wording:
https://docs.google.com/videos/d/1vd2izIQNkJsWtR2cpEOAJHg2zs6IKIRQJMfG96I5CNo/play?usp=sharing

Claude's wording:

Each staff role now gets the Settings that fits their work, and the clinic switcher holds up with 100+ clinics. This branch contains all of #603 and goes further, so the layout here replaces what #603 describes in two places.

What changes for staff:

- A provider edits their own hours and days off on My availability. Staff who set nothing up read Clinic info: hours, locations and who is in today. Admins keep the full Settings.
- Dated days off now reach the chart. A provider's week shows the next 7 real days, not a generic week.
- The merged sidebar, curved panel and chart menu from #603 stay. The top right quick menu is back, and Settings keeps its own sub sidebar instead of swapping the main menu.
- The Settings row in the main sidebar opens and closes its sections with a height animation. A section with one page for this person takes that page's name, so both menus agree.
- Switch clinic is one popup at any count. Search appears from 7 clinics, with the current and recent clinics first, then the full alphabetical list. Arrow keys and Enter work.

Also fixed from the Settings audit:

- Chart time zone and live visit counts read fresh values.
- Get started comes back when a save leaves setup unfinished.
- Patient pages, kiosk readiness and fax cover no longer show stale values.
- Template packets and sends follow what the server holds.

Decisions worth checking:

- The clinic list has no cap. Off screen rows use CSS content-visibility, logos load only when in view, and id reads go out in parallel batches of 50. This avoids a virtual list dependency. Several thousand clinics would still need server search.
- My availability follows the scheduling API's rule: only a clinic `member` who is a provider can keep a schedule. A clinic admin tagged as a provider does not get the page, because the API refuses their schedule. Supporting admin providers would need listing, saving and booking changed together.
- Recent clinics live in localStorage, and a failed read falls back to no recent group.

Review notes:

- The e2e specs were updated for the quick menu but were not run locally.
- The packet sends focus query and the template delete dialog have not been checked live.
- Review from the top commit back: the last few commits correct the layout from earlier commits in this branch.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796491952&installation_model_id=432349&pr_number=612&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F612&signature=0662adba5acd038535f82c46f75a13a50703c3360cc5c48b2bbac2d45f99b9f4"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/612?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
