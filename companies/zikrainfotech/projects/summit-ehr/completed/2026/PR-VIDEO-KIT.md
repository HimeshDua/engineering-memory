<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PR-VIDEO-KIT",
  "title": "Review needed: local PR video tooling",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "dev",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "e5b55e87-404d-454a-bc29-6a11ba39831d",
  "startedAt": "2026-10-16T20:53:04.2591187+05:00",
  "updatedAt": "2026-12-29T22:26:40.5291817+05:00",
  "completedAt": "2026-10-21T15:31:23.4848438+05:00",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Adopt the existing PR video implementation into one review handoff from the registered primary checkout. PRs 355-359 are its intentional split; PRs 360 and 254 and SDEV-285 are unrelated work. The recording clone and split checkout have no uncommitted changes, and no existing PR video task record was found.",
  "changeRequest": {
    "provider": "github",
    "id": "349",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/349",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "codex/pr-video-tooling",
    "title": "[Umbrella — do not merge] Add one-command local PR video tooling",
    "updatedAt": "2026-11-18T17:33:56Z",
    "mergedAt": null,
    "closedAt": "2026-11-18T17:33:56Z"
  }
}
engineering-memory:metadata:end -->

# PR-VIDEO-KIT: Review needed: local PR video tooling

## Summary
<!-- engineering-memory:summary:start -->
PR video reviews now fail early on missing Docker host networking, retain outcome captions, use plans from the correct run, and avoid macOS port, path and installer cleanup failures.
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
- Review the five ownership areas separately. The first four PRs require regular merge commits while downstream branches depend on them; only the final setup PR may be squashed.
- Keep PR-specific tests, synthetic data, credentials, generated videos and client state local and ignored. Testing and product fixes stay separate. No merge is authorized.
- Review gaps before wider team rollout: a reliable six-minute run, physical macOS and ARM checks, and desktop-client pilots remain unproven. The earlier successful PR 327 cycle took 8 minutes 56 seconds.
- Threat model is honest mistakes on a developer laptop with synthetic data; attack-style checks removed, PR head, backend fingerprint and frozen evidence checks kept.
- Fixed local origin http://localhost:3100 in Medplum config, seeded browser client and API SUMMIT_ADDITIONAL_WEB_ORIGINS replaces the origin-rewriting bridges.
- Keep the pinned Node 26 download because Summit hosts need only Docker and git; require gh on PATH instead of downloading it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fixes pushed to PRs 356-359: signed-URL bridging with original Host and bytes; passed assertions required per final scenario attempt; separate upload with retry receipts and fresh description reads; documented remaining limits.
2. Skill tracked once in .agents/skills/summit-pr-video with a .claude symlink; edits no longer block setup.
3. Sessions use the fixed origin, hardlinked web install, boundary-only mistake checks, redacted stderr and adapter errors, and early profile/proof validation.
4. New prepare/record flow with auto caption plan and single-container export; hosted re-download, gh download, shims and version strings removed.
5. Kit tests run in CI through test:unit; README and skill rewritten; VERIFICATION and NOTICE moved out of the repository.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- The split verification passed 100 targeted Node tests, three local-command contract tests, targeted lint, shell syntax and whitespace checks. Independent review found no actionable findings. No browser tests or video recordings were rerun for the mechanical split.
- All 37 tooling file contents and modes match umbrella efe4fb9f07f4b7e3c6ba93668e578cc8ccf9f539. Other files match dev 52708f765ffaa1b9ee1a02acb5998cec76068564. The split preserves Summit blue video bands and the reduced header/footer height.
- Live GitHub verification at handoff confirmed PRs 349 and 355-359 are open and unmerged, and both validate and check jobs succeeded on each current head. Each split PR has one commit and only its assigned files.
- Review-fix verification: 109 targeted PR-video Node tests and 3 local-command Bun tests passed. Targeted Biome and whitespace checks passed. Independent Claude Sonnet review and final lead rereview found no actionable bugs. No real Docker/browser or live upload was run. CI was still running on updated branches at handoff.
- Kit tests 46/46 under node --test and bun test; stack tests for compose, Medplum bootstrap and Makefile pass; biome lint clean on edited files. Not run live yet.
- Kit tests 48/48 under node --test and bun test; biome lint clean on scripts/pr-video; git diff --check clean; no live serve/record/publish run
- Per-branch checks: kit tests 6, 13, 27, 43, 49 pass under node and bun; stack tests 33 (layer 2) and 36 (layer 5) pass; biome lint clean on each layer
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-16T20:53:04.2591187+05:00 — Task claimed.
- 2026-10-16T20:53:39.2249613+05:00 — Ready for lead review. Review in order: recorder https://github.com/Summit-EHR/summit-ehr/pull/355; sessions https://github.com/Summit-EHR/summit-ehr/pull/356; data and evidence https://github.com/Summit-EHR/summit-ehr/pull/357; video and upload https://github.com/Summit-EHR/summit-ehr/pull/358; setup and skills https://github.com/Summit-EHR/summit-ehr/pull/359.
- 2026-10-16T20:53:39.8269706+05:00 — Umbrella https://github.com/Summit-EHR/summit-ehr/pull/349 remains open for whole-diff reference and must not merge. All five split PRs remain open and unmerged.
- 2026-10-16T20:53:40.5486342+05:00 — Shared visual guide: /home/hems/projects/summit-ehr/.tmp/diagrams/pr-video-team-guide.html. This is the earlier packaged-kit guide, before the repository setup and PR split; review its accuracy against current setup before sharing it as current installation guidance.
- 2026-10-16T20:59:47.9722134+05:00 — Task rebound: User requested fixes, commits, pushes and re-review of existing PR video stack 355 through 359.
- 2026-10-16T21:10:19.5529978+05:00 — Fixed review findings across stack 355-359: signed storage bridge, per-scenario assertions, and upload-before-description update with retry receipts. User chose description publication and accepted documented final read/write race. Targeted regressions pass; independent Claude review is running before commits.
- 2026-10-16T21:15:05.9541409+05:00 — Committed and pushed without rewriting history: PR356 be88db33d, PR357 19ae33bf9, PR358 36e235799, PR359 6780f51e9. PR355 unchanged. All five heads confirmed on GitHub and mergeable. Umbrella PR349 preserved. Final description read/write race remains by explicit user choice; JSON above 10MiB is not rewritten.
- 2026-10-19T16:43:08.2432570+05:00 — Resumed after cross-family review: simplify the kit (fixed local origin, mistake-only checks, prepare/record/publish flow).
- 2026-10-19T17:00:25.8509007+05:00 — Simplification committed on codex/pr-video-tooling (657df293d, cc6fea9e5, 290d055c2); not pushed; stack PRs 355-359 need re-splitting.
- 2026-10-19T17:07:34.5913081+05:00 — Fixed 4 Codex review findings on the umbrella (commit 1562205e8): stopped or dead sessions fail verify, re-renders get a new upload, Ctrl+C removes containers, JSON tokens and web logs are redacted
- 2026-10-19T17:07:55.4813676+05:00 — Handoff: umbrella codex/pr-video-tooling has 5 unpushed commits; stack PRs 355-359 need re-splitting; live run needs make setup then make down && make up for port 3100
- 2026-10-19T17:29:06.0574805+05:00 — Merged the 2026-10-16 remote umbrella commits (already covered by the rewrite), ported the placement test, pushed umbrella codex/pr-video-tooling at 2430b71b0; no PR merged; stack PRs 355-359 still need re-splitting
- 2026-10-19T17:37:12.2930474+05:00 — Re-split the umbrella into stack PRs 355-359 by dependency (recorder; sessions + port 3100; evidence + media; workflow + publish + clients; setup + skill + CI) with merge-forward commits, no force-push; tip kit equals umbrella; a misplaced layer-5 commit on 04 was reverted (d8d82d50f)
- 2026-10-19T19:07:07.0299570+05:00 — Task resumed.
- 2026-10-19T19:12:14.5465821+05:00 — PR 361 first live record: 6 runs to a clean 27s video; causes were a blocked login origin, cold /ai compile, toast repeating names, mid-clip reload, too-fast pacing, raw regex captions
- 2026-10-19T19:12:17.8576403+05:00 — Kit improvements (uncommitted on codex/pr-video-05-setup): port check + run ports, warm-up, session source cleanup, stack-root backend check, clip start at first step end, caption overlap and wording, contact sheet per export, templates and skill rules
- 2026-10-19T19:12:21.2698007+05:00 — Checks: scripts/pr-video node --test 61/61 and bun test 61/61; biome clean; live run ports matched the stack; real export produced the contact sheet
- 2026-10-19T19:18:30.8798533+05:00 — Codex review of kit improvements found 5 real issues (trusted record.dir, warmPages backslash host, prune race, failed-first-step trim, login probe fail-open); all fixed, plus clip-start rounding from the recheck. 65/65 node and bun tests, lint clean.
- 2026-10-19T19:25:06.6258108+05:00 — Kit improvements committed as 80532606f on codex/pr-video-05-setup (not pushed); journey page extended with 8 technical tabs in .tmp/diagrams. Awaiting user on push target, PR 361 publish, global skill update.
- 2026-10-19T22:46:19.3964751+05:00 — Live-run fixes 80532606 pushed to #359 and cherry-picked onto umbrella #349 as a00fa26b; both PR bodies updated; 65 kit tests pass on the umbrella
- 2026-10-19T22:47:29.5705919+05:00 — Change-request branch mismatch accepted: Task covers the umbrella plus its split stack; the record is bound to umbrella PR 349
- 2026-10-20T15:27:44.7947433+05:00 — Resumed to fix the audit findings: unsafe PID-based stop, concurrent serve ownership, duplicate scenario coverage, and inconsistent backend classifiers. Changes stay in their owning split layers and merge forward without rewriting history; umbrella will receive the same final kit.
- 2026-10-20T15:36:53.2641226+05:00 — Audit fixes implemented in their owning layers with failing-then-passing regressions. Independent Claude Sonnet review approved; its low finding about queued startup stop is documented and tested. Integrated kit tests pass 71/71 with no skips; pinned Biome check passes all six changed modules/tests. Manual integration preserved custom ports and warmPages; focused follow-up review is in progress. No live Docker/browser/publish or full project gate was run.
- 2026-10-20T15:40:51.3825917+05:00 — Completed audit fixes and pushed existing PR branches without rewriting history: PR356 c43ec4e2a, PR357 b87b44614, PR358 c424ba439, PR359 da0b6d1c3, umbrella PR349 353e208ee. PR355 unchanged. Independent Claude integration review approved with no remaining actionable findings and reran 18 targeted tests. Original three medium and one low findings are resolved; follow-up low startup-stop clarity is documented and tested. Umbrella kit matches the 71-test verified top exactly. PR descriptions updated; nothing merged.
- 2026-10-20T15:41:23.1984754+05:00 — Change-request branch mismatch accepted: Review fixes span the existing stack; PR349 remains the umbrella record.
- 2026-10-20T23:06:33.9931597+05:00 — Status 2026-10-20: umbrella 349 and split PRs 355-359 all open, none merged, all pushed, worktrees clean. Waiting for human review; merge order 355 to 359.
- 2026-10-20T23:06:59.4080673+05:00 — Added the requested visual walkthrough https://claude.ai/artifact/7eWVnbBP8nKVrFq7PuG1qN at the top of PR349 and PR355-359 descriptions. Read back every body and verified the existing description was preserved exactly. Description-only change; no code tests run.
- 2026-10-20T23:07:39.3339078+05:00 — Change-request branch mismatch accepted: PR349 remains the umbrella record for this existing stack.
- 2026-10-20T23:09:35.1534525+05:00 — Ready for review and merge (2026-10-20): audit fixes pushed and independently reviewed with no open findings; PRs 355-359 merge in order, umbrella 349 stays open.
- 2026-10-21T01:10:10.9366586+05:00 — Reviewed six current GitHub inline comments across PRs 356-359. Confirmed Docker host-network preflight, outcome-caption priority, record plan API removal, wildcard port detection, canonical-path test, and Node staging cleanup fixes. PR355 is merged; umbrella349 stays open.
- 2026-10-21T01:13:55.4026452+05:00 — Resolved and pushed all six GitHub feedback fixes in owning layers: PR356 077035f2a, PR357 06e447a5a, PR358 9df7713b9, PR359 d08d8e4bd, umbrella349 26c663c73. All80 kit unit tests passed without skips; targeted Biome and shell syntax passed; mocked first-install check proved staging cleanup. Sonnet5.5 medium independently approved lower-layer fixes and final setup scope. No live macOS/Docker Desktop or full build/typecheck run.
- 2026-10-21T01:15:33.9981878+05:00 — Change-request branch mismatch accepted: Umbrella PR tracks the stack; changes were pushed from its existing worktree.
- 2026-10-21T15:31:23.4848438+05:00 — Task closed as completed: User confirmed the audit and review-feedback work is done. Fixes were pushed and all six review threads resolved. Closing the memory task does not merge or close the umbrella PR.
- 2026-12-29T22:26:40.5291817+05:00 — Change request state refreshed: open to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
**Visual walkthrough:** [PR video: start to finish](https://claude.ai/artifact/7eWVnbBP8nKVrFq7PuG1qN)

## Umbrella review only — do not merge

Review and merge the split PRs in this order:

1. [#355 — Recorder and shared helpers](https://github.com/Summit-EHR/summit-ehr/pull/355)
2. [#356 — PR sessions at a fixed local origin](https://github.com/Summit-EHR/summit-ehr/pull/356)
3. [#357 — Frozen evidence and video export](https://github.com/Summit-EHR/summit-ehr/pull/357)
4. [#358 — One-command record and publish](https://github.com/Summit-EHR/summit-ehr/pull/358)
5. [#359 — Setup, skill and CI](https://github.com/Summit-EHR/summit-ehr/pull/359)

Use **regular merge commits for steps 1–4**, because each PR depends on the one before. Only step 5 may be squashed. Keep this umbrella open for whole-diff reference. Nothing has been merged.

---

Test one PR at its exact GitHub head and publish a short captioned video of it. After normal Summit setup:

```sh
make pr-video-setup
```

Then ask the assistant: "Use the summit-pr-video skill to make a video for PR 349."

## Flow

1. `prepare --pr N`: writes the review folder (profile, synthetic data adapter, tests).
2. Optional: `serve` plus the MCP tools to explore the PR live.
3. `record`: starts the PR web at `http://localhost:3100`, seeds and reads back synthetic data, runs the scripted tests, freezes the evidence and exports the video.
4. The assistant watches the video. `video --plan` changes captions or trims.
5. `publish`, only when asked: uploads the video into the PR description, below any "My wording:" section.

## What it checks

The checks catch honest mistakes, not attackers:

- The PR head does not change during a run.
- The shared backend does not change during a run (code under `apps/api/src`, `packages/core/src`, `bun.lock`, and the API and Medplum containers).
- Test inputs and the report do not change after the run; the video plan matches them.

## Simplified in this revision

- Three commands in place of many steps; the fixed origin replaces the CORS and storage bridges.
- Removed the `bin/` shims, the hosted re-download, version strings, dependency hashing and nonce checks.
- One tracked skill copy; real, redacted errors; hardlink installs (warm install 15.5 s → 2.4 s).
- Kit source ~3,450 → ~1,900 lines; tests 2,555 → ~1,130 lines. CI now runs the kit tests.

## Audit fixes

- Live session ownership replaces stored-PID checks. Concurrent `serve` starts cannot overwrite one another, and `stop` only contacts the live owner.
- Each scenario names a distinct test, and each report result can satisfy only one scenario.
- Preparation and profile validation share one backend-path classifier, including seed, local and migration scripts.
- Startup-stop behavior is documented and tested. Custom ports and page warm-up remain intact.

The fixes live in their owning split layers and flow forward through regular merges. This umbrella contains the same final kit as #359.

Verification: 71/71 kit unit tests passed with no skips; Biome checks passed all six changed modules/tests. Two independent Claude review rounds approved the fixes and their integration. These checks use mocked Docker/app startup and real temporary local control sockets. No live Docker/browser run, upload, full build or typecheck was performed for these audit fixes.

## Earlier verification

- 49 kit tests passed under `node --test` and `bun test` before the live run; Biome lint clean. Each split branch was checked on its own.
- Stack tests for compose, Medplum bootstrap and Make commands passed.
- An independent Codex review found 4 issues (stopped sessions passing checks, stale uploads after a re-render, containers left after Ctrl+C, missed token redaction). All are fixed and tested.
- A live `record` for PR #361 ran end to end; the video was checked, not published. Its fixes are in `80532606` (also on #359): a ports check, page warm-up, web-source cleanup, the right backend checkout, cleaner clips and captions, and a frames contact sheet. 65 kit tests pass.
- **Not yet run:** a live `publish`.

## Before the first live run

Run `scripts/pr-video/host.sh run ports` (or `doctor`). It says whether port 3100 is free and allowed by Medplum and the API. If not, run `make setup`, then `make down && make up`. `make setup` re-seeds, which resets seeded roles. macOS/ARM is still unproven.

## Review feedback fixes — 21 October

Resolved the six review comments across the stack: Docker host-network preflight, outcome-caption priority, current-attempt plans, wildcard port detection, canonical-path coverage, and Node download staging cleanup. The kit matches #359 exactly. Verification: 80/80 kit unit tests, targeted Biome, shell syntax and a mocked first-install cleanup check passed. Two independent review scopes approved; live macOS/Docker Desktop testing was not run.

<!-- engineering-memory:change-description:end -->
