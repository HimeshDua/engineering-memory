<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-375-PART-3",
  "title": "Undo a published website change, and a switched-off owner approval for build files",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-375-undo",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-375",
  "claimId": "424b0cef-c632-433a-901e-e6ef96f47937",
  "startedAt": "2026-12-29T18:07:29.5035077+05:00",
  "updatedAt": "2026-12-29T13:41:03Z",
  "completedAt": "2026-12-29T13:41:03Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Part 3 of the same ticket. Parts 1 and 2 are merged (pull requests 904 and 907); this record is for pull request 910 only.",
  "changeRequest": {
    "provider": "github",
    "id": "910",
    "url": "https://github.com/marzigo/marzigo/pull/910",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-375-undo",
    "title": "THECMO-375: Undo a published website change",
    "updatedAt": "2026-12-29T13:41:05Z",
    "mergedAt": "2026-12-29T13:41:03Z",
    "closedAt": "2026-12-29T13:41:03Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-375-PART-3: Undo a published website change, and a switched-off owner approval for build files

## Summary
<!-- engineering-memory:summary:start -->
Owners can ask their AI to undo a website change that is already live: Marzigo drafts what was there before, and it goes live on one yes. Reported by: Sadia Saleh.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sadia Saleh could not get a safe website change through Marzigo, because all setup files were locked. One reason for the lock was that a published change had no way back, so any mistake stayed until a person fixed the code.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
A published change kept its edits but nothing could turn them round, and the owner had no safe way to allow a change to how the website is built.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1440: site.rollback drafts the undo of one published change and needs no yes of its own; the normal publish yes makes it live. Work that others did since stays, and when someone worked at the same place nothing is drafted.
- D1440: an owner can allow a change to package and build files with a tap on a signed link, before the draft is made. It is switched off everywhere (switch site.build_files), as Himesh decided on 2026-12-29.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. site.rollback, with an undo of an undo, pictures and other files that go back by their id, and redirects that are taken out again.
2. The switched-off owner approval for build files. The yes covers exactly the files it named.
3. Review (Claude Opus, high): 2 P1, 5 P2 and 3 P3, then one more P1 and two P3 in the recheck. All fixed.
4. CI found that two undos asked for in the same second got one branch name, so the second ask failed. Each undo now has its own branch name.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site/undo.ts and build-files.ts (new), service.ts, store.ts, text.ts; the approval rules; apps/app/src/tools/site.ts; the marzigo-website skill; the site.rollback contract.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub CI on c20b5d099 (runs 52527426180 and 52530281114): the check job (typecheck, lint, tests, build), Preview, MCP Inspector and e2e all passed.
- Independent review (Claude Opus, high) with two rechecks: every finding closed. The branch name fix and two test corrections after it were checked by CI only. No tests ran on the laptop.
- Not checked: an undo on a real website, and the approval for build files with the switch on. A person tries both on staging.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T18:07:29.5035077+05:00 — Task claimed.
- 2026-12-29T18:07:30.8835969+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T18:07:32.5428887+05:00 — Task rebound: The work is on feat/thecmo-375-undo in the existing worktree.
- 2026-12-29T18:08:08.3534196+05:00 — Draft pull request 910 has all review fixes and main merged in (f06142d07). Waiting for CI.
- 2026-12-29T18:40:54.6551564+05:00 — Pull request 910 is green and is being merged into main. It is on staging after that and is not released. The switch site.build_files stays off.
- 2026-12-29T13:41:03Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Part 3 of THECMO-375. Part 1 was marzigo/marzigo#904, part 2 is marzigo/marzigo#907. Until part 2 merges, its commits show here too.

## What changed

- **Undo.** A business can ask its AI to undo a published change on a website kept on GitHub. `site.rollback` takes the change and makes a normal draft that puts back what was there before. It has its own preview and the owner's one yes, so an undo never goes live unseen.
- **It takes back that one change only.** Later work on the website stays, in the same file too. When someone changed the same place again, nothing is drafted, and the reply gives the AI the old words to ask the owner about.
- **Pages, redirects and an undo of an undo** work the same way. An added picture file stays, because another page can show it by now.
- **Safety check.** An undo that takes a page or a redirect away must leave the main pages open on the preview, a page the home page links to by now included.
- **Built, and switched off everywhere:** an owner may allow a change to the files that decide how the website is built (packages, the host's settings, the Astro settings, headers). The host runs those files as soon as a draft exists, so the owner says yes on the signed confirm link before the draft, and again from pictures before it goes live. While the switch is off, these files are refused as they are today.

Decision D1440.

## How to test

1. On a test website linked through GitHub, publish a small text change.
2. Ask the AI: "Undo the change you just made to our website."
3. Read the draft and open its preview: the old text is back there, and the live website still has the new text.
4. Say yes. The live website has the old text.

Tests: `packages/core/test/site/undo.test.ts`, `packages/core/test/site/build-files.test.ts`, `apps/app/test/github/site-tools.test.ts`, and the skill's eval cases.

## Plan updates

- `site.rollback` moves from planned to released, with its own input (`change_id`). It is free.
- `site.write` takes the usual `approval` argument, used only by the switched-off part.

## Follow-ups

- A person tests an undo on a real test website on staging, then the build files with the switch on there (`release_flag` row `site.build_files`).
- `.npmrc` can hold a key and is not on the locked list. That was so before this change too.
- Going back to a day or a version, and undoing work done outside Marzigo, are not built.

No screen changed. No price changed.

<!-- engineering-memory:change-description:end -->
