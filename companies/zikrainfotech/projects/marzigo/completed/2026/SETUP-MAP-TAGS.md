<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SETUP-MAP-TAGS",
  "title": "Setup map tags match skill metadata, enforced by build",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/setup-map-tags",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/dreamy-joliot-a2e060",
  "claimId": "3ab828a3-308f-4401-b271-7567857b2d52",
  "startedAt": "2026-12-08T18:11:08.4385710+05:00",
  "updatedAt": "2026-12-08T17:55:30Z",
  "completedAt": "2026-12-08T17:55:30Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 and WEBSITE-ASTRO-PATH touch site code; no branch touches the setup map",
  "changeRequest": {
    "provider": "github",
    "id": "652",
    "url": "https://github.com/marzigo/marzigo/pull/652",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "skills/setup-map-tags",
    "title": "Setup map tags match each step skill, checked by the skill build (D992)",
    "updatedAt": "2026-12-08T17:55:34Z",
    "mergedAt": "2026-12-08T17:55:30Z",
    "closedAt": "2026-12-08T17:55:30Z"
  }
}
engineering-memory:metadata:end -->

# SETUP-MAP-TAGS: Setup map tags match skill metadata, enforced by build

## Summary
<!-- engineering-memory:summary:start -->
Setup steps now read and save the tags the setup map names, one tag per step, and the skill build fails when a skill and the map differ.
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
1. 1. SEO pack lead event renamed generate_lead to match tracking setup.,2. Site launch needs setup:web-qa (build stage only) and gate check.,3. seo-7 split: seo-7a GBP saves setup:local, seo-7b listings saves setup:listings; both run beside seo-3a to seo-6.,4. Social profiles gets launch-3 metadata and contract blocks; launch-3 job matches the skill.,5. schedule.create reminders removed from site launch and setup; dates go in the launch log.,6. validate.ts parses framework.md and checks rows, tag ownership, step order and each step skill metadata (D992).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm skills:build and skills:check clean; skills tsc clean; biome clean; build.test.ts 40 of 40 (60 s timeout, load avg 50).,skills:eval --offline 1053 of 1053, routing 100 percent; opener suite not run: Claude login billing error.,Codex gpt-6.2-sol medium review: 8 findings, 7 fixed, 1 rejected (setup skill search choice is pre-existing).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T18:11:08.4385710+05:00 — Task claimed.
- 2026-12-08T18:11:16.9811159+05:00 — Task rebound: Desktop session edits only its own worktree; planned path never created
- 2026-12-08T17:55:30Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Every step in the setup map (`skills/marzigo-setup/references/framework.md`) now names one skill and saves one tag. Each tag has one step. The skill build reads the map and fails when a step skill's metadata differs from it (D992).

**Skills**
- `marzigo-seo-pack`: the lead event in `11_measurement_and_privacy.md` is `generate_lead`, the name `marzigo-tracking-setup` marks as a key event. `form.submission` stays Marzigo's alert event; `form_submit` stays only as the GA4 trap example.
- `marzigo-site-launch`: needs `setup:web-qa` and `setup:seo-pack`, and has gate `check` (launch-1). It reads only the latest `build` stage QA report.
- Step seo-7 is split in two. seo-7a is `marzigo-gbp-setup` and saves `setup:local`. seo-7b is `marzigo-local-listings` and saves `setup:listings`. Both need only the facts sheet, so the map lists them after seo-2, beside seo-3a to seo-6. `marzigo-seo-pack` and the 90-day plan read both tags.
- `marzigo-social-profiles` is step launch-3. It has setup metadata, the contract blocks, and saves `setup:social`. The launch-3 job now matches what the skill does. First posts, a sending domain and a welcome email have no step yet, and the map says so.
- `marzigo-setup` declares intake-2, its first step in the map, and saves `setup:plan` and `setup:handoff`. The intake tag stays with `marzigo-business-context`.
- Reminders: `schedule.create` refuses reads and alert tools (`packages/core/src/schedule/rules.ts`). So site launch and setup no longer promise a reminder. The launch log keeps the date of the next window, and the skill runs whichever window is due when the owner comes back. `schedule.watch` does not fit: it repeats hourly, daily or weekly and reports only new rows.

**Build check** (`skills/build/validate.ts`)
- `parseSetupMap` reads the track tables and reports any row it cannot read. It also reports text outside the backticked tags, and a step with no skill or two (a "planned" step may have none).
- `setupMapProblems` checks these rules:
  - One tag per step, and one step per tag.
  - A step needs only tags that an earlier step saves.
  - Each skill the map names has setup metadata.
  - Each step skill's `step` is its first step in the map.
  - A step skill's `needs` and `gate` match that first step.
  - A step skill's `produces` equals every tag its steps save.

## How to test

```bash
pnpm skills:check
pnpm --filter @cmo/skills test
pnpm skills:eval -- --offline
```

To see the check fail, change a Needs cell in `framework.md` (for example add `setup:baseline` to seo-3b). Then run `pnpm skills:build`.

## Checks run

- `pnpm skills:build` and `pnpm skills:check`: clean.
- Skills typecheck (`tsc --noEmit`) and Biome on `skills/build` and `skills/test`: clean.
- `skills/test/build.test.ts`: 40 of 40 pass. Three tests are new: one on the real map, one for map and metadata differences, one for unreadable rows and order.
  - The first run timed out at 5 s on unchanged tests while the load average was 50. The rerun with a 60 s timeout passed.
- `pnpm skills:eval -- --offline`: 1053 of 1053 eval cases, routing 485 of 485 (100 percent).
- The opener suite did not run, because the local Claude login returned a billing error.
- No screenshots: this PR changes skills and the build check only.

## Review

One read-only review by Codex gpt-6.2-sol at medium effort. It found 8 points; 7 are fixed in the second commit.
- Fixed: the parser silently skipped rows and loose tags; it accepted a step with no skill or two; it accepted a step that needs its own or a later tag; it accepted a skill declaring a later step as its first.
- Fixed: site launch could read a design-stage QA report; social profiles did not name its needed tag in its text; plans saved with one seo-7 step had no path to the split.
- Rejected: "setup loads the top `skills_find` result, so a different skill can run a step." That is how `marzigo-setup` picks step skills today, and this change leaves it as it was. It is listed under follow-ups.

## Follow-ups

- `marzigo-setup` could load each step's skill by its name in the map and use `skills_find` only for planned steps.
- The Toolkit skills table in the map is not checked yet; its tags could be checked the same way.
- `marzigo-tracking-setup`, `marzigo-forms` and `marzigo-analytics-answers` have no setup metadata. They are not steps in the map, so the check leaves them alone.

## Spec questions

- Launch-3 used to promise first posts, a sending domain and a welcome email. No skill does those as a setup step today. Should they get their own steps, or stay one-off work after launch?

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/652?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
