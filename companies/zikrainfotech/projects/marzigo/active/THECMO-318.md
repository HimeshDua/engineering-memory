<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-318",
  "title": "Several accounts: rename, main, on or off, and turn it on in production",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-318-account-controls",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-318",
  "claimId": "7108f0f8-814a-45e6-bd4a-fdc6162eb77c",
  "startedAt": "2027-01-01T18:41:40.9096893+05:00",
  "updatedAt": "2027-01-01T14:36:21Z",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-320 built the engine and is closed; this adds the account controls and the production switch. Himesh took it from Maryam on 2027-01-01.",
  "changeRequest": {
    "provider": "github",
    "id": "974",
    "url": "https://github.com/marzigo/marzigo/pull/974",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-318-account-controls",
    "title": "THECMO-318: Name each account, pick the main one, and turn several accounts on",
    "updatedAt": "2027-01-01T14:36:21Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-318: Several accounts: rename, main, on or off, and turn it on in production

## Summary
<!-- engineering-memory:summary:start -->
Owners can connect several accounts of one app, name each one, pick the main one, and turn any of them off for their AI. It reaches customers with the next release.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Several accounts (THECMO-320) was live but off in production, and no screen let an owner rename an account, pick the main one, or turn one on or off.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1526: a second Slack, Google, Cloudflare or GitHub account is open in every environment by the code default; a release_flag row with released 0 still closes one connector; ads stay off.
- D1527: the main account of several stays on; settings show on the app page, the account page, and the GitHub, Cloudflare and Google screens.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Quick account changes wait in one queue, in click order; none is dropped.
2. 2. A refused change reads the account list again.
3. 3. Focus moves to Rename after Make main on the account page.
4. 4. The switch no longer repeats the account name as page text, which broke a test selector.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI on 4ddd9369a: typecheck, lint, tests and build passed; e2e on the Preview passed 322, skipped 5 that need a local database.
- A Claude Opus reviewer found four real screen problems, all fixed; the fixes were not reviewed again. Codex did not review (usage limit).
- Not tested: two real accounts of one app on staging, for Slack, Google, Cloudflare and GitHub. A person owes this before the release.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T18:41:40.9096893+05:00 — Task claimed.
- 2027-01-01T18:41:42.8148967+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T18:51:30.6834640+05:00 — Himesh asked for this PR on 2027-01-01. Maryam is assigned the ticket in Projects OS, with no branch or PR found.
- 2027-01-01T18:51:31.8341634+05:00 — PR 974 opened as a draft. Codex review failed (usage limit), so a Claude Opus reviewer runs in its place.
- 2027-01-01T19:37:05.7195008+05:00 — PR 974 is ready for review and green. Waiting for the merge decision, and a before and after screenshot.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Himesh asked to finish "several accounts" and turn it on. The engine shipped in #844 but stayed off in production, and no screen let an owner rename an account, pick the main one, or turn one off.

## What changed for people

| Before | Now |
|---|---|
| One Slack, Google, Cloudflare or GitHub account in production | Several of each, with the next release |
| Two accounts had no way to say which one the AI uses | Make one the main account |
| An account was connected or gone | Turn it off for the AI and keep it connected |
| The account kept the name its app gave it | Give it your own name, and say that name to the AI |

The controls are on the app's page, the account's own page, and the GitHub, Cloudflare and Google screens. Owners and admins change them. Members and viewers see which account is main and which is off.

A line under the accounts says what happens when a request names no account, for example "When you don't say which account, your AI uses Larkspur team, so it stays on."

## How it works

- **On by default (D1526).** The switch's default is now on in every environment. Every Worker has run the engine since v0.2.105. A `release_flag` row with `released` 0 still turns one connector off at once.
- **The main account of several stays on (D1527).** With it off, every request that names no account would stop. Making another one main frees it.
- **Ads stay off.** A second login of one ad network still needs its staging test (D1365).

## How to test

1. On staging, connect two Slack workspaces.
2. Open Connections, then Slack. Rename one, make it main, and turn the other one off.
3. Ask your AI to send a Slack message and name no account. It uses the main one.
4. Ask it to use the account that is off. It says the account is off.

## Before a release

Nobody has connected two real accounts yet. One person does steps 1 to 4 on staging, for Slack, Google, Cloudflare and GitHub.

No Worker may be rolled back past v0.2.105: older code ends the second account.

## Follow-ups

- A second login of one ad network, after its staging test.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+rapid+account+changes+land+in+click+order&expires=1801403456&installation_model_id=444514&pr_number=974&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F974&variant=claim&signature=c0700d0ef014fafeab9a8b94eaf29cb3da7c65c481d7507fb0f68692eb60669d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IHJhcGlkIGFjY291bnQgY2hhbmdlcyBsYW5kIGluIGNsaWNrIG9yZGVyIixudWxsXQ.6288c0237c2d11d934fd67e73d210039/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IHJhcGlkIGFjY291bnQgY2hhbmdlcyBsYW5kIGluIGNsaWNrIG9yZGVyIixudWxsXQ.6288c0237c2d11d934fd67e73d210039/light.svg"><img alt="Prove that rapid account changes land in click order" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IHJhcGlkIGFjY291bnQgY2hhbmdlcyBsYW5kIGluIGNsaWNrIG9yZGVyIixudWxsXQ.6288c0237c2d11d934fd67e73d210039/dark.svg" width="367" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/974?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
