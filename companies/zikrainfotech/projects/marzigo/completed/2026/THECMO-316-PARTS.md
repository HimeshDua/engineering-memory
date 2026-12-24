<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-316-PARTS",
  "title": "Voice cloning parts 2 and 3",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "record/thecmo-316-parts",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-316-parts-record",
  "claimId": "4261dd95-e43d-49f6-bb6d-9c34bc936ab9",
  "startedAt": "2026-12-24T20:07:00.2589376+05:00",
  "updatedAt": "2026-12-24T20:57:50.0495679+05:00",
  "completedAt": "2026-12-24T20:57:50.0495679+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Record only: THECMO-316 closed when PR 866 merged, and PRs 867 and 868 still need their record",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-316-PARTS: Voice cloning parts 2 and 3

## Summary
<!-- engineering-memory:summary:start -->
A business can have a script read aloud in a saved voice that its owner agreed to, once the feature is switched on, and an agreement with added limits or objections is refused.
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
1. 1. Speech job keeps the reason when the vendor refuses a saved voice, so the AI app tells the person what to do (PR 867).,2. The consent check compares the recording with the text place by place, so a sentence, limit or refusal that a person adds is never taken as consent (PRs 867 and 868).,3. Names with a number or a short form are recognised, and a business name with the word constructor no longer makes the check throw (PR 868).,4. The voice skill says who must approve a script that speaks as them, and that a face needs its own yes (PR 868).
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
- 2026-12-24T20:07:00.2589376+05:00 — Task claimed.
- 2026-12-24T20:07:01.4036328+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T20:07:16.5312130+05:00 — Continues THECMO-316, whose record closed when PR 866 merged.,PR 867 merged on 2026-12-24 as e3e6d329b with all four CI checks green, on the owner s yes.,Sub-agents reviewed parts 2 and 3 in place of a second person, by the owner s choice. No human reviewed the consent step.,Checked with typed sentences only. A real recording and a real voice on staging, and the legal read, are still open.
- 2026-12-24T20:14:43.0103641+05:00 — BLOCKER for the switch-on: a refusal in the place of a word of the business name still passes on main after PR 868, for example Larkspur Wellness never can make. Fixed on the local branch fix/thecmo-316-refusal-in-name, which needs its own PR before voice cloning is switched on.
- 2026-12-24T20:33:22.0685891+05:00 — PR 868 merged on 2026-12-24 as 8258bc898 with all four CI checks green, on the owner s yes. Main and the staging deploy passed after it.,Three reviewers and one judge attacked the consent check. The gaps they proved are fixed on the local branch fix/thecmo-316-refusal-in-name, which waits for the owner s yes to push. Main still has these gaps, and the feature is off.
- 2026-12-24T20:39:26.7228256+05:00 — PR 882 holds the consent-check fix. The watching session pushed the branch and opened the draft on 2026-12-24, on the owner s standing instruction to that session.
- 2026-12-24T20:57:46.1904491+05:00 — PR 882 merged on 2026-12-24 as fa1a93af2 with every CI check green. It closes the gaps in the consent check. The voice tools stay switched off.,Open before the switch-on: a person reads the consent text for legal sense, and one real recording and voiceover on staging with someone who agrees to it.
- 2026-12-24T20:57:50.0495679+05:00 — Task closed as completed: PRs 867, 868 and 882 are merged; the switch-on is a later task
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
