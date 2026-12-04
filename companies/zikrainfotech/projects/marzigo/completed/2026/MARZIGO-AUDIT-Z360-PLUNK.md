<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-AUDIT-Z360-PLUNK",
  "title": "Connector audit fixes: Z360 and Plunk",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/z360-plunk-audit",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/z360-plunk-fixes",
  "claimId": "f99f1e9c-1fc9-470e-b13a-8cb7bfb2fee5",
  "startedAt": "2026-12-04T17:50:28.3930783+05:00",
  "updatedAt": "2026-12-04T14:05:21Z",
  "completedAt": "2026-12-04T14:05:21Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Fixes 2026-12-04 connector audit findings in Z360 outreach and Plunk adapter; PR 599 (connect links) and THECMO-187 records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "619",
    "url": "https://github.com/marzigo/marzigo/pull/619",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/z360-plunk-audit",
    "title": "Connector audit fixes: Z360 and Plunk",
    "updatedAt": "2026-12-04T14:05:22Z",
    "mergedAt": "2026-12-04T14:05:21Z",
    "closedAt": "2026-12-04T14:05:21Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-AUDIT-Z360-PLUNK: Connector audit fixes: Z360 and Plunk

## Summary
<!-- engineering-memory:summary:start -->
Plunk form-lead hand-offs and scheduled workflows start again, texts are rechecked for consent just before each send, and an empty Z360 reply is never a success.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Connector audit 2026-12-04: Plunk /v1/track refuses the secret key Marzigo sends; outreach.text checked consent once per batch; Z360 MCP empty replies read as success; contacts.import promised a Z360 import that always refused.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Plunk MSW fake accepted any key on /v1/track, so tests matched Marzigo's assumption instead of Plunk 0.16; SMS send loop reused the plan-time consent read; callMcp defaulted an empty body to {}.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D942 Plunk events through POST /events/track with the secret key and contact id,D943 per-send SMS consent and phone recheck; empty or envelope-less Z360 MCP reply is status_unknown or vendor_error,D944 contacts.import Z360 promise removed; email drafts take from; stats list shows held sends as scheduled; test_send wording
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Round 2: Plunk existing contacts tagged by id with PATCH /contacts/ID and data only; phone pin checked against the send plan; sorted list ids; MCP empty result refused; lost-reply test replays the batch
2. Round 3: failed local opt-out note retries without stateRead; empty or blank MCP content block refused; unreadable list refused before the ask; lost-reply fake runs the write once
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm contracts no drift; skills:check ok; tsc core, adapters, testing, catalog, app and app tests ok; biome clean on changed files apart from 4 lint hits already on main,vitest: adapters z360 37 passed; app outreach-z360, contacts, email, forms confirmation and platforms, admin queue-actions 486 passed; core outreach, email, forms, z360 344 passed
- Round 3: biome and tsc (app, adapters, core, testing) clean; vitest adapters z360 37, app outreach-z360, email, forms, inbox reply, z360-actions 474, app forms and outreach 238, core outreach and email 152, all pass
- Three Astra xhigh review rounds; declined items are listed in the PR 619 body
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T17:50:28.3930783+05:00 — Task claimed.
- 2026-12-04T19:05:37.3467319+05:00 — PR 619 merged with a merge commit after the check job passed on head 60fcf1ca; Preview, e2e and MCP Inspector did not run
- 2026-12-04T14:05:21Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Fixes from the 2026-12-04 connector audit for Z360 and Plunk.

**Plunk (D942, D944)**
- Events now go through `POST /events/track` with the secret key and the contact id. Plunk 0.16 takes only the public key on `/v1/track` and answered 401 to ours, so form-lead hand-offs (`form.lead`) and scheduled workflows could not start. The MSW fake passed it; it now refuses a secret key on `/v1/track` as Plunk does.
- `email.campaign_draft` takes `from` (a sender on a verified domain). The handler already read it; the schema refused it.
- `email.stats` lists a campaign Marzigo holds for a later send as SCHEDULED with its time, as the detail already did.
- `email.test_send` row and the campaign-launch skill say Plunk sends tests only to members of the business's Plunk project.

