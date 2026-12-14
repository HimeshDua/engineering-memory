<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RELEASE-NOTES-CHAT",
  "title": "Release notes posted to the Marzigo team chat",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/release-notes",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/release-notes",
  "claimId": "8e5a80a2-1878-4300-a843-cc1c2822c82b",
  "startedAt": "2026-12-14T22:01:55.3535626+05:00",
  "updatedAt": "2026-12-14T22:17:41.5569694+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword hits only: none of PRs 537, 734, 735, 744 touch the release workflow or release notes; LAUNCH-OPS-ALERTS posts ops alerts, not release notes",
  "changeRequest": {
    "provider": "github",
    "id": "746",
    "url": "https://github.com/marzigo/marzigo/pull/746",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/release-notes",
    "title": "Release notes: post each release's changes to the team space (D1163)",
    "updatedAt": "2026-12-14T17:15:19Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# RELEASE-NOTES-CHAT: Release notes posted to the Marzigo team chat

## Summary
<!-- engineering-memory:summary:start -->
After each Marzigo release, the team space in Google Chat gets a plain-words list of what is new, improved and fixed; the same notes become the GitHub release.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Releases (v0.2.N tags, 1 to 3 a day) went out with no notes for the team, so marketers did not know what changed; only a few tags had hand-written GitHub releases.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- One note file per pull request in changes/ (type new, improved or fixed), per the repo-knowledge rule; no LLM in CI.,Previous release = newest version tag whose Release run on a tag push succeeded, so a failed release does not lose notes.,A release with no notes posts nothing (most releases are internal).,Separate announce job after deploy with contents write; posts via Google Chat incoming webhook in repo secret RELEASE_CHAT_WEBHOOK_URL; warns and passes when unset.,Decision logged as D1163.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- .github/workflows/release.yml (announce job),scripts/release-notes.ts, scripts/release-notes-lib.ts,packages/testing/test/release-notes.test.ts, vitest.config.ts, turbo.json,changes/README.md and nine first notes,CLAUDE.md, AGENTS.md, docs/runbooks/production.md, docs/decisions.md, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- packages/testing scripts project: 19 tests pass (11 new).,packages/testing tsc --noEmit passes; Biome clean on new files; workflow-hardening --check passes; release.yml parses.,Dry run on real history: v0.2.95 picks v0.2.94 and lists PR 713 with no post; HEAD gives 9 notes and 24 PRs.,jq plus curl post shape checked against a local server: JSON {text}, charset UTF-8. No real chat post made.
- Independent review (repo reviewer, Sonnet): 4 findings. Fixed 3: non-version tags refused, git diff --no-renames (R100 rename repro confirmed), announce only on tag push. Rejected 1: Google Chat limit is 32,000 bytes per message, not 4,096 characters.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T22:01:55.3535626+05:00 — Task claimed.
- 2026-12-14T22:01:56.1013748+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T22:10:36.0702886+05:00 — Two commits on infra/release-notes (1265a34b4, d489042d1), not pushed. Waiting for Himesh: push and draft PR, and adding the Google Chat webhook secret RELEASE_CHAT_WEBHOOK_URL.
- 2026-12-14T22:17:41.5569694+05:00 — Draft PR 746 opened and bound to the session. Preview artifact of the chat post (desktop and phone): https://claude.ai/artifact/PLtvRzGfzRyPgHvHLxXtdV. Handoff: Himesh adds RELEASE_CHAT_WEBHOOK_URL, then reviews and marks ready.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

After each production release, the Marzigo team space in Google Chat gets a short list of what is new, improved and fixed in that version. The same notes become the GitHub release, with every merged pull request listed under them.

- **Notes come from the pull requests.** A pull request that changes something people can see adds one file to `changes/` (`changes/README.md`): a type (`new`, `improved` or `fixed`) and one or two plain sentences.
- **The Release workflow posts them.** A new job, "Post the release notes", runs after production passes its checks. It collects the notes added since the last release whose Release run succeeded, so a failed release's notes go out with the next one. It then saves the GitHub release and posts to the space through a Google Chat webhook.
- **Quiet releases post nothing.** Most releases are internal, so a release with no notes sends no message.
- **Only a tag push posts.** A deploy run by hand posts nothing, and its notes go out with the next tagged release. A tag that is not `vN.N.N` posts nothing.
- **A bad note fails the pull request.** A test reads every file in `changes/`, so a broken note fails CI and never breaks a release.
- **The first nine notes** cover the launch and site audit fixes merged since `v0.2.95` (PRs 714 to 745), so the first post has real content.
- `CLAUDE.md`, `AGENTS.md` and the production runbook (Releases, step 4) tell agents and people how this works. Decision D1163.

Tagging stays as it is: `v0.2.N` on a green main commit.

## How to test

- `cd packages/testing && npx vitest run --project scripts`: 19 tests pass, 11 of them new.
- `node scripts/release-notes.ts HEAD`: prints the post for this branch (9 notes, 24 pull requests since `v0.2.95`).
- `node scripts/release-notes.ts v0.2.95 --out /tmp/notes`: finds `v0.2.94` as the previous release, lists PR 713, and writes no `chat.txt` because no notes existed then.
- The `jq` and `curl` post was sent to a local stand-in server: it got JSON `{"text": ...}` with `charset=UTF-8`. No real chat post was made.

## Before the first post (a person)

Add the webhook once: in the Marzigo space, the space name, Apps and integrations, Webhooks, Add, named `Marzigo releases`. Then run `gh secret set RELEASE_CHAT_WEBHOOK_URL --repo marzigo/marzigo` in your own terminal and paste the URL. Until then the job saves the GitHub release and warns that nothing was posted.

## Follow-ups

- If notes get skipped often, a check could warn when a pull request changes `apps/` and adds no note. Left out for now, so open pull requests do not turn red.

No release note: nothing visible changed for Marzigo users.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799860519&installation_model_id=444514&pr_number=746&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F746&variant=prove_it_works&signature=e7a887fbdbe3ff6b3da7b22a33623db7e18f86e7ec1d20e4a31b3d2a3dd8bd0a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/746?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
