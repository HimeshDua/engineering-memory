<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-388",
  "title": "Remove this line from AI Conversation",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-388-remove-composer-small-print",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-388",
  "claimId": "85398a27-4194-4a3d-934f-6210eb59cea9",
  "startedAt": "2026-10-12T18:57:26.8260122+05:00",
  "updatedAt": "2026-10-12T19:03:04.9977621+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Possible/historical matches are other AI chat and settings work; this only removes the composer small print",
  "changeRequest": {
    "provider": "github",
    "id": "305",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/305",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-388-remove-composer-small-print",
    "title": "fix(web): remove the small print under the AI chat composer (SDEV-388)",
    "updatedAt": "2026-10-12T13:59:52Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-388: Remove this line from AI Conversation

## Summary
<!-- engineering-memory:summary:start -->
The AI chat composer no longer shows the privacy and patient-identifier small print under the input.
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
- chat-ui test 31 pass; tsc clean; biome clean on edited files; make rebuild-web healthy.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-12T18:57:26.8260122+05:00 — Task claimed.
- 2026-10-12T18:59:59.4123476+05:00 — Removed composerSmallPrint and the visibility prop; notice and reconnect message kept; tests updated; PR 305 opened against dev.
- 2026-10-12T19:03:04.9977621+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-388-after.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-388: remove the small print under the AI chat composer.

- The line "Private until you share it. Do not paste patient identifiers." no longer shows on the new-chat screen.
- The same line in an open conversation ("Private to you. …" / "Shared with the clinic. …") is removed too. The header's visibility control already says who can read the conversation.
- The composer still shows its notice when sending is closed (no clinic selected, history reconnecting).
- `ChatComposer` loses its now-unused `visibility` prop.

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (CI runs it)
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes (none needed)
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [x] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (header `@changes` updated)

- `bun test "src/app/(staff)/ai/tests/chat-ui.test.tsx"` → 31 pass, 0 fail
- `bunx tsc --noEmit -p apps/web` → clean
- `bunx biome check --diagnostic-level=error` on the 3 edited files → clean
- Local `make rebuild-web` → summit-web healthy, old string absent from the container

## Architecture and security impact

UI copy only. No data, auth, or tenancy change. The patient-identifier reminder is gone from the composer; if we still want that guidance, it should live somewhere less repetitive (for example the assistant's onboarding).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/305?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794405591&installation_model_id=432349&pr_number=305&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F305&signature=488a0e31511b2c8dea291886ffb823beb67dac1025eecc80c923c09691791bae"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