**Z360 (D943, D944)**
- `outreach.text` checks each person's text consent, do-not-contact, suppression and phone again just before their text, as the email path does. An opt-out during a batch stops the texts not yet sent.
- A Z360 MCP reply that is empty, or has no JSON-RPC result or error, is never a success: a write is `status_unknown`, a read `vendor_error`. A plain text acknowledgment stays a success.
- `contacts.import` no longer offers the Z360 import that always refused. The field stays, so no client breaks.

## How to test
- `pnpm test --filter @cmo/adapters` (z360.test.ts), and in apps/app: `test/tools/outreach-z360.test.ts`, `test/tools/contacts.test.ts`, `test/email`, `test/forms/confirmation.test.ts`, `test/forms/platforms.test.ts`.
- New tests: a mid-batch opt-out skips the later text; empty and envelope-less Z360 replies; tracking by contact id; the draft sender; the scheduled list row.
- On staging, submit a form for a business on its own Plunk project with a `form.lead` automation, and check the automation starts.

## Review fixes
Two Astra xhigh passes (Z360 and consent; Plunk and email). Fixed:
- A phone changed between the ask and the yes now asks again: each person's phone is pinned into the approval (`bound_phones`).
- Consent is read inside each send try, so a try after a token refresh cannot text someone who opted out meanwhile.
- A batch with an unknown text keeps its approval when the grant ends, so a repeat never texts that person twice. Late skips no longer count as failures.
- MCP replies with `error: null` or a non-object result are never a success.
- The form's id, name and tag land on the Plunk contact (new or existing), so segments on the tag still work.
- A held send shows SCHEDULED only while Plunk has a draft. An empty `from` is refused. Runbook steps 3 and 9 updated.

Second round (narrow Astra pass on the fixes). Fixed:
- An existing Plunk contact is tagged by id with `PATCH /contacts/ID` and only its fields, so an opt-out made in Plunk meanwhile is never reversed; that person gets nothing passed on.
- The send plan's own read must match the approval's phone pin before a batch is made. List ids are sorted before pinning. A binder that cannot read the list pins a value no plan matches.
- An MCP result with no content and no structured content is not a success.
- The lost-reply test lets the first text reach Z360, then checks that the same yes texts nobody twice.

Third round (final narrow Astra pass). Fixed:
- If Plunk shows an opt-out while the tag is saved and Marzigo's own note of it fails, the hand-off retries and does not count as a read state, so no fallback confirmation goes.
- An MCP reply whose content block is empty or has blank text is not a success.
- A list that cannot be read is refused before the ask, so no yes is given that could never send.
- The lost-reply fake runs the write once and drops only its reply (no shared flag juggling).

Not changed, with reasons:
- Z360's own "action group not found" retry inside one send does not reread consent. That window is one metadata lookup, on a path that only runs after a Z360 reset, and is the same size as the gap every recheck has before its HTTP send.
- A lost reply on the `form.lead` event still retries (D679, owner approved: a repeated `form.lead` starts no second run of an event automation Marzigo made).
- A Plunk contact's address changing between the scheduled-audience read and the event post (same cron run) is left as a follow-up: a very small window, and `/events/track` takes no email to compare.

## Follow-ups
- `email.campaign_cancel`: cancel a queued campaign from chat (audit gap, new tool).
- Z360 opt-out and delivery events pushed to Marzigo instead of polled: Z360-side work for Hammas.
- Scheduled workflow events: re-read each contact's address just before its event if the race above ever matters.
- Check Plunk's logs or the usage log for 401s on `/v1/track` to see how many form leads were never handed off, and whether any need a replay.

## Spec questions
- Which Plunk version runs in production? The fix is right for 0.16.0, the pinned version. `/events/track` exists there too, so it is safe on either.

<!-- engineering-memory:change-description:end -->
