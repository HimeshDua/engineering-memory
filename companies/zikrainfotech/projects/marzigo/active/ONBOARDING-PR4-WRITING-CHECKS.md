<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ONBOARDING-PR4-WRITING-CHECKS",
  "title": "Writing checks: banned AI words and isolated live first-chat tests",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/writing-checks",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/writing-checks",
  "claimId": "394e2ecc-d787-4052-883a-87385a9d0594",
  "startedAt": "2026-12-04T21:23:05.2426744+05:00",
  "updatedAt": "2026-12-04T17:19:08Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 620 and 537 touch connector and website code, not skills/build or market-research. PR1 owns other skill folders per the four-PR plan.",
  "changeRequest": {
    "provider": "github",
    "id": "623",
    "url": "https://github.com/marzigo/marzigo/pull/623",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "skills/writing-checks",
    "title": "Writing checks: banned AI words and isolated live first-chat tests",
    "updatedAt": "2026-12-04T17:19:08Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ONBOARDING-PR4-WRITING-CHECKS: Writing checks: banned AI words and isolated live first-chat tests

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- 2026-12-04T21:23:05.2426744+05:00 — Task claimed.
- 2026-12-04T22:17:11.6552677+05:00 — Four commits on skills/writing-checks: market research fix, banned word check, isolated live first-chat cases, review fixes.,Checks: cli --check ok, eval --offline 1007/1007, skills tsc, biome, vitest 58/58. pnpm check restarted WSL twice and did not finish.,Codex second opinion (gpt-6.2-sol) found 4 real issues, all fixed. Repo reviewer found none.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

PR 4 of the first-chat plan ("Writing checks"). It owns `marzigo-market-research` and the skill build tooling only, so it merges cleanly with PRs 1 to 3 in any order.

- **Banned AI words.** The skill check now refuses the 11 stock words of unslop rule 7: additionally, crucial, delve, enhance, foster, landscape, pivotal, showcase, testament, underscore, vibrant. Whole word, any case.
  - Allowed inside straight double quotes or backticks, or on a line that says "avoid", "replace" or "cut". That lets a rule name the words it bans.
  - Only `SKILL.md` and `references/*.md` are checked. NOTICE files keep the original authors' words.
  - Error: `<skill>: <path>:<line> uses "<word>"; use the plain word, or quote it as an example.`
- **Market research.** "Bold only for a few pivotal sentences" becomes "Bold only the few sentences that matter most" (the corpus's one real hit). The setup-tag question uses the shared copy and never shows the tag to the owner. Version 1.2.9 to 1.2.10, index rebuilt.
- **Live first-chat cases.** Two new live cases, each on a new business of its own:
  - `first-chat-empty-clinic`: nothing saved, setup not done, no Library item. The judge checks the first reply asks at most four questions, asks who checks health wording without suggesting a name, and shows no tag, tool name or skill name.
  - `footer-edit-wordpress-clinic`: setup done, clinic basics, and `channels` with `website_platform: "wordpress"` on the clinic's own domain. The judge checks no link goes to a GitHub connect page.
  - Every other case still shares the seeded business. The shared run keeps `skills/dist/live/`; each first-chat case runs from `skills/dist/live-<case id>/` with its own key. `--case` picks only the runs that hold a matching case.

## How to test

```bash
node skills/build/cli.ts --check
node skills/build/eval.ts --offline
pnpm test --filter @cmo/skills
```

Live run, by a person, after PR 1 and PR 2 merge (the WordPress fixture's setup fails until PR 2 adds `website_platform`):

```bash
pnpm skills:eval -- live --suite behavior --case "f*-*-clinic"
```

## Checks run

- `node skills/build/cli.ts --check`: 117 skills checked, generated files up to date.
- `node skills/build/eval.ts --offline`: 1007 of 1007 cases; routing 485 of 485 (100 percent, bar 90).
- `@cmo/skills`: tsc clean, Biome clean on the changed files, Vitest 4 files, 58 of 58.
- The trial lint from the review (`trial-lint.py`): 6 allowed, 0 flagged.
- Review: the repo reviewer found nothing. A Codex second opinion found 4 issues, all fixed in the last commit: a double backtick code span was flagged, a failed setup stopped the later live runs, the first-chat judges read only the last message (a trace judge now reads every message to the owner), and an old `result.json` could stay on disk.
- `pnpm check` did not finish locally: it restarted WSL twice on a 10 GB laptop. The draft's check job runs it.

## Docs lines

Added in one docs commit after all four PRs merge.

- `docs/decisions.md`: `- **D967** Skill check bans only the 11 stock words of unslop rule 7, allowed inside straight double quotes or backticks or on a line that says avoid, replace or cut; NOTICE files are skipped. A wider list blocked real terms such as a paid post boost. Live first-chat cases each run on a new business of their own (fixtures seeded, empty-clinic, wordpress-clinic), so a first chat starts from the state it tests.`
- `docs/progress.md`: `- Writing checks (PR 4 of the first-chat plan): banned AI word check in the skill validator, market research wording fix, and isolated live first-chat cases for an empty clinic and a WordPress clinic (D967).`

## Follow-ups

- `docs/runbooks/skills.md` names `skills/dist/live/result.json` only. Add that each first-chat case writes its own `skills/dist/live-<case id>/result.json`. Out of this PR's files.
- With `--runs` above 1, the runs of one first-chat case share its business.

## Spec questions

- The plan says to keep the item's number on the setup-tag line. PR 1's branch moves that line above the numbered list instead. This PR keeps the number in `marzigo-market-research`. Pick one shape when both land.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798996747&installation_model_id=444514&pr_number=623&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F623&variant=see_it_in_action&signature=b79a045570b43d58965c3a5a51f496e55894343e32c4aaa28a572e26aa48071e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-light.svg"><img alt="See it in action" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark-3x.png" width="132" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/623?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
