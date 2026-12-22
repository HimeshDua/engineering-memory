<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-328",
  "title": "Check which version our Plunk email server runs",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-328-plunk-version",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-328",
  "claimId": "bda7cee8-c90f-4f72-9d8d-83dbf76cc2fb",
  "startedAt": "2026-12-22T21:54:04.4058731+05:00",
  "updatedAt": "2026-12-22T23:39:41.3914019+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Read-only version check and migration plan. No active task or open PR touches Plunk: PRs 537 and 599 are site edits and connect links, and THECMO-296 (Plunk templates) is merged and completed.",
  "changeRequest": {
    "provider": "github",
    "id": "839",
    "url": "https://github.com/marzigo/marzigo/pull/839",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "chore/thecmo-328-plunk-version",
    "title": "THECMO-328: Move the Plunk code to v0.20",
    "updatedAt": "2026-12-22T17:53:40Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-328: Check which version our Plunk email server runs

## Summary
<!-- engineering-memory:summary:start -->
Connecting an email account now checks the key can send and names a limited, revoked or expired key; Marzigo's Plunk code moved from 0.16 to v0.20 (part 1 of 4). Our Plunk server runs v0.20.0, new enough for automation emails.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 818 (released in v0.2.103 on 2026-12-21) made Plunk send automation emails itself and asked for a server version check first; no record showed it was done. Marzigo's Plunk client is still written for 0.16.0.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Plunk 0.20 added limited API keys and new error codes, and 0.19 started sending bounces with no type. The client, written for 0.16, knew none of them, and setup never asked whether a key could send.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Version verdict: new enough. The public /config has authProviders.authentik (only in v0.20.0 source), the dashboard holds text from 2026-12-11 commits, and /config lacks the mcp field added 2026-12-20. Inferred, since the server prints no version number.,No server upgrade ticket is needed.,Migration order: 1 speak v0.20, 2 remove the old send path, 3 drop its columns and table in a later release, 4 respect a Plunk snooze if the owner agrees.,The consent callback, owner webhook steps, the minute clock for schedules, three text-matched refusals and self-paging of the sent feed look old but stay.
- D1346: setup asks with an empty POST /v1/send, which Plunk refuses on the key first and the body second, so it can never send.
- D1346: a limited key is refused and never worked around; a spent email limit is a refusal, so nothing retries it.
- The work ships as four pull requests: part 1 D1346 (PR 839), part 2 D1348 removes the old webhook send path, part 4 D1349 respects a snooze, part 3 D1350 drops the old columns and table.
- Part 3 must stay a draft until a release with part 2 is live: the release applies migrations before traffic moves, and the older code still reads those columns.
- A snooze is a dated pause in its own contacts table, contact_email_pause, and never an opt-out. A row on the suppression list would be copied onto the person for good.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Limited, revoked and expired keys and a spent email limit each get their own message.
2. Setup refuses a key that cannot send, and a first setup that hits a limited key keeps nothing.
3. Disconnect works with a limited key, so it can be swapped.
4. A bounce with no type is recorded as a hard bounce.
5. A send refused for the email limit no longer turns the contact Plunk made into an opt-out (older bug, found in review).
6. email_stats names a limited key instead of a missing campaign.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/plunk, packages/core/src/email, apps/app/src/email/routes.ts, packages/testing/src/handlers/plunk.ts, packages/db core email tables, docs/runbooks/email-plunk.md and supplier-check.md (planned, not changed yet)
- Changed in PR 839: packages/adapters/plunk/index.ts, packages/core/src/email (index, sending, form-leads), apps/app/src/email/routes.ts, apps/web/src/pages/email-connect.tsx (help text), packages/testing/src/handlers/plunk.ts, docs/runbooks.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Production read-only totals on 2026-12-22: 13 active Plunk projects, all in direct mode on our server, 0 managed; 2 automations, both webhook mode and off; 0 plunk_automation_recipient rows.,Staging read-only totals on 2026-12-22: no Plunk projects and no automations.,Compared the client with Plunk source v0.16.0 to v0.20.0. No tests ran and no code changed. No test email, contact or automation was created on the server.
- 472 tests in nine files that use the Plunk fake passed locally on the final code; new tests failed before their fix.
- Typecheck passed for adapters, testing, core, web and app; the app was not typechecked again after the review fixes. Lint has no errors.
- One independent read-only review: four gaps and one wrong comment, all fixed.
- Not done: no live email, no key tried on a real Plunk server, no e2e.
- Part 2 review: no bug, two test gaps closed. Part 4 review: one rare missed unsubscribe after a snooze fixed, outreach and CRM covered by tests.
- PR 839: check job, Preview, MCP Inspector and e2e (6 tests) all green on 80a086bcc before the merge.
- PR 841 (part 2): check job, Preview, MCP Inspector and e2e (99 passed, 9 skipped) all green on 38740f734 before the merge.
- PR 843 (part 3): draft check job green on b9348d40c. Held until a release with part 2 is live.
- PR 842 (part 4): check job (one rerun after an unrelated website audit test timed out on a slow runner), Preview, MCP Inspector and e2e (106 passed, 9 skipped) all green on 1879ff043 before the merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T21:54:04.4058731+05:00 — Task claimed.
- 2026-12-22T21:54:05.2563773+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T21:58:29.5101264+05:00 — Version check done and migration plan written in .tmp/plans/2026-12-22-plunk-0-20-migration.md; waiting for the owner's go-ahead on part 1.
- 2026-12-22T22:00:07.3919833+05:00 — Overview artifact created (private): https://claude.ai/artifact/71RfUWcLnnAeCqVDNAXhWa
- 2026-12-22T22:38:07.5995449+05:00 — Part 1 pushed as draft PR 839. Waiting for CI. Owner rule: no local tests, CI runs them. Next: part 2 removes the old webhook send path.
- 2026-12-22T22:52:18.8215936+05:00 — Parts 2, 3 and 4 are built and committed on their own branches: chore/thecmo-328-remove-old-send-path, chore/thecmo-328-drop-old-columns, feat/thecmo-328-plunk-snooze. Typecheck and lint pass. Tests run in CI only.
- 2026-12-22T22:56:47.8068825+05:00 — The snooze decision is D1353, not D1349: another branch had D1349 first.
- 2026-12-22T22:56:50.1689506+05:00 — Part 2 is draft PR 841 and part 4 is draft PR 842. Part 3 (chore/thecmo-328-drop-old-columns) is built and in review; it opens as a draft and waits for a release with part 2.
- 2026-12-22T22:56:52.0943744+05:00 — Owner said on 2026-12-22 to merge each part when all its checks are green. Part 3 still needs his yes for a release first.
- 2026-12-22T23:01:38.0272813+05:00 — Part 1 (PR 839) merged on 2026-12-22 as 928002d1e. Part 3 is draft PR 843 and stays a draft until a release with part 2 is live.
- 2026-12-22T23:01:40.2979428+05:00 — Part 3 review: a save during its rollout could leave a live automation off in Plunk and on in Marzigo. Fixed in part 2 (PR 841): saving an existing automation names no column part 3 drops.
- 2026-12-22T23:39:41.3914019+05:00 — Parts 2 (PR 841, 8a94902e0) and 4 (PR 842, 3f5d97daa) merged on 2026-12-22. Next: a release after v0.2.104 with them, on the owner's yes. Then part 3 (PR 843): merge main in, give the migration a new number if 0104 is taken, mark ready, merge when green.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Marzigo's Plunk code was written for Plunk 0.16.0. It now matches v0.20.0, the version our own server runs, and still handles older servers from 0.16.0 on (D1346).

| Case | Before | Now |
|---|---|---|
| A key that cannot send | Could connect, then every send failed | Refused while connecting, with "make a key with Full access" |
| A revoked or expired key | "Plunk refused the project key" | The message says which one it is |
| The project's email limit is spent | "Plunk is busy", try again | Says the email limit is reached |
| A bounce with no type (Plunk 0.19 and later) | The callback was refused and the bounce was lost | Recorded as a hard bounce |
| Disconnecting a limited key | Failed, so the key could not be swapped | Works, as for a revoked key |

Connecting checks sending with an empty `POST /v1/send`. Plunk refuses it on the key first and on the missing fields second, so it can never send an email.

Three more fixes came out of the review:

- **False opt-out, older than this change.** Plunk makes a new recipient, unsubscribed, before it checks the email limit. Marzigo could then read that contact as an opt-out. It now notes the contact as its own.
- **A first setup that hits a limited key keeps nothing**, so a full key connects at once.
- **`email_stats` names a limited key** instead of saying "There is no campaign with that id".

No migration. The connect page's help text now asks for a secret key with full access.

## How to test

1. In Plunk 0.20, make a key with no permission to send emails. Connect it: Marzigo refuses it and asks for a key with Full access.
2. Connect a key with Full access: it connects.
3. Revoke a key in Plunk, then connect it: the message says it was revoked.

Tests cover each row above, the empty send, and the opt-out fix for both `email_send` and form confirmations.

## Screenshots

Not captured. One line of help text changed on the Plunk connect page, and its e2e test checks it.

## Not run

- No live email was sent, and no key was tried against a real Plunk server. The behavior comes from Plunk's v0.16.0 to v0.20.0 source.
- e2e runs on the Preview once this is ready for review.

## Follow-ups

1. Remove the old webhook send path for automations.
2. Drop its columns and table in a later release.
3. Decide whether to respect a contact's snooze in Plunk. Marzigo records it as an unsubscribe today.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800552986&installation_model_id=444514&pr_number=839&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F839&variant=show_it_working&signature=bac8cf563656f6282dc99fda635e3ecf5f26d442966e6bc01d9641546b5038fd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/839?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
