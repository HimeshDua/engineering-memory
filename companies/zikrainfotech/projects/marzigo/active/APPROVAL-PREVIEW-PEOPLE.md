<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "APPROVAL-PREVIEW-PEOPLE",
  "title": "Remove people from old approved previews after 30 days",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/approval-preview-people",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/adoring-liskov-f66ab8",
  "claimId": "95ae0eeb-b2b3-4788-a09b-0d1fc75f4317",
  "startedAt": "2026-12-28T23:43:25.8334713+05:00",
  "updatedAt": "2026-12-29T14:21:17.3043583+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to CONTACT-DELETE-OUTREACH in another database: it cleans the stored preview of used approvals in cmo-core. No active task touches approvals/store.ts.",
  "changeRequest": {
    "provider": "github",
    "id": "897",
    "url": "https://github.com/marzigo/marzigo/pull/897",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/approval-preview-people",
    "title": "Old approvals no longer keep people's names, addresses and messages",
    "updatedAt": "2026-12-28T19:08:21Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# APPROVAL-PREVIEW-PEOPLE: Remove people from old approved previews after 30 days

## Summary
<!-- engineering-memory:summary:start -->
Old approvals no longer keep the names, addresses and message text of people a business messaged, merged or deleted: they are removed 30 days after the ask.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A used approval is kept for good with the preview the person saw, so a deleted contact stayed readable in it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
purgeApprovals cleared only the encrypted arguments of used approvals, never preview_json.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1422: 30 days, chosen by the owner. The approval row, its counts, price and the words of the yes stay.
- A list of fields that stay, so a field a tool adds later is removed by default.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/approvals/people.ts, store.ts, list.ts; schedule/housekeeping.ts; the contacts.delete preview line.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent read-only review: no fault in the cleanup. Two test mistakes found and fixed in 7a9ee7b75. No tests, typecheck or lint have run; CI runs them after the push.
- CI check job (typecheck, lint, all tests, build) passed on draft PR 897 at 78c3e3564, first run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T23:43:25.8334713+05:00 — Task claimed.
- 2026-12-28T23:43:26.7134464+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T23:43:51.7117169+05:00 — Task rebound: The desktop session may edit only its own worktree
- 2026-12-28T23:48:00.5626741+05:00 — Committed locally as b9ebf867f on fix/approval-preview-people, on top of PR 892. Independent review running. Not pushed: waits for the owner's yes.
- 2026-12-28T23:52:27.1509152+05:00 — PR 892 merged. Latest main merged into fix/approval-preview-people (cf71149c5). Ready to push; waits for the owner's yes to open a draft PR.
- 2026-12-29T00:08:34.7498067+05:00 — Draft PR 897 opened on the owner's yes, head 78c3e3564. CI check job running. Marking it ready and merging are not approved yet.
- 2026-12-29T14:21:17.3043583+05:00 — PR 897 marked ready. The owner approved the merge once every check is green. Before the release: the first daily run cleans every used outreach and contact approval older than 30 days and cannot be undone.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A used approval is kept for good, with the preview the person saw. So a deleted contact's name, address and message text stayed readable in it.

Now the daily cleanup removes them 30 days after the ask (D1422).

- **Covered:** approvals of `outreach.*` and `contacts.*` tools, and of `schedule.create` and `schedule.watch` around one of them.
- **What stays:** who said yes and when, the tool, the price and the number of people. The words the person typed with the yes also stay, as the record of consent.
- **Other approvals:** their previews do not change.
- **How:** the cleanup keeps a fixed list of fields (`packages/core/src/approvals/people.ts`). A field a tool adds later is removed until someone lists it.
- **Timed jobs:** a job set for later than 30 days still runs. Its check reads the approval's hash, price and yes, and never the preview.
- **Contact delete:** the list shown before the yes now says the preview loses these details after 30 days.

No migration.

## Before the release

The first daily run in production cleans every used outreach and contact approval older than 30 days. It cannot be undone.

## How to test

CI runs the new tests:

- `packages/core/test/approvals/people.test.ts`: which fields go and stay per tool, newer approvals and other tools unchanged, more rows than one round holds.
- `packages/core/test/schedule.test.ts`: a timed send still passes its approval check after the cleanup.
- The outreach and contacts tests in `apps/app/test/tools/`: the real previews of an email, a timed email, a direct message, a text, a call, a delete and a merge hold nobody after 30 days.

## Screenshots

None: no screen changed.

## Follow-ups

- A timed job keeps its own copy of the message text (`scheduled_job.args_json`) after it has run.
- Used approvals of `email.send` and `social.reply` keep the address or text.

Both are older than this change and have their own task.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801076900&installation_model_id=444514&pr_number=897&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F897&variant=show_it_working&signature=d2527b36ef6e01b30d6e918cd34ac9bef35bc420b2a0f4622ce61c71aee99b0b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/897?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
