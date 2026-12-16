<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RELEASE-NOTES-DEPLOY-JOB",
  "title": "What's new repeats notes when a release's notes step fails after deploy",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/release-notes-deploy-job",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/release-notes-deploy-job",
  "claimId": "97611b4d-392f-461e-959f-a307052628bc",
  "startedAt": "2026-12-16T17:26:10.1958359+05:00",
  "updatedAt": "2026-12-16T17:40:17.5915636+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 773/599/537 are unrelated; earlier release-notes tasks are merged. This fixes which run counts as deployed.",
  "changeRequest": {
    "provider": "github",
    "id": "774",
    "url": "https://github.com/marzigo/marzigo/pull/774",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/release-notes-deploy-job",
    "title": "What's new lists only the new release's changes (D1200)",
    "updatedAt": "2026-12-16T12:39:48Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# RELEASE-NOTES-DEPLOY-JOB: What's new repeats notes when a release's notes step fails after deploy

## Summary
<!-- engineering-memory:summary:start -->
What's new and the GitHub release list only the new release's changes, even when the previous release's notes job failed after it deployed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
What's new on production v0.2.98 (16 Dec) repeated the 75 notes of v0.2.97 (15 Dec) beside its own one note.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
scripts/release-notes.ts counted a release as deployed only when its whole Release run succeeded; v0.2.97 deployed but its later notes job failed, so v0.2.98 started its notes from v0.2.95.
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
- vitest packages/testing release-notes.test.ts: 15 passed,tsc packages/testing and apps/web clean; biome on the 3 changed code files clean,live: node scripts/release-notes.ts v0.2.98 --json gives 1 note (was 76),independent review (reviewer subagent, Sonnet): no findings; rollback fails the deploy job, so it is not counted
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T17:26:10.1958359+05:00 — Task claimed.
- 2026-12-16T17:26:11.0154939+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T17:29:13.8013742+05:00 — Committed e094f04ed on fix/release-notes-deploy-job, local only. Waiting for an OK to push and open a draft PR.
- 2026-12-16T17:40:17.5915636+05:00 — Merged main (decisions.md append conflict, kept both), pushed, opened draft PR 774.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

What's new and the GitHub release now list only the new release's own changes.

- On 16 Dec, v0.2.98's What's new showed 76 notes. 75 of them had already shipped in v0.2.97 on 15 Dec.
- Cause: `scripts/release-notes.ts` counted a release as deployed only when its whole Release run succeeded. v0.2.97 reached production, but its later "Save the release notes" job failed. The script skipped v0.2.97 and started v0.2.98's notes from v0.2.95.
- Fix (D1200): a release counts as deployed once its "Deploy to production" job succeeds. `deployedReleases` in `scripts/release-notes-lib.ts` reads the jobs only of runs that did not fully succeed.
- A rolled-back deploy fails the deploy job, so it still does not count. Its notes go out with the next release, as before.
- A test checks that the job name still matches `.github/workflows/release.yml`.

## How to test

```bash
node scripts/release-notes.ts v0.2.98 --json
```

Expect 1 note ("Website drafts show their preview link again."). On `main` it gives 76.

```bash
cd packages/testing && npx vitest run test/release-notes.test.ts
```

Expect 15 passed.

Checks run locally: the Vitest file above, `tsc` for `packages/testing` and `apps/web`, Biome on the changed files. One independent review: no findings.

## Screenshots

None. The dialog looks the same. The fix shows in the next release's notes.

## Follow-ups

- The v0.2.98 build on production keeps its repeated notes until the next release.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800016788&installation_model_id=444514&pr_number=774&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F774&variant=prove_it_works&signature=9b2e0f227b199caf799084e37faf8eec6b1520b34871626708b894d9aeaf4fd5"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/774?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
