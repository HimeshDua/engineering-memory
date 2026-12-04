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
  "updatedAt": "2026-12-04T21:47:35.6302143+05:00",
  "completedAt": null,
  "fixCount": 5,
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
3. Fix 3: eleven step question banks reuse the saved setup tag.
4. Fix 4: review fixes. Clinic answers never come from silence, setup reads a ready first report, the brand read runs on need, and site questions are one to three.
5. Site launch uses cloudflare.accounts and cloudflare.run for the DNS copy, builder records and Always Use HTTPS on a connected account, each after the owner's tap.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-business-context: SKILL.md, questions.md, recon.md, discovery.md, evals
- skills/marzigo-setup: SKILL.md, framework.md, evals. Also brand-identity evals.
- references/questions.md in 11 step skills, and the generated skills index
- skills/marzigo-site-launch SKILL.md and references/go-live.md (1.4.3).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Build check: 117 skills, generated files up to date.
- Offline evals: 1018 of 1018 cases, routing 485 of 485.
- Skills tests: 48 of 48, owner-words included.
- Reviews: Sonnet reviewer and Codex gpt-6.2-sol. Both found the clinic follow-up and first report gaps. Fixed with failing evals first.
- cloudflare-domain eval RED then GREEN; evals 1019 of 1019, routing 485 of 485, skills tests 48 of 48, build check clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T21:08:37.1219155+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
