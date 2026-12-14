<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RELEASE-NOTES-CHAT",
  "title": "Release notes posted to the Marzigo team chat",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/release-notes",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/release-notes",
  "claimId": "8e5a80a2-1878-4300-a843-cc1c2822c82b",
  "startedAt": "2026-12-14T22:01:55.3535626+05:00",
  "updatedAt": "2026-12-14T18:14:33Z",
  "completedAt": "2026-12-14T18:14:33Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword hits only: none of PRs 537, 734, 735, 744 touch the release workflow or release notes; LAUNCH-OPS-ALERTS posts ops alerts, not release notes",
  "changeRequest": {
    "provider": "github",
    "id": "746",
    "url": "https://github.com/marzigo/marzigo/pull/746",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "infra/release-notes",
    "title": "Release notes: post each release's changes to the team space (D1163)",
    "updatedAt": "2026-12-14T18:14:36Z",
    "mergedAt": "2026-12-14T18:14:33Z",
    "closedAt": "2026-12-14T18:14:33Z"
  }
}
engineering-memory:metadata:end -->

# RELEASE-NOTES-CHAT: Release notes posted to the Marzigo team chat

## Summary
<!-- engineering-memory:summary:start -->
After each production release, the team space gets one post listing what is new, improved and fixed, each note led by a bold headline, and the same notes become the GitHub release.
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
- After merging origin/main (only docs/decisions.md and docs/progress.md conflicted, both kept): release-notes tests 19 of 19, workflow-hardening check, release-notes.ts HEAD dry run (9 notes, 24 PRs).,PR 746 at 27d0f4f3a: check job, Preview, MCP Inspector and e2e all passed before the main merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T22:01:55.3535626+05:00 — Task claimed.
- 2026-12-14T22:01:56.1013748+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T22:10:36.0702886+05:00 — Two commits on infra/release-notes (1265a34b4, d489042d1), not pushed. Waiting for Himesh: push and draft PR, and adding the Google Chat webhook secret RELEASE_CHAT_WEBHOOK_URL.
- 2026-12-14T22:17:41.5569694+05:00 — Draft PR 746 opened and bound to the session. Preview artifact of the chat post (desktop and phone): https://claude.ai/artifact/PLtvRzGfzRyPgHvHLxXtdV. Handoff: Himesh adds RELEASE_CHAT_WEBHOOK_URL, then reviews and marks ready.
- 2026-12-14T22:28:21.7033941+05:00 — Post format: Chat list markup with each notes first sentence in bold; notes rewritten with short lead sentences; webhook avatar set to the Marzigo icon (pushed c672beb77, 27d0f4f3a).
- 2026-12-14T23:11:40.5484734+05:00 — Still to do by a person: add the Marzigo releases webhook in the team space (avatar URL in docs/runbooks/production.md) and set RELEASE_CHAT_WEBHOOK_URL with gh secret set. Until then releases save the GitHub release and warn.
- 2026-12-14T18:14:33Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

After each production release, the Marzigo team space in Google Chat gets a short list of what is new, improved and fixed in that version. The same notes become the GitHub release, with every merged pull request listed under them.

- **Notes come from the pull requests.** A pull request that changes something people can see adds one file to `changes/` (`changes/README.md`): a type (`new`, `improved` or `fixed`) and one or two plain sentences. The first sentence is a short headline that the post shows in bold, in Chat's own bullet list, so the post can be scanned.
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

<!-- engineering-memory:change-description:end -->
