<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ONBOARDING-PR1-FIRST-CHAT",
  "title": "First chat: shorter intake, tag reuse, clinic questions",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/first-chat-intake",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/first-chat-intake",
  "claimId": "9634e47d-5457-41cf-99e4-d89b01ed9417",
  "startedAt": "2026-12-04T21:08:37.1219155+05:00",
  "updatedAt": "2026-12-04T21:31:23.2523434+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 599 and 620 touch none of this PR's skill folders (checked file lists). Historical THECMO-186/187 records are different scopes.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# ONBOARDING-PR1-FIRST-CHAT: First chat: shorter intake, tag reuse, clinic questions

## Summary
<!-- engineering-memory:summary:start -->
The first chat now starts with about 8 questions, never shows setup tags or skill names to the owner, and asks clinics who checks health wording, who decides on patient data and whether reviews may be used, without filling those from silence.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The first chat asks too much before giving value, skills disagree on question limits, owners are asked for internal setup tags, and clinics are never asked who signs off health wording.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Setup and intake skills each carried their own question limits, tag wording and brand step, so they disagreed. No clinic group existed, and suggested answers could stand in for consent.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The brand read moves from setup to marzigo-brand-identity; setup loads it when a step first needs the kit.
- Three clinic questions are no default: never filled from a suggested answer or silence, in the intake and the follow-up.
- The setup tag is named silently and reused from the saved plan. Eleven step question banks use one fixed tag line.
- Decision number D968. D964 is taken by PR 620, and PRs 2 to 4 hold D965 to D967.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix 1: the intake asks about 8 core questions, up to four per message, chat first, form on request.
2. Fix 2: setup leaves the brand read to the brand skill and keeps tags and skill names out of the plan.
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
- 2026-12-04T21:08:37.1219155+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
